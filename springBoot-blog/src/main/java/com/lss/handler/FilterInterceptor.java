package com.lss.handler;

import com.alibaba.fastjson2.JSONObject;
import com.lss.constant.RedisPrefixConst;
import com.lss.service.RedisService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Filter拦截器
 *
 * @author lss
 * @create 2026年2月至4月开发完成
 */
@Slf4j
public class FilterInterceptor implements HandlerInterceptor {

    @Resource
    RedisService redisService;

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String style = request.getHeader("style");
        if (style != null && style.equals("admin")) {
            //获取token
            String token = request.getHeader("token");
            String uuid = request.getHeader("uuidToken".toLowerCase());
            Object redisToken = redisService.get(RedisPrefixConst.PREFIX_TOKEN + uuid);
            if (redisToken == null) {
                log.warn("redisToken is NULL");
                JSONObject json = new JSONObject();
                json.put("code", 1000);
                response.getWriter().write(JSONObject.toJSONString(json));
                return false;
            }
            String newToken = redisToken.toString().replace("\\\"", "");
            if (newToken.equals(token)) {
                //重新设置token失效时间
                redisService.set(RedisPrefixConst.PREFIX_TOKEN + uuid, token, 60 * 60);
                return true;
            }
            JSONObject json = new JSONObject();
            json.put("code", 1000);
            response.getWriter().write(JSONObject.toJSONString(json));
            return false;
        } else {
            return true;
        }
    }
}
