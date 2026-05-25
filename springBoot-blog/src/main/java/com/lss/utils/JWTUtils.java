package com.lss.utils;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;

import javax.crypto.SecretKey;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

/**
 * token工具类
 *
 * @author lss
 * @create 2026年2月至4月开发完成
 */
public class JWTUtils {

    /**
     * 用于签名的私钥
     */
    private static final String PRIVATE_KEY = "LiShuShengBLOG";
    /**
     * 签发者
     */
    private static final String ISS = "LSS";
    /**
     * token有效期（毫秒），7天
     */
    private static final long EXPIRATION = 7 * 24 * 60 * 60 * 1000L;

    /**
     * 生成token
     */
    public static String createToken(String id, String username) {
        //获取加密后的密钥
        SecretKey secretKey = generalKey();
        //Jwt头
        Map<String, Object> header = new HashMap<>();
        header.put("typ", "JWT");
        header.put("alg", "HS256");
        Map<String, Object> claims = new HashMap<>();
        //自定义有效载荷部分
        claims.put("id", id);
        claims.put("username", username);
        Date now = new Date();
        return Jwts.builder()
                //发证人
                .issuer(ISS)
                //Jwt头
                .header()
                .add(header)
                .and()
                //有效载荷
                .claims(claims)
                //设定签发时间
                .issuedAt(now)
                //设定过期时间
                .expiration(new Date(now.getTime() + EXPIRATION))
                //使用密钥签名
                .signWith(secretKey)
                .compact();
    }

    /**
     * 生成加密后的秘钥 secretKey
     */
    private static SecretKey generalKey() {
        // 将密钥字节填充到至少32字节（HMAC-SHA256的最小要求）
        byte[] keyBytes = PRIVATE_KEY.getBytes();
        byte[] paddedKey = new byte[32];
        System.arraycopy(keyBytes, 0, paddedKey, 0, Math.min(keyBytes.length, 32));
        return Keys.hmacShaKeyFor(paddedKey);
    }

    //解析token
    public static Claims parseToken(String token) {
        SecretKey secretKey = generalKey();
        return Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }

}
