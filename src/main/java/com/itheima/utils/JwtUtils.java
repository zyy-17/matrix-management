package com.itheima.utils;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;

import java.util.Date;
import java.util.Map;

public class JwtUtils {

    // 统一定义密钥
    private static final String SIGN_KEY = "Y29tLml0aGVpbWEsaXRoZWltYWhpdGNoZWltYWhpdGNoZWltYQ==";
    // 过期时间：12小时 (毫秒)
    private static final long EXPIRE_TIME = 1000 * 3600 * 12;

    /**
     * 生成JWT令牌
     * @param claims 载荷数据（存储的用户信息）
     * @return JWT字符串
     */
    public static String generateJwt(Map<String, Object> claims) {
        String jwt = Jwts.builder()
                .signWith(SignatureAlgorithm.HS256, SIGN_KEY) // 使用指定的签名算法和密钥
                .addClaims(claims)                           // 添加载荷
                .setExpiration(new Date(System.currentTimeMillis() + EXPIRE_TIME)) // 设置过期时间
                .compact();
        return jwt;
    }

    /**
     * 解析JWT令牌
     * @param token JWT字符串
     * @return 解析后的载荷数据（Claims）
     */
    public static Claims parseJwt(String token) {
        Claims claims = Jwts.parser()
                .setSigningKey(SIGN_KEY)         // 指定密钥
                .parseClaimsJws(token)           // 解析令牌
                .getBody();                      // 获取载荷部分
        return claims;
    }
}