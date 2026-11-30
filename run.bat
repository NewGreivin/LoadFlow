@echo off
title BotFlow - Minecraft Load Tester
echo Iniciando BotFlow con JVM optimizada...
start javaw -XX:+UseG1GC -XX:+UseStringDeduplication -Dio.netty.allocator.type=pooled -Dio.netty.leakDetection.level=DISABLED -jar "%~dp0build\libs\BotFlow-1.0.0-all.jar"
