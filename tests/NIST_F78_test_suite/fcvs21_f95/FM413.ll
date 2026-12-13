; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM413.f"
@fmt_fm413_90001 = private unnamed_addr constant [32 x i8] c"                         FM413\0A\00", align 1
@fmt_fm413_90000 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM413\0A\00", align 1
@fmt_fm413_80000 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@fmt_fm413_80002 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm413_80010 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm413_80012 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm413_80018 = private unnamed_addr constant [32 x i8] c"     %5d       FAIL  %14s %14s\0A\00", align 1
@fmt_fm413_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm413_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm413_90006 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm413_90008 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm413_90010 = private unnamed_addr constant [49 x i8] c"         FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm413_90012 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm413_90014 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm413_90016 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm413_90020 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@fmt_fm413_90022 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@fmt_fm413_90024 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define void @fm413_() {
entry:
  %t0 = alloca i32, i32 8
  %t1 = alloca i32, i32 8
  %t2 = alloca i32, i32 8
  %t3 = alloca i32
  %t4 = alloca i32
  %t5 = alloca i32
  %t6 = alloca i32
  %t7 = alloca i32, i32 8
  %t8 = alloca i32, i32 8
  %t9 = alloca i32, i32 8
  %t10 = alloca i32
  %t11 = alloca i32
  %t12 = alloca i32
  %t13 = alloca i32
  %t14 = alloca i32
  %t15 = alloca i32
  %t16 = alloca i32
  %t17 = alloca i32
  %t18 = alloca i32
  %t19 = alloca i32
  %t20 = alloca i32
  %t21 = alloca i32
  %t22 = alloca i32, i32 80
  %t23 = alloca i32, i32 8
  %t24 = alloca i32, i32 8
  %t25 = alloca i32, i32 8
  %t26 = alloca i32, i32 8
  %t27 = alloca i32, i32 8
  %t28 = alloca i32, i32 8
  %t29 = alloca float, i32 8
  %t30 = alloca float, i32 8
  %t31 = alloca float, i32 8
  %t32 = alloca float, i32 8
  %t33 = alloca float, i32 8
  %t34 = alloca float, i32 8
  %t35 = alloca i32
  %t36 = alloca i32
  %t37 = alloca i32
  %t38 = alloca i32
  %t39 = alloca i32
  %t40 = alloca i32
  %t41 = alloca i32
  %t42 = alloca i32
  %t43 = alloca float
  %t44 = alloca float
  %t45 = alloca float
  %t46 = alloca float
  %t47 = alloca float
  %t48 = alloca float
  %t49 = alloca float
  %t50 = alloca float
  %t51 = alloca i32
  %t52 = alloca i32
  %t53 = alloca i32
  %t54 = alloca i32
  %t55 = alloca i32
  %t56 = alloca i32
  %t57 = alloca i32
  %t58 = alloca i32
  %t59 = alloca i32
  %t60 = alloca i32
  %t61 = alloca i32
  %t62 = alloca i32
  %t63 = alloca i32
  %t64 = alloca i32
  %t65 = alloca i32
  %t66 = alloca i32
  %t67 = alloca i32
  %t68 = alloca i32
  %t69 = alloca i32
  %t70 = alloca i32
  %t71 = alloca i32
  %t72 = alloca i32
  %t73 = alloca i32
  %t74 = alloca i32
  %t75 = alloca i32
  %t76 = alloca i32
  %t77 = alloca i32
  %t78 = alloca i32
  %t79 = alloca float
  %t80 = alloca float
  %t81 = alloca float
  %t82 = alloca float
  %t83 = alloca float
  %t84 = alloca float
  %t85 = alloca float
  %t86 = alloca float
  %t87 = alloca i32
  %t88 = alloca i32
  %t89 = alloca i32
  %t90 = alloca i32
  %t91 = alloca i32
  %t92 = alloca i32
  %t93 = alloca i32
  %t94 = alloca i32
  %t95 = alloca i32
  br label %bb0
bb0:
  %t96 = sext i32 1 to i64
  %t97 = sub i64 %t96, 1
  %t98 = mul i64 %t97, 1
  %t99 = add i64 0, %t98
  %t100 = getelementptr i32, ptr %t23, i64 %t99
  store i32 11, ptr %t100
  %t101 = sext i32 2 to i64
  %t102 = sub i64 %t101, 1
  %t103 = mul i64 %t102, 1
  %t104 = add i64 0, %t103
  %t105 = getelementptr i32, ptr %t23, i64 %t104
  %t106 = sub i32 0, 11
  store i32 %t106, ptr %t105
  %t107 = sext i32 3 to i64
  %t108 = sub i64 %t107, 1
  %t109 = mul i64 %t108, 1
  %t110 = add i64 0, %t109
  %t111 = getelementptr i32, ptr %t23, i64 %t110
  store i32 777, ptr %t111
  %t112 = sext i32 4 to i64
  %t113 = sub i64 %t112, 1
  %t114 = mul i64 %t113, 1
  %t115 = add i64 0, %t114
  %t116 = getelementptr i32, ptr %t23, i64 %t115
  %t117 = sub i32 0, 777
  store i32 %t117, ptr %t116
  %t118 = sext i32 5 to i64
  %t119 = sub i64 %t118, 1
  %t120 = mul i64 %t119, 1
  %t121 = add i64 0, %t120
  %t122 = getelementptr i32, ptr %t23, i64 %t121
  store i32 512, ptr %t122
  %t123 = sext i32 6 to i64
  %t124 = sub i64 %t123, 1
  %t125 = mul i64 %t124, 1
  %t126 = add i64 0, %t125
  %t127 = getelementptr i32, ptr %t23, i64 %t126
  %t128 = sub i32 0, 512
  store i32 %t128, ptr %t127
  %t129 = sext i32 7 to i64
  %t130 = sub i64 %t129, 1
  %t131 = mul i64 %t130, 1
  %t132 = add i64 0, %t131
  %t133 = getelementptr i32, ptr %t23, i64 %t132
  %t134 = sub i32 0, 32767
  store i32 %t134, ptr %t133
  %t135 = sext i32 8 to i64
  %t136 = sub i64 %t135, 1
  %t137 = mul i64 %t136, 1
  %t138 = add i64 0, %t137
  %t139 = getelementptr i32, ptr %t23, i64 %t138
  store i32 32767, ptr %t139
  %t140 = sext i32 1 to i64
  %t141 = sub i64 %t140, 1
  %t142 = mul i64 %t141, 1
  %t143 = add i64 0, %t142
  %t144 = sext i32 1 to i64
  %t145 = sub i64 %t144, 1
  %t146 = sext i32 2 to i64
  %t147 = mul i64 1, %t146
  %t148 = mul i64 %t145, %t147
  %t149 = add i64 %t143, %t148
  %t150 = getelementptr i32, ptr %t24, i64 %t149
  store i32 11, ptr %t150
  %t151 = sext i32 2 to i64
  %t152 = sub i64 %t151, 1
  %t153 = mul i64 %t152, 1
  %t154 = add i64 0, %t153
  %t155 = sext i32 1 to i64
  %t156 = sub i64 %t155, 1
  %t157 = sext i32 2 to i64
  %t158 = mul i64 1, %t157
  %t159 = mul i64 %t156, %t158
  %t160 = add i64 %t154, %t159
  %t161 = getelementptr i32, ptr %t24, i64 %t160
  %t162 = sub i32 0, 11
  store i32 %t162, ptr %t161
  %t163 = sext i32 1 to i64
  %t164 = sub i64 %t163, 1
  %t165 = mul i64 %t164, 1
  %t166 = add i64 0, %t165
  %t167 = sext i32 2 to i64
  %t168 = sub i64 %t167, 1
  %t169 = sext i32 2 to i64
  %t170 = mul i64 1, %t169
  %t171 = mul i64 %t168, %t170
  %t172 = add i64 %t166, %t171
  %t173 = getelementptr i32, ptr %t24, i64 %t172
  store i32 777, ptr %t173
  %t174 = sext i32 2 to i64
  %t175 = sub i64 %t174, 1
  %t176 = mul i64 %t175, 1
  %t177 = add i64 0, %t176
  %t178 = sext i32 2 to i64
  %t179 = sub i64 %t178, 1
  %t180 = sext i32 2 to i64
  %t181 = mul i64 1, %t180
  %t182 = mul i64 %t179, %t181
  %t183 = add i64 %t177, %t182
  %t184 = getelementptr i32, ptr %t24, i64 %t183
  %t185 = sub i32 0, 777
  store i32 %t185, ptr %t184
  %t186 = sext i32 1 to i64
  %t187 = sub i64 %t186, 1
  %t188 = mul i64 %t187, 1
  %t189 = add i64 0, %t188
  %t190 = sext i32 3 to i64
  %t191 = sub i64 %t190, 1
  %t192 = sext i32 2 to i64
  %t193 = mul i64 1, %t192
  %t194 = mul i64 %t191, %t193
  %t195 = add i64 %t189, %t194
  %t196 = getelementptr i32, ptr %t24, i64 %t195
  store i32 512, ptr %t196
  %t197 = sext i32 2 to i64
  %t198 = sub i64 %t197, 1
  %t199 = mul i64 %t198, 1
  %t200 = add i64 0, %t199
  %t201 = sext i32 3 to i64
  %t202 = sub i64 %t201, 1
  %t203 = sext i32 2 to i64
  %t204 = mul i64 1, %t203
  %t205 = mul i64 %t202, %t204
  %t206 = add i64 %t200, %t205
  %t207 = getelementptr i32, ptr %t24, i64 %t206
  %t208 = sub i32 0, 512
  store i32 %t208, ptr %t207
  %t209 = sext i32 1 to i64
  %t210 = sub i64 %t209, 1
  %t211 = mul i64 %t210, 1
  %t212 = add i64 0, %t211
  %t213 = sext i32 4 to i64
  %t214 = sub i64 %t213, 1
  %t215 = sext i32 2 to i64
  %t216 = mul i64 1, %t215
  %t217 = mul i64 %t214, %t216
  %t218 = add i64 %t212, %t217
  %t219 = getelementptr i32, ptr %t24, i64 %t218
  %t220 = sub i32 0, 32767
  store i32 %t220, ptr %t219
  %t221 = sext i32 2 to i64
  %t222 = sub i64 %t221, 1
  %t223 = mul i64 %t222, 1
  %t224 = add i64 0, %t223
  %t225 = sext i32 4 to i64
  %t226 = sub i64 %t225, 1
  %t227 = sext i32 2 to i64
  %t228 = mul i64 1, %t227
  %t229 = mul i64 %t226, %t228
  %t230 = add i64 %t224, %t229
  %t231 = getelementptr i32, ptr %t24, i64 %t230
  store i32 32767, ptr %t231
  %t232 = sext i32 1 to i64
  %t233 = sub i64 %t232, 1
  %t234 = mul i64 %t233, 1
  %t235 = add i64 0, %t234
  %t236 = sext i32 1 to i64
  %t237 = sub i64 %t236, 1
  %t238 = sext i32 2 to i64
  %t239 = mul i64 1, %t238
  %t240 = mul i64 %t237, %t239
  %t241 = add i64 %t235, %t240
  %t242 = sext i32 1 to i64
  %t243 = sub i64 %t242, 1
  %t244 = sext i32 2 to i64
  %t245 = mul i64 1, %t244
  %t246 = sext i32 2 to i64
  %t247 = mul i64 %t245, %t246
  %t248 = mul i64 %t243, %t247
  %t249 = add i64 %t241, %t248
  %t250 = getelementptr i32, ptr %t25, i64 %t249
  store i32 11, ptr %t250
  %t251 = sext i32 2 to i64
  %t252 = sub i64 %t251, 1
  %t253 = mul i64 %t252, 1
  %t254 = add i64 0, %t253
  %t255 = sext i32 1 to i64
  %t256 = sub i64 %t255, 1
  %t257 = sext i32 2 to i64
  %t258 = mul i64 1, %t257
  %t259 = mul i64 %t256, %t258
  %t260 = add i64 %t254, %t259
  %t261 = sext i32 1 to i64
  %t262 = sub i64 %t261, 1
  %t263 = sext i32 2 to i64
  %t264 = mul i64 1, %t263
  %t265 = sext i32 2 to i64
  %t266 = mul i64 %t264, %t265
  %t267 = mul i64 %t262, %t266
  %t268 = add i64 %t260, %t267
  %t269 = getelementptr i32, ptr %t25, i64 %t268
  %t270 = sub i32 0, 11
  store i32 %t270, ptr %t269
  %t271 = sext i32 1 to i64
  %t272 = sub i64 %t271, 1
  %t273 = mul i64 %t272, 1
  %t274 = add i64 0, %t273
  %t275 = sext i32 2 to i64
  %t276 = sub i64 %t275, 1
  %t277 = sext i32 2 to i64
  %t278 = mul i64 1, %t277
  %t279 = mul i64 %t276, %t278
  %t280 = add i64 %t274, %t279
  %t281 = sext i32 1 to i64
  %t282 = sub i64 %t281, 1
  %t283 = sext i32 2 to i64
  %t284 = mul i64 1, %t283
  %t285 = sext i32 2 to i64
  %t286 = mul i64 %t284, %t285
  %t287 = mul i64 %t282, %t286
  %t288 = add i64 %t280, %t287
  %t289 = getelementptr i32, ptr %t25, i64 %t288
  store i32 777, ptr %t289
  %t290 = sext i32 2 to i64
  %t291 = sub i64 %t290, 1
  %t292 = mul i64 %t291, 1
  %t293 = add i64 0, %t292
  %t294 = sext i32 2 to i64
  %t295 = sub i64 %t294, 1
  %t296 = sext i32 2 to i64
  %t297 = mul i64 1, %t296
  %t298 = mul i64 %t295, %t297
  %t299 = add i64 %t293, %t298
  %t300 = sext i32 1 to i64
  %t301 = sub i64 %t300, 1
  %t302 = sext i32 2 to i64
  %t303 = mul i64 1, %t302
  %t304 = sext i32 2 to i64
  %t305 = mul i64 %t303, %t304
  %t306 = mul i64 %t301, %t305
  %t307 = add i64 %t299, %t306
  %t308 = getelementptr i32, ptr %t25, i64 %t307
  %t309 = sub i32 0, 777
  store i32 %t309, ptr %t308
  %t310 = sext i32 1 to i64
  %t311 = sub i64 %t310, 1
  %t312 = mul i64 %t311, 1
  %t313 = add i64 0, %t312
  %t314 = sext i32 1 to i64
  %t315 = sub i64 %t314, 1
  %t316 = sext i32 2 to i64
  %t317 = mul i64 1, %t316
  %t318 = mul i64 %t315, %t317
  %t319 = add i64 %t313, %t318
  %t320 = sext i32 2 to i64
  %t321 = sub i64 %t320, 1
  %t322 = sext i32 2 to i64
  %t323 = mul i64 1, %t322
  %t324 = sext i32 2 to i64
  %t325 = mul i64 %t323, %t324
  %t326 = mul i64 %t321, %t325
  %t327 = add i64 %t319, %t326
  %t328 = getelementptr i32, ptr %t25, i64 %t327
  store i32 512, ptr %t328
  %t329 = sext i32 2 to i64
  %t330 = sub i64 %t329, 1
  %t331 = mul i64 %t330, 1
  %t332 = add i64 0, %t331
  %t333 = sext i32 1 to i64
  %t334 = sub i64 %t333, 1
  %t335 = sext i32 2 to i64
  %t336 = mul i64 1, %t335
  %t337 = mul i64 %t334, %t336
  %t338 = add i64 %t332, %t337
  %t339 = sext i32 2 to i64
  %t340 = sub i64 %t339, 1
  %t341 = sext i32 2 to i64
  %t342 = mul i64 1, %t341
  %t343 = sext i32 2 to i64
  %t344 = mul i64 %t342, %t343
  %t345 = mul i64 %t340, %t344
  %t346 = add i64 %t338, %t345
  %t347 = getelementptr i32, ptr %t25, i64 %t346
  %t348 = sub i32 0, 512
  store i32 %t348, ptr %t347
  %t349 = sext i32 1 to i64
  %t350 = sub i64 %t349, 1
  %t351 = mul i64 %t350, 1
  %t352 = add i64 0, %t351
  %t353 = sext i32 2 to i64
  %t354 = sub i64 %t353, 1
  %t355 = sext i32 2 to i64
  %t356 = mul i64 1, %t355
  %t357 = mul i64 %t354, %t356
  %t358 = add i64 %t352, %t357
  %t359 = sext i32 2 to i64
  %t360 = sub i64 %t359, 1
  %t361 = sext i32 2 to i64
  %t362 = mul i64 1, %t361
  %t363 = sext i32 2 to i64
  %t364 = mul i64 %t362, %t363
  %t365 = mul i64 %t360, %t364
  %t366 = add i64 %t358, %t365
  %t367 = getelementptr i32, ptr %t25, i64 %t366
  %t368 = sub i32 0, 32767
  store i32 %t368, ptr %t367
  %t369 = sext i32 2 to i64
  %t370 = sub i64 %t369, 1
  %t371 = mul i64 %t370, 1
  %t372 = add i64 0, %t371
  %t373 = sext i32 2 to i64
  %t374 = sub i64 %t373, 1
  %t375 = sext i32 2 to i64
  %t376 = mul i64 1, %t375
  %t377 = mul i64 %t374, %t376
  %t378 = add i64 %t372, %t377
  %t379 = sext i32 2 to i64
  %t380 = sub i64 %t379, 1
  %t381 = sext i32 2 to i64
  %t382 = mul i64 1, %t381
  %t383 = sext i32 2 to i64
  %t384 = mul i64 %t382, %t383
  %t385 = mul i64 %t380, %t384
  %t386 = add i64 %t378, %t385
  %t387 = getelementptr i32, ptr %t25, i64 %t386
  store i32 32767, ptr %t387
  %t388 = sext i32 1 to i64
  %t389 = sub i64 %t388, 1
  %t390 = mul i64 %t389, 1
  %t391 = add i64 0, %t390
  %t392 = getelementptr i32, ptr %t0, i64 %t391
  %t393 = zext i1 1 to i32
  store i32 %t393, ptr %t392
  %t394 = sext i32 2 to i64
  %t395 = sub i64 %t394, 1
  %t396 = mul i64 %t395, 1
  %t397 = add i64 0, %t396
  %t398 = getelementptr i32, ptr %t0, i64 %t397
  %t399 = zext i1 0 to i32
  store i32 %t399, ptr %t398
  %t400 = sext i32 3 to i64
  %t401 = sub i64 %t400, 1
  %t402 = mul i64 %t401, 1
  %t403 = add i64 0, %t402
  %t404 = getelementptr i32, ptr %t0, i64 %t403
  %t405 = zext i1 1 to i32
  store i32 %t405, ptr %t404
  %t406 = sext i32 4 to i64
  %t407 = sub i64 %t406, 1
  %t408 = mul i64 %t407, 1
  %t409 = add i64 0, %t408
  %t410 = getelementptr i32, ptr %t0, i64 %t409
  %t411 = zext i1 0 to i32
  store i32 %t411, ptr %t410
  %t412 = sext i32 5 to i64
  %t413 = sub i64 %t412, 1
  %t414 = mul i64 %t413, 1
  %t415 = add i64 0, %t414
  %t416 = getelementptr i32, ptr %t0, i64 %t415
  %t417 = zext i1 1 to i32
  store i32 %t417, ptr %t416
  %t418 = sext i32 6 to i64
  %t419 = sub i64 %t418, 1
  %t420 = mul i64 %t419, 1
  %t421 = add i64 0, %t420
  %t422 = getelementptr i32, ptr %t0, i64 %t421
  %t423 = zext i1 0 to i32
  store i32 %t423, ptr %t422
  %t424 = sext i32 7 to i64
  %t425 = sub i64 %t424, 1
  %t426 = mul i64 %t425, 1
  %t427 = add i64 0, %t426
  %t428 = getelementptr i32, ptr %t0, i64 %t427
  %t429 = zext i1 1 to i32
  store i32 %t429, ptr %t428
  %t430 = sext i32 8 to i64
  %t431 = sub i64 %t430, 1
  %t432 = mul i64 %t431, 1
  %t433 = add i64 0, %t432
  %t434 = getelementptr i32, ptr %t0, i64 %t433
  %t435 = zext i1 0 to i32
  store i32 %t435, ptr %t434
  %t436 = sext i32 1 to i64
  %t437 = sub i64 %t436, 1
  %t438 = mul i64 %t437, 1
  %t439 = add i64 0, %t438
  %t440 = sext i32 1 to i64
  %t441 = sub i64 %t440, 1
  %t442 = sext i32 2 to i64
  %t443 = mul i64 1, %t442
  %t444 = mul i64 %t441, %t443
  %t445 = add i64 %t439, %t444
  %t446 = getelementptr i32, ptr %t1, i64 %t445
  %t447 = zext i1 1 to i32
  store i32 %t447, ptr %t446
  %t448 = sext i32 2 to i64
  %t449 = sub i64 %t448, 1
  %t450 = mul i64 %t449, 1
  %t451 = add i64 0, %t450
  %t452 = sext i32 1 to i64
  %t453 = sub i64 %t452, 1
  %t454 = sext i32 2 to i64
  %t455 = mul i64 1, %t454
  %t456 = mul i64 %t453, %t455
  %t457 = add i64 %t451, %t456
  %t458 = getelementptr i32, ptr %t1, i64 %t457
  %t459 = zext i1 0 to i32
  store i32 %t459, ptr %t458
  %t460 = sext i32 1 to i64
  %t461 = sub i64 %t460, 1
  %t462 = mul i64 %t461, 1
  %t463 = add i64 0, %t462
  %t464 = sext i32 2 to i64
  %t465 = sub i64 %t464, 1
  %t466 = sext i32 2 to i64
  %t467 = mul i64 1, %t466
  %t468 = mul i64 %t465, %t467
  %t469 = add i64 %t463, %t468
  %t470 = getelementptr i32, ptr %t1, i64 %t469
  %t471 = zext i1 1 to i32
  store i32 %t471, ptr %t470
  %t472 = sext i32 2 to i64
  %t473 = sub i64 %t472, 1
  %t474 = mul i64 %t473, 1
  %t475 = add i64 0, %t474
  %t476 = sext i32 2 to i64
  %t477 = sub i64 %t476, 1
  %t478 = sext i32 2 to i64
  %t479 = mul i64 1, %t478
  %t480 = mul i64 %t477, %t479
  %t481 = add i64 %t475, %t480
  %t482 = getelementptr i32, ptr %t1, i64 %t481
  %t483 = zext i1 0 to i32
  store i32 %t483, ptr %t482
  %t484 = sext i32 1 to i64
  %t485 = sub i64 %t484, 1
  %t486 = mul i64 %t485, 1
  %t487 = add i64 0, %t486
  %t488 = sext i32 3 to i64
  %t489 = sub i64 %t488, 1
  %t490 = sext i32 2 to i64
  %t491 = mul i64 1, %t490
  %t492 = mul i64 %t489, %t491
  %t493 = add i64 %t487, %t492
  %t494 = getelementptr i32, ptr %t1, i64 %t493
  %t495 = zext i1 1 to i32
  store i32 %t495, ptr %t494
  %t496 = sext i32 2 to i64
  %t497 = sub i64 %t496, 1
  %t498 = mul i64 %t497, 1
  %t499 = add i64 0, %t498
  %t500 = sext i32 3 to i64
  %t501 = sub i64 %t500, 1
  %t502 = sext i32 2 to i64
  %t503 = mul i64 1, %t502
  %t504 = mul i64 %t501, %t503
  %t505 = add i64 %t499, %t504
  %t506 = getelementptr i32, ptr %t1, i64 %t505
  %t507 = zext i1 0 to i32
  store i32 %t507, ptr %t506
  %t508 = sext i32 1 to i64
  %t509 = sub i64 %t508, 1
  %t510 = mul i64 %t509, 1
  %t511 = add i64 0, %t510
  %t512 = sext i32 4 to i64
  %t513 = sub i64 %t512, 1
  %t514 = sext i32 2 to i64
  %t515 = mul i64 1, %t514
  %t516 = mul i64 %t513, %t515
  %t517 = add i64 %t511, %t516
  %t518 = getelementptr i32, ptr %t1, i64 %t517
  %t519 = zext i1 1 to i32
  store i32 %t519, ptr %t518
  %t520 = sext i32 2 to i64
  %t521 = sub i64 %t520, 1
  %t522 = mul i64 %t521, 1
  %t523 = add i64 0, %t522
  %t524 = sext i32 4 to i64
  %t525 = sub i64 %t524, 1
  %t526 = sext i32 2 to i64
  %t527 = mul i64 1, %t526
  %t528 = mul i64 %t525, %t527
  %t529 = add i64 %t523, %t528
  %t530 = getelementptr i32, ptr %t1, i64 %t529
  %t531 = zext i1 0 to i32
  store i32 %t531, ptr %t530
  %t532 = sext i32 1 to i64
  %t533 = sub i64 %t532, 1
  %t534 = mul i64 %t533, 1
  %t535 = add i64 0, %t534
  %t536 = sext i32 1 to i64
  %t537 = sub i64 %t536, 1
  %t538 = sext i32 2 to i64
  %t539 = mul i64 1, %t538
  %t540 = mul i64 %t537, %t539
  %t541 = add i64 %t535, %t540
  %t542 = sext i32 1 to i64
  %t543 = sub i64 %t542, 1
  %t544 = sext i32 2 to i64
  %t545 = mul i64 1, %t544
  %t546 = sext i32 2 to i64
  %t547 = mul i64 %t545, %t546
  %t548 = mul i64 %t543, %t547
  %t549 = add i64 %t541, %t548
  %t550 = getelementptr i32, ptr %t2, i64 %t549
  %t551 = zext i1 1 to i32
  store i32 %t551, ptr %t550
  %t552 = sext i32 2 to i64
  %t553 = sub i64 %t552, 1
  %t554 = mul i64 %t553, 1
  %t555 = add i64 0, %t554
  %t556 = sext i32 1 to i64
  %t557 = sub i64 %t556, 1
  %t558 = sext i32 2 to i64
  %t559 = mul i64 1, %t558
  %t560 = mul i64 %t557, %t559
  %t561 = add i64 %t555, %t560
  %t562 = sext i32 1 to i64
  %t563 = sub i64 %t562, 1
  %t564 = sext i32 2 to i64
  %t565 = mul i64 1, %t564
  %t566 = sext i32 2 to i64
  %t567 = mul i64 %t565, %t566
  %t568 = mul i64 %t563, %t567
  %t569 = add i64 %t561, %t568
  %t570 = getelementptr i32, ptr %t2, i64 %t569
  %t571 = zext i1 0 to i32
  store i32 %t571, ptr %t570
  %t572 = sext i32 1 to i64
  %t573 = sub i64 %t572, 1
  %t574 = mul i64 %t573, 1
  %t575 = add i64 0, %t574
  %t576 = sext i32 2 to i64
  %t577 = sub i64 %t576, 1
  %t578 = sext i32 2 to i64
  %t579 = mul i64 1, %t578
  %t580 = mul i64 %t577, %t579
  %t581 = add i64 %t575, %t580
  %t582 = sext i32 1 to i64
  %t583 = sub i64 %t582, 1
  %t584 = sext i32 2 to i64
  %t585 = mul i64 1, %t584
  %t586 = sext i32 2 to i64
  %t587 = mul i64 %t585, %t586
  %t588 = mul i64 %t583, %t587
  %t589 = add i64 %t581, %t588
  %t590 = getelementptr i32, ptr %t2, i64 %t589
  %t591 = zext i1 1 to i32
  store i32 %t591, ptr %t590
  %t592 = sext i32 2 to i64
  %t593 = sub i64 %t592, 1
  %t594 = mul i64 %t593, 1
  %t595 = add i64 0, %t594
  %t596 = sext i32 2 to i64
  %t597 = sub i64 %t596, 1
  %t598 = sext i32 2 to i64
  %t599 = mul i64 1, %t598
  %t600 = mul i64 %t597, %t599
  %t601 = add i64 %t595, %t600
  %t602 = sext i32 1 to i64
  %t603 = sub i64 %t602, 1
  %t604 = sext i32 2 to i64
  %t605 = mul i64 1, %t604
  %t606 = sext i32 2 to i64
  %t607 = mul i64 %t605, %t606
  %t608 = mul i64 %t603, %t607
  %t609 = add i64 %t601, %t608
  %t610 = getelementptr i32, ptr %t2, i64 %t609
  %t611 = zext i1 0 to i32
  store i32 %t611, ptr %t610
  %t612 = sext i32 1 to i64
  %t613 = sub i64 %t612, 1
  %t614 = mul i64 %t613, 1
  %t615 = add i64 0, %t614
  %t616 = sext i32 1 to i64
  %t617 = sub i64 %t616, 1
  %t618 = sext i32 2 to i64
  %t619 = mul i64 1, %t618
  %t620 = mul i64 %t617, %t619
  %t621 = add i64 %t615, %t620
  %t622 = sext i32 2 to i64
  %t623 = sub i64 %t622, 1
  %t624 = sext i32 2 to i64
  %t625 = mul i64 1, %t624
  %t626 = sext i32 2 to i64
  %t627 = mul i64 %t625, %t626
  %t628 = mul i64 %t623, %t627
  %t629 = add i64 %t621, %t628
  %t630 = getelementptr i32, ptr %t2, i64 %t629
  %t631 = zext i1 1 to i32
  store i32 %t631, ptr %t630
  %t632 = sext i32 2 to i64
  %t633 = sub i64 %t632, 1
  %t634 = mul i64 %t633, 1
  %t635 = add i64 0, %t634
  %t636 = sext i32 1 to i64
  %t637 = sub i64 %t636, 1
  %t638 = sext i32 2 to i64
  %t639 = mul i64 1, %t638
  %t640 = mul i64 %t637, %t639
  %t641 = add i64 %t635, %t640
  %t642 = sext i32 2 to i64
  %t643 = sub i64 %t642, 1
  %t644 = sext i32 2 to i64
  %t645 = mul i64 1, %t644
  %t646 = sext i32 2 to i64
  %t647 = mul i64 %t645, %t646
  %t648 = mul i64 %t643, %t647
  %t649 = add i64 %t641, %t648
  %t650 = getelementptr i32, ptr %t2, i64 %t649
  %t651 = zext i1 0 to i32
  store i32 %t651, ptr %t650
  %t652 = sext i32 1 to i64
  %t653 = sub i64 %t652, 1
  %t654 = mul i64 %t653, 1
  %t655 = add i64 0, %t654
  %t656 = sext i32 2 to i64
  %t657 = sub i64 %t656, 1
  %t658 = sext i32 2 to i64
  %t659 = mul i64 1, %t658
  %t660 = mul i64 %t657, %t659
  %t661 = add i64 %t655, %t660
  %t662 = sext i32 2 to i64
  %t663 = sub i64 %t662, 1
  %t664 = sext i32 2 to i64
  %t665 = mul i64 1, %t664
  %t666 = sext i32 2 to i64
  %t667 = mul i64 %t665, %t666
  %t668 = mul i64 %t663, %t667
  %t669 = add i64 %t661, %t668
  %t670 = getelementptr i32, ptr %t2, i64 %t669
  %t671 = zext i1 1 to i32
  store i32 %t671, ptr %t670
  %t672 = sext i32 2 to i64
  %t673 = sub i64 %t672, 1
  %t674 = mul i64 %t673, 1
  %t675 = add i64 0, %t674
  %t676 = sext i32 2 to i64
  %t677 = sub i64 %t676, 1
  %t678 = sext i32 2 to i64
  %t679 = mul i64 1, %t678
  %t680 = mul i64 %t677, %t679
  %t681 = add i64 %t675, %t680
  %t682 = sext i32 2 to i64
  %t683 = sub i64 %t682, 1
  %t684 = sext i32 2 to i64
  %t685 = mul i64 1, %t684
  %t686 = sext i32 2 to i64
  %t687 = mul i64 %t685, %t686
  %t688 = mul i64 %t683, %t687
  %t689 = add i64 %t681, %t688
  %t690 = getelementptr i32, ptr %t2, i64 %t689
  %t691 = zext i1 0 to i32
  store i32 %t691, ptr %t690
  %t692 = sext i32 1 to i64
  %t693 = sub i64 %t692, 1
  %t694 = mul i64 %t693, 1
  %t695 = add i64 0, %t694
  %t696 = getelementptr float, ptr %t29, i64 %t695
  store float 1.1e1, ptr %t696
  %t697 = sext i32 2 to i64
  %t698 = sub i64 %t697, 1
  %t699 = mul i64 %t698, 1
  %t700 = add i64 0, %t699
  %t701 = getelementptr float, ptr %t29, i64 %t700
  %t702 = fsub float 0.0, 1.1e1
  store float %t702, ptr %t701
  %t703 = sext i32 3 to i64
  %t704 = sub i64 %t703, 1
  %t705 = mul i64 %t704, 1
  %t706 = add i64 0, %t705
  %t707 = getelementptr float, ptr %t29, i64 %t706
  store float 7.769999980926514e0, ptr %t707
  %t708 = sext i32 4 to i64
  %t709 = sub i64 %t708, 1
  %t710 = mul i64 %t709, 1
  %t711 = add i64 0, %t710
  %t712 = getelementptr float, ptr %t29, i64 %t711
  %t713 = fsub float 0.0, 7.769999980926514e0
  store float %t713, ptr %t712
  %t714 = sext i32 5 to i64
  %t715 = sub i64 %t714, 1
  %t716 = mul i64 %t715, 1
  %t717 = add i64 0, %t716
  %t718 = getelementptr float, ptr %t29, i64 %t717
  store float 5.120000243186951e-1, ptr %t718
  %t719 = sext i32 6 to i64
  %t720 = sub i64 %t719, 1
  %t721 = mul i64 %t720, 1
  %t722 = add i64 0, %t721
  %t723 = getelementptr float, ptr %t29, i64 %t722
  %t724 = fsub float 0.0, 5.120000243186951e-1
  store float %t724, ptr %t723
  %t725 = sext i32 7 to i64
  %t726 = sub i64 %t725, 1
  %t727 = mul i64 %t726, 1
  %t728 = add i64 0, %t727
  %t729 = getelementptr float, ptr %t29, i64 %t728
  %t730 = fsub float 0.0, 3.2767e4
  store float %t730, ptr %t729
  %t731 = sext i32 8 to i64
  %t732 = sub i64 %t731, 1
  %t733 = mul i64 %t732, 1
  %t734 = add i64 0, %t733
  %t735 = getelementptr float, ptr %t29, i64 %t734
  store float 3.2767e4, ptr %t735
  %t736 = sext i32 1 to i64
  %t737 = sub i64 %t736, 1
  %t738 = mul i64 %t737, 1
  %t739 = add i64 0, %t738
  %t740 = sext i32 1 to i64
  %t741 = sub i64 %t740, 1
  %t742 = sext i32 2 to i64
  %t743 = mul i64 1, %t742
  %t744 = mul i64 %t741, %t743
  %t745 = add i64 %t739, %t744
  %t746 = getelementptr float, ptr %t30, i64 %t745
  store float 1.1e1, ptr %t746
  %t747 = sext i32 2 to i64
  %t748 = sub i64 %t747, 1
  %t749 = mul i64 %t748, 1
  %t750 = add i64 0, %t749
  %t751 = sext i32 1 to i64
  %t752 = sub i64 %t751, 1
  %t753 = sext i32 2 to i64
  %t754 = mul i64 1, %t753
  %t755 = mul i64 %t752, %t754
  %t756 = add i64 %t750, %t755
  %t757 = getelementptr float, ptr %t30, i64 %t756
  %t758 = fsub float 0.0, 1.1e1
  store float %t758, ptr %t757
  %t759 = sext i32 1 to i64
  %t760 = sub i64 %t759, 1
  %t761 = mul i64 %t760, 1
  %t762 = add i64 0, %t761
  %t763 = sext i32 2 to i64
  %t764 = sub i64 %t763, 1
  %t765 = sext i32 2 to i64
  %t766 = mul i64 1, %t765
  %t767 = mul i64 %t764, %t766
  %t768 = add i64 %t762, %t767
  %t769 = getelementptr float, ptr %t30, i64 %t768
  store float 7.769999980926514e0, ptr %t769
  %t770 = sext i32 2 to i64
  %t771 = sub i64 %t770, 1
  %t772 = mul i64 %t771, 1
  %t773 = add i64 0, %t772
  %t774 = sext i32 2 to i64
  %t775 = sub i64 %t774, 1
  %t776 = sext i32 2 to i64
  %t777 = mul i64 1, %t776
  %t778 = mul i64 %t775, %t777
  %t779 = add i64 %t773, %t778
  %t780 = getelementptr float, ptr %t30, i64 %t779
  %t781 = fsub float 0.0, 7.769999980926514e0
  store float %t781, ptr %t780
  %t782 = sext i32 1 to i64
  %t783 = sub i64 %t782, 1
  %t784 = mul i64 %t783, 1
  %t785 = add i64 0, %t784
  %t786 = sext i32 3 to i64
  %t787 = sub i64 %t786, 1
  %t788 = sext i32 2 to i64
  %t789 = mul i64 1, %t788
  %t790 = mul i64 %t787, %t789
  %t791 = add i64 %t785, %t790
  %t792 = getelementptr float, ptr %t30, i64 %t791
  store float 5.120000243186951e-1, ptr %t792
  %t793 = sext i32 2 to i64
  %t794 = sub i64 %t793, 1
  %t795 = mul i64 %t794, 1
  %t796 = add i64 0, %t795
  %t797 = sext i32 3 to i64
  %t798 = sub i64 %t797, 1
  %t799 = sext i32 2 to i64
  %t800 = mul i64 1, %t799
  %t801 = mul i64 %t798, %t800
  %t802 = add i64 %t796, %t801
  %t803 = getelementptr float, ptr %t30, i64 %t802
  %t804 = fsub float 0.0, 5.120000243186951e-1
  store float %t804, ptr %t803
  %t805 = sext i32 1 to i64
  %t806 = sub i64 %t805, 1
  %t807 = mul i64 %t806, 1
  %t808 = add i64 0, %t807
  %t809 = sext i32 4 to i64
  %t810 = sub i64 %t809, 1
  %t811 = sext i32 2 to i64
  %t812 = mul i64 1, %t811
  %t813 = mul i64 %t810, %t812
  %t814 = add i64 %t808, %t813
  %t815 = getelementptr float, ptr %t30, i64 %t814
  %t816 = fsub float 0.0, 3.2767e4
  store float %t816, ptr %t815
  %t817 = sext i32 2 to i64
  %t818 = sub i64 %t817, 1
  %t819 = mul i64 %t818, 1
  %t820 = add i64 0, %t819
  %t821 = sext i32 4 to i64
  %t822 = sub i64 %t821, 1
  %t823 = sext i32 2 to i64
  %t824 = mul i64 1, %t823
  %t825 = mul i64 %t822, %t824
  %t826 = add i64 %t820, %t825
  %t827 = getelementptr float, ptr %t30, i64 %t826
  store float 3.2767e4, ptr %t827
  %t828 = sext i32 1 to i64
  %t829 = sub i64 %t828, 1
  %t830 = mul i64 %t829, 1
  %t831 = add i64 0, %t830
  %t832 = sext i32 1 to i64
  %t833 = sub i64 %t832, 1
  %t834 = sext i32 2 to i64
  %t835 = mul i64 1, %t834
  %t836 = mul i64 %t833, %t835
  %t837 = add i64 %t831, %t836
  %t838 = sext i32 1 to i64
  %t839 = sub i64 %t838, 1
  %t840 = sext i32 2 to i64
  %t841 = mul i64 1, %t840
  %t842 = sext i32 2 to i64
  %t843 = mul i64 %t841, %t842
  %t844 = mul i64 %t839, %t843
  %t845 = add i64 %t837, %t844
  %t846 = getelementptr float, ptr %t31, i64 %t845
  store float 1.1e1, ptr %t846
  %t847 = sext i32 2 to i64
  %t848 = sub i64 %t847, 1
  %t849 = mul i64 %t848, 1
  %t850 = add i64 0, %t849
  %t851 = sext i32 1 to i64
  %t852 = sub i64 %t851, 1
  %t853 = sext i32 2 to i64
  %t854 = mul i64 1, %t853
  %t855 = mul i64 %t852, %t854
  %t856 = add i64 %t850, %t855
  %t857 = sext i32 1 to i64
  %t858 = sub i64 %t857, 1
  %t859 = sext i32 2 to i64
  %t860 = mul i64 1, %t859
  %t861 = sext i32 2 to i64
  %t862 = mul i64 %t860, %t861
  %t863 = mul i64 %t858, %t862
  %t864 = add i64 %t856, %t863
  %t865 = getelementptr float, ptr %t31, i64 %t864
  %t866 = fsub float 0.0, 1.1e1
  store float %t866, ptr %t865
  %t867 = sext i32 1 to i64
  %t868 = sub i64 %t867, 1
  %t869 = mul i64 %t868, 1
  %t870 = add i64 0, %t869
  %t871 = sext i32 2 to i64
  %t872 = sub i64 %t871, 1
  %t873 = sext i32 2 to i64
  %t874 = mul i64 1, %t873
  %t875 = mul i64 %t872, %t874
  %t876 = add i64 %t870, %t875
  %t877 = sext i32 1 to i64
  %t878 = sub i64 %t877, 1
  %t879 = sext i32 2 to i64
  %t880 = mul i64 1, %t879
  %t881 = sext i32 2 to i64
  %t882 = mul i64 %t880, %t881
  %t883 = mul i64 %t878, %t882
  %t884 = add i64 %t876, %t883
  %t885 = getelementptr float, ptr %t31, i64 %t884
  store float 7.769999980926514e0, ptr %t885
  %t886 = sext i32 2 to i64
  %t887 = sub i64 %t886, 1
  %t888 = mul i64 %t887, 1
  %t889 = add i64 0, %t888
  %t890 = sext i32 2 to i64
  %t891 = sub i64 %t890, 1
  %t892 = sext i32 2 to i64
  %t893 = mul i64 1, %t892
  %t894 = mul i64 %t891, %t893
  %t895 = add i64 %t889, %t894
  %t896 = sext i32 1 to i64
  %t897 = sub i64 %t896, 1
  %t898 = sext i32 2 to i64
  %t899 = mul i64 1, %t898
  %t900 = sext i32 2 to i64
  %t901 = mul i64 %t899, %t900
  %t902 = mul i64 %t897, %t901
  %t903 = add i64 %t895, %t902
  %t904 = getelementptr float, ptr %t31, i64 %t903
  %t905 = fsub float 0.0, 7.769999980926514e0
  store float %t905, ptr %t904
  %t906 = sext i32 1 to i64
  %t907 = sub i64 %t906, 1
  %t908 = mul i64 %t907, 1
  %t909 = add i64 0, %t908
  %t910 = sext i32 1 to i64
  %t911 = sub i64 %t910, 1
  %t912 = sext i32 2 to i64
  %t913 = mul i64 1, %t912
  %t914 = mul i64 %t911, %t913
  %t915 = add i64 %t909, %t914
  %t916 = sext i32 2 to i64
  %t917 = sub i64 %t916, 1
  %t918 = sext i32 2 to i64
  %t919 = mul i64 1, %t918
  %t920 = sext i32 2 to i64
  %t921 = mul i64 %t919, %t920
  %t922 = mul i64 %t917, %t921
  %t923 = add i64 %t915, %t922
  %t924 = getelementptr float, ptr %t31, i64 %t923
  store float 5.120000243186951e-1, ptr %t924
  %t925 = sext i32 2 to i64
  %t926 = sub i64 %t925, 1
  %t927 = mul i64 %t926, 1
  %t928 = add i64 0, %t927
  %t929 = sext i32 1 to i64
  %t930 = sub i64 %t929, 1
  %t931 = sext i32 2 to i64
  %t932 = mul i64 1, %t931
  %t933 = mul i64 %t930, %t932
  %t934 = add i64 %t928, %t933
  %t935 = sext i32 2 to i64
  %t936 = sub i64 %t935, 1
  %t937 = sext i32 2 to i64
  %t938 = mul i64 1, %t937
  %t939 = sext i32 2 to i64
  %t940 = mul i64 %t938, %t939
  %t941 = mul i64 %t936, %t940
  %t942 = add i64 %t934, %t941
  %t943 = getelementptr float, ptr %t31, i64 %t942
  %t944 = fsub float 0.0, 5.120000243186951e-1
  store float %t944, ptr %t943
  %t945 = sext i32 1 to i64
  %t946 = sub i64 %t945, 1
  %t947 = mul i64 %t946, 1
  %t948 = add i64 0, %t947
  %t949 = sext i32 2 to i64
  %t950 = sub i64 %t949, 1
  %t951 = sext i32 2 to i64
  %t952 = mul i64 1, %t951
  %t953 = mul i64 %t950, %t952
  %t954 = add i64 %t948, %t953
  %t955 = sext i32 2 to i64
  %t956 = sub i64 %t955, 1
  %t957 = sext i32 2 to i64
  %t958 = mul i64 1, %t957
  %t959 = sext i32 2 to i64
  %t960 = mul i64 %t958, %t959
  %t961 = mul i64 %t956, %t960
  %t962 = add i64 %t954, %t961
  %t963 = getelementptr float, ptr %t31, i64 %t962
  %t964 = fsub float 0.0, 3.2767e4
  store float %t964, ptr %t963
  %t965 = sext i32 2 to i64
  %t966 = sub i64 %t965, 1
  %t967 = mul i64 %t966, 1
  %t968 = add i64 0, %t967
  %t969 = sext i32 2 to i64
  %t970 = sub i64 %t969, 1
  %t971 = sext i32 2 to i64
  %t972 = mul i64 1, %t971
  %t973 = mul i64 %t970, %t972
  %t974 = add i64 %t968, %t973
  %t975 = sext i32 2 to i64
  %t976 = sub i64 %t975, 1
  %t977 = sext i32 2 to i64
  %t978 = mul i64 1, %t977
  %t979 = sext i32 2 to i64
  %t980 = mul i64 %t978, %t979
  %t981 = mul i64 %t976, %t980
  %t982 = add i64 %t974, %t981
  %t983 = getelementptr float, ptr %t31, i64 %t982
  store float 3.2767e4, ptr %t983
  store i32 11, ptr %t35
  %t984 = sub i32 0, 11
  store i32 %t984, ptr %t36
  store i32 777, ptr %t37
  %t985 = sub i32 0, 777
  store i32 %t985, ptr %t38
  store i32 512, ptr %t39
  %t986 = sub i32 0, 512
  store i32 %t986, ptr %t40
  %t987 = sub i32 0, 32767
  store i32 %t987, ptr %t41
  store i32 32767, ptr %t42
  store float 1.1e1, ptr %t43
  %t988 = fsub float 0.0, 1.1e1
  store float %t988, ptr %t44
  store float 7.769999980926514e0, ptr %t45
  %t989 = fsub float 0.0, 7.769999980926514e0
  store float %t989, ptr %t46
  store float 5.120000243186951e-1, ptr %t47
  %t990 = fsub float 0.0, 5.120000243186951e-1
  store float %t990, ptr %t48
  %t991 = fsub float 0.0, 3.2767e4
  store float %t991, ptr %t49
  store float 3.2767e4, ptr %t50
  %t992 = zext i1 1 to i32
  store i32 %t992, ptr %t3
  %t993 = zext i1 0 to i32
  store i32 %t993, ptr %t4
  %t994 = zext i1 1 to i32
  store i32 %t994, ptr %t10
  %t995 = zext i1 0 to i32
  store i32 %t995, ptr %t11
  %t996 = zext i1 1 to i32
  store i32 %t996, ptr %t14
  %t997 = zext i1 0 to i32
  store i32 %t997, ptr %t15
  %t998 = zext i1 1 to i32
  store i32 %t998, ptr %t16
  %t999 = zext i1 0 to i32
  store i32 %t999, ptr %t17
  store i32 5, ptr %t51
  store i32 6, ptr %t52
  store i32 0, ptr %t53
  store i32 0, ptr %t54
  store i32 0, ptr %t55
  store i32 0, ptr %t56
  %t1000 = load i32, ptr %t52
  %t1001 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1000, ptr %t1001, ptr null, ptr null, i32 0, i32 0)
  br label %bb40
bb40:
  %t1002 = load i32, ptr %t52
  %t1003 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1002, ptr %t1003, ptr null, ptr null, i32 0, i32 0)
  br label %bb41
bb41:
  %t1004 = load i32, ptr %t52
  %t1005 = getelementptr [35 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1004, ptr %t1005, ptr null, ptr null, i32 0, i32 0)
  br label %bb42
bb42:
  %t1006 = load i32, ptr %t52
  %t1007 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1006, ptr %t1007, ptr null, ptr null, i32 0, i32 0)
  br label %bb43
bb43:
  %t1008 = load i32, ptr %t52
  %t1009 = getelementptr [49 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1008, ptr %t1009, ptr null, ptr null, i32 0, i32 0)
  br label %bb44
bb44:
  %t1010 = load i32, ptr %t52
  %t1011 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1010, ptr %t1011, ptr null, ptr null, i32 0, i32 0)
  br label %bb45
bb45:
  %t1012 = load i32, ptr %t52
  %t1013 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1012, ptr %t1013, ptr null, ptr null, i32 0, i32 0)
  br label %bb46
bb46:
  %t1014 = load i32, ptr %t52
  %t1015 = getelementptr [32 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1014, ptr %t1015, ptr null, ptr null, i32 0, i32 0)
  br label %bb47
bb47:
  %t1016 = load i32, ptr %t52
  %t1017 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1016, ptr %t1017, ptr null, ptr null, i32 0, i32 0)
  br label %bb48
bb48:
  %t1018 = load i32, ptr %t52
  %t1019 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1018, ptr %t1019, ptr null, ptr null, i32 0, i32 0)
  br label %bb49
bb49:
  %t1020 = load i32, ptr %t52
  %t1021 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1020, ptr %t1021, ptr null, ptr null, i32 0, i32 0)
  br label %bb50
bb50:
  %t1022 = load i32, ptr %t52
  %t1023 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1022, ptr %t1023, ptr null, ptr null, i32 0, i32 0)
  br label %bb51
bb51:
  store i32 9, ptr %t57
  store i32 413, ptr %t58
  %t1024 = load i32, ptr %t57
  store i32 %t1024, ptr %t59
  store i32 214, ptr %t60
  store i32 80, ptr %t61
  store i32 0, ptr %t62
  store i32 0, ptr %t63
  store i32 1, ptr %t64
  %t1025 = load i32, ptr %t56
  %t1026 = icmp slt i32 %t1025, 0
  br i1 %t1026, label %L30010, label %arith_if_zero0
arith_if_zero0:
  %t1027 = icmp eq i32 %t1025, 0
  br i1 %t1027, label %L10, label %L30010
L10:
  br label %bb61
bb61:
  store i32 1, ptr %t65
  store i32 0, ptr %t66
  %t1028 = load i32, ptr %t57
  %t1029 = getelementptr [7 x i8], ptr @str9, i32 0, i32 0
  %t1030 = call i32 @col6forge_open_ex(i32 %t1028, ptr null, i32 0, ptr %t1029, i32 6, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, i32 80, i32 1)
  br label %bb64
bb64:
  store i32 1, ptr %t66
  br label %L40010
L40010:
  %t1031 = load i32, ptr %t66
  %t1032 = sub i32 %t1031, 1
  %t1033 = icmp slt i32 %t1032, 0
  br i1 %t1033, label %L20010, label %arith_if_zero1
arith_if_zero1:
  %t1034 = icmp eq i32 %t1032, 0
  br i1 %t1034, label %L10010, label %L20010
L30010:
  %t1035 = load i32, ptr %t55
  %t1036 = add i32 %t1035, 1
  store i32 %t1036, ptr %t55
  br label %bb67
bb67:
  %t1037 = load i32, ptr %t52
  %t1038 = load i32, ptr %t64
  %t1039 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t1040 = alloca i32, i32 1
  %t1041 = getelementptr i32, ptr %t1040, i32 0
  store i32 %t1038, ptr %t1041
  %t1042 = alloca ptr, i32 1
  %t1043 = getelementptr ptr, ptr %t1042, i32 0
  store ptr %t1041, ptr %t1043
  %t1044 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1037, ptr %t1039, ptr %t1042, ptr %t1044, i32 1, i32 0)
  br label %bb68
bb68:
  %t1045 = load i32, ptr %t56
  %t1046 = icmp slt i32 %t1045, 0
  br i1 %t1046, label %L10010, label %arith_if_zero2
arith_if_zero2:
  %t1047 = icmp eq i32 %t1045, 0
  br i1 %t1047, label %L21, label %L20010
L10010:
  %t1048 = load i32, ptr %t53
  %t1049 = add i32 %t1048, 1
  store i32 %t1049, ptr %t53
  br label %bb70
bb70:
  %t1050 = load i32, ptr %t52
  %t1051 = load i32, ptr %t64
  %t1052 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1053 = alloca i32, i32 1
  %t1054 = getelementptr i32, ptr %t1053, i32 0
  store i32 %t1051, ptr %t1054
  %t1055 = alloca ptr, i32 1
  %t1056 = getelementptr ptr, ptr %t1055, i32 0
  store ptr %t1054, ptr %t1056
  %t1057 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1050, ptr %t1052, ptr %t1055, ptr %t1057, i32 1, i32 0)
  br label %bb71
bb71:
  br label %L21
L20010:
  %t1058 = load i32, ptr %t54
  %t1059 = add i32 %t1058, 1
  store i32 %t1059, ptr %t54
  br label %bb73
bb73:
  %t1060 = load i32, ptr %t52
  %t1061 = load i32, ptr %t64
  %t1062 = load i32, ptr %t66
  %t1063 = load i32, ptr %t65
  %t1064 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1065 = alloca i32, i32 3
  %t1066 = getelementptr i32, ptr %t1065, i32 0
  store i32 %t1061, ptr %t1066
  %t1067 = getelementptr i32, ptr %t1065, i32 1
  store i32 %t1062, ptr %t1067
  %t1068 = getelementptr i32, ptr %t1065, i32 2
  store i32 %t1063, ptr %t1068
  %t1069 = alloca ptr, i32 3
  %t1070 = getelementptr ptr, ptr %t1069, i32 0
  store ptr %t1066, ptr %t1070
  %t1071 = getelementptr ptr, ptr %t1069, i32 1
  store ptr %t1067, ptr %t1071
  %t1072 = getelementptr ptr, ptr %t1069, i32 2
  store ptr %t1068, ptr %t1072
  %t1073 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1060, ptr %t1064, ptr %t1069, ptr %t1073, i32 3, i32 0)
  br label %L21
L21:
  br label %bb75
bb75:
  store i32 2, ptr %t64
  %t1074 = load i32, ptr %t56
  %t1075 = icmp slt i32 %t1074, 0
  br i1 %t1075, label %L30020, label %arith_if_zero3
arith_if_zero3:
  %t1076 = icmp eq i32 %t1074, 0
  br i1 %t1076, label %L20, label %L30020
L20:
  br label %bb78
bb78:
  store i32 01, ptr %t62
  store i32 01, ptr %t65
  %t1077 = load i32, ptr %t57
  %t1078 = call i32 @col6forge_stream_rec_guard(i32 %t1077)
  %t1079 = load i32, ptr %t57
  %t1080 = load i32, ptr %t58
  %t1081 = load i32, ptr %t59
  %t1082 = load i32, ptr %t60
  %t1083 = load i32, ptr %t61
  %t1084 = load i32, ptr %t62
  %t1085 = load i32, ptr %t63
  %t1086 = load i32, ptr %t35
  %t1087 = load i32, ptr %t36
  %t1088 = load i32, ptr %t37
  %t1089 = load i32, ptr %t38
  %t1090 = load i32, ptr %t39
  %t1091 = load i32, ptr %t40
  %t1092 = load i32, ptr %t41
  %t1093 = load i32, ptr %t42
  %t1094 = alloca ptr, i32 14
  %t1095 = getelementptr ptr, ptr %t1094, i32 0
  store ptr %t58, ptr %t1095
  %t1096 = getelementptr ptr, ptr %t1094, i32 1
  store ptr %t59, ptr %t1096
  %t1097 = getelementptr ptr, ptr %t1094, i32 2
  store ptr %t60, ptr %t1097
  %t1098 = getelementptr ptr, ptr %t1094, i32 3
  store ptr %t61, ptr %t1098
  %t1099 = getelementptr ptr, ptr %t1094, i32 4
  store ptr %t62, ptr %t1099
  %t1100 = getelementptr ptr, ptr %t1094, i32 5
  store ptr %t63, ptr %t1100
  %t1101 = getelementptr ptr, ptr %t1094, i32 6
  store ptr %t35, ptr %t1101
  %t1102 = getelementptr ptr, ptr %t1094, i32 7
  store ptr %t36, ptr %t1102
  %t1103 = getelementptr ptr, ptr %t1094, i32 8
  store ptr %t37, ptr %t1103
  %t1104 = getelementptr ptr, ptr %t1094, i32 9
  store ptr %t38, ptr %t1104
  %t1105 = getelementptr ptr, ptr %t1094, i32 10
  store ptr %t39, ptr %t1105
  %t1106 = getelementptr ptr, ptr %t1094, i32 11
  store ptr %t40, ptr %t1106
  %t1107 = getelementptr ptr, ptr %t1094, i32 12
  store ptr %t41, ptr %t1107
  %t1108 = getelementptr ptr, ptr %t1094, i32 13
  store ptr %t42, ptr %t1108
  %t1109 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t1110 = alloca i32, i32 14
  %t1111 = getelementptr i32, ptr %t1110, i32 0
  store i32 0, ptr %t1111
  %t1112 = getelementptr i32, ptr %t1110, i32 1
  store i32 0, ptr %t1112
  %t1113 = getelementptr i32, ptr %t1110, i32 2
  store i32 0, ptr %t1113
  %t1114 = getelementptr i32, ptr %t1110, i32 3
  store i32 0, ptr %t1114
  %t1115 = getelementptr i32, ptr %t1110, i32 4
  store i32 0, ptr %t1115
  %t1116 = getelementptr i32, ptr %t1110, i32 5
  store i32 0, ptr %t1116
  %t1117 = getelementptr i32, ptr %t1110, i32 6
  store i32 0, ptr %t1117
  %t1118 = getelementptr i32, ptr %t1110, i32 7
  store i32 0, ptr %t1118
  %t1119 = getelementptr i32, ptr %t1110, i32 8
  store i32 0, ptr %t1119
  %t1120 = getelementptr i32, ptr %t1110, i32 9
  store i32 0, ptr %t1120
  %t1121 = getelementptr i32, ptr %t1110, i32 10
  store i32 0, ptr %t1121
  %t1122 = getelementptr i32, ptr %t1110, i32 11
  store i32 0, ptr %t1122
  %t1123 = getelementptr i32, ptr %t1110, i32 12
  store i32 0, ptr %t1123
  %t1124 = getelementptr i32, ptr %t1110, i32 13
  store i32 0, ptr %t1124
  call void @col6forge_write_direct_typed(i32 %t1079, i32 01, ptr %t1094, ptr %t1109, ptr %t1110, i32 14)
  br label %bb81
bb81:
  %t1125 = load i32, ptr %t62
  store i32 %t1125, ptr %t66
  br label %L40020
L40020:
  %t1126 = load i32, ptr %t66
  %t1127 = sub i32 %t1126, 01
  %t1128 = icmp slt i32 %t1127, 0
  br i1 %t1128, label %L20020, label %arith_if_zero4
arith_if_zero4:
  %t1129 = icmp eq i32 %t1127, 0
  br i1 %t1129, label %L10020, label %L20020
L30020:
  %t1130 = load i32, ptr %t55
  %t1131 = add i32 %t1130, 1
  store i32 %t1131, ptr %t55
  br label %bb84
bb84:
  %t1132 = load i32, ptr %t52
  %t1133 = load i32, ptr %t64
  %t1134 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t1135 = alloca i32, i32 1
  %t1136 = getelementptr i32, ptr %t1135, i32 0
  store i32 %t1133, ptr %t1136
  %t1137 = alloca ptr, i32 1
  %t1138 = getelementptr ptr, ptr %t1137, i32 0
  store ptr %t1136, ptr %t1138
  %t1139 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1132, ptr %t1134, ptr %t1137, ptr %t1139, i32 1, i32 0)
  br label %bb85
bb85:
  %t1140 = load i32, ptr %t56
  %t1141 = icmp slt i32 %t1140, 0
  br i1 %t1141, label %L10020, label %arith_if_zero5
arith_if_zero5:
  %t1142 = icmp eq i32 %t1140, 0
  br i1 %t1142, label %L31, label %L20020
L10020:
  %t1143 = load i32, ptr %t53
  %t1144 = add i32 %t1143, 1
  store i32 %t1144, ptr %t53
  br label %bb87
bb87:
  %t1145 = load i32, ptr %t52
  %t1146 = load i32, ptr %t64
  %t1147 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1148 = alloca i32, i32 1
  %t1149 = getelementptr i32, ptr %t1148, i32 0
  store i32 %t1146, ptr %t1149
  %t1150 = alloca ptr, i32 1
  %t1151 = getelementptr ptr, ptr %t1150, i32 0
  store ptr %t1149, ptr %t1151
  %t1152 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1145, ptr %t1147, ptr %t1150, ptr %t1152, i32 1, i32 0)
  br label %bb88
bb88:
  br label %L31
L20020:
  %t1153 = load i32, ptr %t54
  %t1154 = add i32 %t1153, 1
  store i32 %t1154, ptr %t54
  br label %bb90
bb90:
  %t1155 = load i32, ptr %t52
  %t1156 = load i32, ptr %t64
  %t1157 = load i32, ptr %t66
  %t1158 = load i32, ptr %t65
  %t1159 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1160 = alloca i32, i32 3
  %t1161 = getelementptr i32, ptr %t1160, i32 0
  store i32 %t1156, ptr %t1161
  %t1162 = getelementptr i32, ptr %t1160, i32 1
  store i32 %t1157, ptr %t1162
  %t1163 = getelementptr i32, ptr %t1160, i32 2
  store i32 %t1158, ptr %t1163
  %t1164 = alloca ptr, i32 3
  %t1165 = getelementptr ptr, ptr %t1164, i32 0
  store ptr %t1161, ptr %t1165
  %t1166 = getelementptr ptr, ptr %t1164, i32 1
  store ptr %t1162, ptr %t1166
  %t1167 = getelementptr ptr, ptr %t1164, i32 2
  store ptr %t1163, ptr %t1167
  %t1168 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1155, ptr %t1159, ptr %t1164, ptr %t1168, i32 3, i32 0)
  br label %L31
L31:
  br label %bb92
bb92:
  store i32 3, ptr %t64
  %t1169 = load i32, ptr %t56
  %t1170 = icmp slt i32 %t1169, 0
  br i1 %t1170, label %L30030, label %arith_if_zero6
arith_if_zero6:
  %t1171 = icmp eq i32 %t1169, 0
  br i1 %t1171, label %L30, label %L30030
L30:
  br label %bb95
bb95:
  store i32 02, ptr %t62
  store i32 02, ptr %t65
  %t1172 = load i32, ptr %t57
  %t1173 = call i32 @col6forge_stream_rec_guard(i32 %t1172)
  %t1174 = load i32, ptr %t57
  %t1175 = load i32, ptr %t58
  %t1176 = load i32, ptr %t59
  %t1177 = load i32, ptr %t60
  %t1178 = load i32, ptr %t61
  %t1179 = load i32, ptr %t62
  %t1180 = load i32, ptr %t63
  %t1181 = load float, ptr %t43
  %t1182 = load float, ptr %t44
  %t1183 = load float, ptr %t45
  %t1184 = load float, ptr %t46
  %t1185 = load float, ptr %t47
  %t1186 = load float, ptr %t48
  %t1187 = load float, ptr %t49
  %t1188 = load float, ptr %t50
  %t1189 = alloca ptr, i32 14
  %t1190 = getelementptr ptr, ptr %t1189, i32 0
  store ptr %t58, ptr %t1190
  %t1191 = getelementptr ptr, ptr %t1189, i32 1
  store ptr %t59, ptr %t1191
  %t1192 = getelementptr ptr, ptr %t1189, i32 2
  store ptr %t60, ptr %t1192
  %t1193 = getelementptr ptr, ptr %t1189, i32 3
  store ptr %t61, ptr %t1193
  %t1194 = getelementptr ptr, ptr %t1189, i32 4
  store ptr %t62, ptr %t1194
  %t1195 = getelementptr ptr, ptr %t1189, i32 5
  store ptr %t63, ptr %t1195
  %t1196 = getelementptr ptr, ptr %t1189, i32 6
  store ptr %t43, ptr %t1196
  %t1197 = getelementptr ptr, ptr %t1189, i32 7
  store ptr %t44, ptr %t1197
  %t1198 = getelementptr ptr, ptr %t1189, i32 8
  store ptr %t45, ptr %t1198
  %t1199 = getelementptr ptr, ptr %t1189, i32 9
  store ptr %t46, ptr %t1199
  %t1200 = getelementptr ptr, ptr %t1189, i32 10
  store ptr %t47, ptr %t1200
  %t1201 = getelementptr ptr, ptr %t1189, i32 11
  store ptr %t48, ptr %t1201
  %t1202 = getelementptr ptr, ptr %t1189, i32 12
  store ptr %t49, ptr %t1202
  %t1203 = getelementptr ptr, ptr %t1189, i32 13
  store ptr %t50, ptr %t1203
  %t1204 = getelementptr [15 x i8], ptr @str16, i32 0, i32 0
  %t1205 = alloca i32, i32 14
  %t1206 = getelementptr i32, ptr %t1205, i32 0
  store i32 0, ptr %t1206
  %t1207 = getelementptr i32, ptr %t1205, i32 1
  store i32 0, ptr %t1207
  %t1208 = getelementptr i32, ptr %t1205, i32 2
  store i32 0, ptr %t1208
  %t1209 = getelementptr i32, ptr %t1205, i32 3
  store i32 0, ptr %t1209
  %t1210 = getelementptr i32, ptr %t1205, i32 4
  store i32 0, ptr %t1210
  %t1211 = getelementptr i32, ptr %t1205, i32 5
  store i32 0, ptr %t1211
  %t1212 = getelementptr i32, ptr %t1205, i32 6
  store i32 0, ptr %t1212
  %t1213 = getelementptr i32, ptr %t1205, i32 7
  store i32 0, ptr %t1213
  %t1214 = getelementptr i32, ptr %t1205, i32 8
  store i32 0, ptr %t1214
  %t1215 = getelementptr i32, ptr %t1205, i32 9
  store i32 0, ptr %t1215
  %t1216 = getelementptr i32, ptr %t1205, i32 10
  store i32 0, ptr %t1216
  %t1217 = getelementptr i32, ptr %t1205, i32 11
  store i32 0, ptr %t1217
  %t1218 = getelementptr i32, ptr %t1205, i32 12
  store i32 0, ptr %t1218
  %t1219 = getelementptr i32, ptr %t1205, i32 13
  store i32 0, ptr %t1219
  call void @col6forge_write_direct_typed(i32 %t1174, i32 02, ptr %t1189, ptr %t1204, ptr %t1205, i32 14)
  br label %bb98
bb98:
  %t1220 = load i32, ptr %t62
  store i32 %t1220, ptr %t66
  br label %L40030
L40030:
  %t1221 = load i32, ptr %t66
  %t1222 = sub i32 %t1221, 02
  %t1223 = icmp slt i32 %t1222, 0
  br i1 %t1223, label %L20030, label %arith_if_zero7
arith_if_zero7:
  %t1224 = icmp eq i32 %t1222, 0
  br i1 %t1224, label %L10030, label %L20030
L30030:
  %t1225 = load i32, ptr %t55
  %t1226 = add i32 %t1225, 1
  store i32 %t1226, ptr %t55
  br label %bb101
bb101:
  %t1227 = load i32, ptr %t52
  %t1228 = load i32, ptr %t64
  %t1229 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t1230 = alloca i32, i32 1
  %t1231 = getelementptr i32, ptr %t1230, i32 0
  store i32 %t1228, ptr %t1231
  %t1232 = alloca ptr, i32 1
  %t1233 = getelementptr ptr, ptr %t1232, i32 0
  store ptr %t1231, ptr %t1233
  %t1234 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1227, ptr %t1229, ptr %t1232, ptr %t1234, i32 1, i32 0)
  br label %bb102
bb102:
  %t1235 = load i32, ptr %t56
  %t1236 = icmp slt i32 %t1235, 0
  br i1 %t1236, label %L10030, label %arith_if_zero8
arith_if_zero8:
  %t1237 = icmp eq i32 %t1235, 0
  br i1 %t1237, label %L41, label %L20030
L10030:
  %t1238 = load i32, ptr %t53
  %t1239 = add i32 %t1238, 1
  store i32 %t1239, ptr %t53
  br label %bb104
bb104:
  %t1240 = load i32, ptr %t52
  %t1241 = load i32, ptr %t64
  %t1242 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1243 = alloca i32, i32 1
  %t1244 = getelementptr i32, ptr %t1243, i32 0
  store i32 %t1241, ptr %t1244
  %t1245 = alloca ptr, i32 1
  %t1246 = getelementptr ptr, ptr %t1245, i32 0
  store ptr %t1244, ptr %t1246
  %t1247 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1240, ptr %t1242, ptr %t1245, ptr %t1247, i32 1, i32 0)
  br label %bb105
bb105:
  br label %L41
L20030:
  %t1248 = load i32, ptr %t54
  %t1249 = add i32 %t1248, 1
  store i32 %t1249, ptr %t54
  br label %bb107
bb107:
  %t1250 = load i32, ptr %t52
  %t1251 = load i32, ptr %t64
  %t1252 = load i32, ptr %t66
  %t1253 = load i32, ptr %t65
  %t1254 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1255 = alloca i32, i32 3
  %t1256 = getelementptr i32, ptr %t1255, i32 0
  store i32 %t1251, ptr %t1256
  %t1257 = getelementptr i32, ptr %t1255, i32 1
  store i32 %t1252, ptr %t1257
  %t1258 = getelementptr i32, ptr %t1255, i32 2
  store i32 %t1253, ptr %t1258
  %t1259 = alloca ptr, i32 3
  %t1260 = getelementptr ptr, ptr %t1259, i32 0
  store ptr %t1256, ptr %t1260
  %t1261 = getelementptr ptr, ptr %t1259, i32 1
  store ptr %t1257, ptr %t1261
  %t1262 = getelementptr ptr, ptr %t1259, i32 2
  store ptr %t1258, ptr %t1262
  %t1263 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1250, ptr %t1254, ptr %t1259, ptr %t1263, i32 3, i32 0)
  br label %L41
L41:
  br label %bb109
bb109:
  store i32 4, ptr %t64
  %t1264 = load i32, ptr %t56
  %t1265 = icmp slt i32 %t1264, 0
  br i1 %t1265, label %L30040, label %arith_if_zero9
arith_if_zero9:
  %t1266 = icmp eq i32 %t1264, 0
  br i1 %t1266, label %L40, label %L30040
L40:
  br label %bb112
bb112:
  store i32 03, ptr %t62
  store i32 03, ptr %t65
  %t1267 = load i32, ptr %t57
  %t1268 = call i32 @col6forge_stream_rec_guard(i32 %t1267)
  %t1269 = load i32, ptr %t57
  %t1270 = load i32, ptr %t58
  %t1271 = load i32, ptr %t59
  %t1272 = load i32, ptr %t60
  %t1273 = load i32, ptr %t61
  %t1274 = load i32, ptr %t62
  %t1275 = load i32, ptr %t63
  %t1276 = load i32, ptr %t3
  %t1277 = trunc i32 %t1276 to i1
  %t1278 = load i32, ptr %t4
  %t1279 = trunc i32 %t1278 to i1
  %t1280 = load i32, ptr %t10
  %t1281 = trunc i32 %t1280 to i1
  %t1282 = load i32, ptr %t11
  %t1283 = trunc i32 %t1282 to i1
  %t1284 = load i32, ptr %t14
  %t1285 = trunc i32 %t1284 to i1
  %t1286 = load i32, ptr %t15
  %t1287 = trunc i32 %t1286 to i1
  %t1288 = load i32, ptr %t16
  %t1289 = trunc i32 %t1288 to i1
  %t1290 = load i32, ptr %t17
  %t1291 = trunc i32 %t1290 to i1
  %t1292 = alloca ptr, i32 14
  %t1293 = getelementptr ptr, ptr %t1292, i32 0
  store ptr %t58, ptr %t1293
  %t1294 = getelementptr ptr, ptr %t1292, i32 1
  store ptr %t59, ptr %t1294
  %t1295 = getelementptr ptr, ptr %t1292, i32 2
  store ptr %t60, ptr %t1295
  %t1296 = getelementptr ptr, ptr %t1292, i32 3
  store ptr %t61, ptr %t1296
  %t1297 = getelementptr ptr, ptr %t1292, i32 4
  store ptr %t62, ptr %t1297
  %t1298 = getelementptr ptr, ptr %t1292, i32 5
  store ptr %t63, ptr %t1298
  %t1299 = getelementptr ptr, ptr %t1292, i32 6
  store ptr %t3, ptr %t1299
  %t1300 = getelementptr ptr, ptr %t1292, i32 7
  store ptr %t4, ptr %t1300
  %t1301 = getelementptr ptr, ptr %t1292, i32 8
  store ptr %t10, ptr %t1301
  %t1302 = getelementptr ptr, ptr %t1292, i32 9
  store ptr %t11, ptr %t1302
  %t1303 = getelementptr ptr, ptr %t1292, i32 10
  store ptr %t14, ptr %t1303
  %t1304 = getelementptr ptr, ptr %t1292, i32 11
  store ptr %t15, ptr %t1304
  %t1305 = getelementptr ptr, ptr %t1292, i32 12
  store ptr %t16, ptr %t1305
  %t1306 = getelementptr ptr, ptr %t1292, i32 13
  store ptr %t17, ptr %t1306
  %t1307 = getelementptr [15 x i8], ptr @str17, i32 0, i32 0
  %t1308 = alloca i32, i32 14
  %t1309 = getelementptr i32, ptr %t1308, i32 0
  store i32 0, ptr %t1309
  %t1310 = getelementptr i32, ptr %t1308, i32 1
  store i32 0, ptr %t1310
  %t1311 = getelementptr i32, ptr %t1308, i32 2
  store i32 0, ptr %t1311
  %t1312 = getelementptr i32, ptr %t1308, i32 3
  store i32 0, ptr %t1312
  %t1313 = getelementptr i32, ptr %t1308, i32 4
  store i32 0, ptr %t1313
  %t1314 = getelementptr i32, ptr %t1308, i32 5
  store i32 0, ptr %t1314
  %t1315 = getelementptr i32, ptr %t1308, i32 6
  store i32 0, ptr %t1315
  %t1316 = getelementptr i32, ptr %t1308, i32 7
  store i32 0, ptr %t1316
  %t1317 = getelementptr i32, ptr %t1308, i32 8
  store i32 0, ptr %t1317
  %t1318 = getelementptr i32, ptr %t1308, i32 9
  store i32 0, ptr %t1318
  %t1319 = getelementptr i32, ptr %t1308, i32 10
  store i32 0, ptr %t1319
  %t1320 = getelementptr i32, ptr %t1308, i32 11
  store i32 0, ptr %t1320
  %t1321 = getelementptr i32, ptr %t1308, i32 12
  store i32 0, ptr %t1321
  %t1322 = getelementptr i32, ptr %t1308, i32 13
  store i32 0, ptr %t1322
  call void @col6forge_write_direct_typed(i32 %t1269, i32 03, ptr %t1292, ptr %t1307, ptr %t1308, i32 14)
  br label %bb115
bb115:
  %t1323 = load i32, ptr %t62
  store i32 %t1323, ptr %t66
  br label %L40040
L40040:
  %t1324 = load i32, ptr %t66
  %t1325 = sub i32 %t1324, 03
  %t1326 = icmp slt i32 %t1325, 0
  br i1 %t1326, label %L20040, label %arith_if_zero10
arith_if_zero10:
  %t1327 = icmp eq i32 %t1325, 0
  br i1 %t1327, label %L10040, label %L20040
L30040:
  %t1328 = load i32, ptr %t55
  %t1329 = add i32 %t1328, 1
  store i32 %t1329, ptr %t55
  br label %bb118
bb118:
  %t1330 = load i32, ptr %t52
  %t1331 = load i32, ptr %t64
  %t1332 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t1333 = alloca i32, i32 1
  %t1334 = getelementptr i32, ptr %t1333, i32 0
  store i32 %t1331, ptr %t1334
  %t1335 = alloca ptr, i32 1
  %t1336 = getelementptr ptr, ptr %t1335, i32 0
  store ptr %t1334, ptr %t1336
  %t1337 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1330, ptr %t1332, ptr %t1335, ptr %t1337, i32 1, i32 0)
  br label %bb119
bb119:
  %t1338 = load i32, ptr %t56
  %t1339 = icmp slt i32 %t1338, 0
  br i1 %t1339, label %L10040, label %arith_if_zero11
arith_if_zero11:
  %t1340 = icmp eq i32 %t1338, 0
  br i1 %t1340, label %L51, label %L20040
L10040:
  %t1341 = load i32, ptr %t53
  %t1342 = add i32 %t1341, 1
  store i32 %t1342, ptr %t53
  br label %bb121
bb121:
  %t1343 = load i32, ptr %t52
  %t1344 = load i32, ptr %t64
  %t1345 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1346 = alloca i32, i32 1
  %t1347 = getelementptr i32, ptr %t1346, i32 0
  store i32 %t1344, ptr %t1347
  %t1348 = alloca ptr, i32 1
  %t1349 = getelementptr ptr, ptr %t1348, i32 0
  store ptr %t1347, ptr %t1349
  %t1350 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1343, ptr %t1345, ptr %t1348, ptr %t1350, i32 1, i32 0)
  br label %bb122
bb122:
  br label %L51
L20040:
  %t1351 = load i32, ptr %t54
  %t1352 = add i32 %t1351, 1
  store i32 %t1352, ptr %t54
  br label %bb124
bb124:
  %t1353 = load i32, ptr %t52
  %t1354 = load i32, ptr %t64
  %t1355 = load i32, ptr %t66
  %t1356 = load i32, ptr %t65
  %t1357 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1358 = alloca i32, i32 3
  %t1359 = getelementptr i32, ptr %t1358, i32 0
  store i32 %t1354, ptr %t1359
  %t1360 = getelementptr i32, ptr %t1358, i32 1
  store i32 %t1355, ptr %t1360
  %t1361 = getelementptr i32, ptr %t1358, i32 2
  store i32 %t1356, ptr %t1361
  %t1362 = alloca ptr, i32 3
  %t1363 = getelementptr ptr, ptr %t1362, i32 0
  store ptr %t1359, ptr %t1363
  %t1364 = getelementptr ptr, ptr %t1362, i32 1
  store ptr %t1360, ptr %t1364
  %t1365 = getelementptr ptr, ptr %t1362, i32 2
  store ptr %t1361, ptr %t1365
  %t1366 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1353, ptr %t1357, ptr %t1362, ptr %t1366, i32 3, i32 0)
  br label %L51
L51:
  br label %bb126
bb126:
  store i32 5, ptr %t64
  %t1367 = load i32, ptr %t56
  %t1368 = icmp slt i32 %t1367, 0
  br i1 %t1368, label %L30050, label %arith_if_zero12
arith_if_zero12:
  %t1369 = icmp eq i32 %t1367, 0
  br i1 %t1369, label %L50, label %L30050
L50:
  br label %bb129
bb129:
  store i32 04, ptr %t62
  store i32 04, ptr %t65
  %t1370 = load i32, ptr %t57
  %t1371 = call i32 @col6forge_stream_rec_guard(i32 %t1370)
  %t1372 = load i32, ptr %t57
  %t1373 = load i32, ptr %t58
  %t1374 = load i32, ptr %t59
  %t1375 = load i32, ptr %t60
  %t1376 = load i32, ptr %t61
  %t1377 = load i32, ptr %t62
  %t1378 = load i32, ptr %t63
  %t1379 = sext i32 1 to i64
  %t1380 = sub i64 %t1379, 1
  %t1381 = mul i64 %t1380, 1
  %t1382 = add i64 0, %t1381
  %t1383 = getelementptr i32, ptr %t23, i64 %t1382
  %t1384 = sext i32 1 to i64
  %t1385 = sub i64 %t1384, 1
  %t1386 = mul i64 %t1385, 1
  %t1387 = add i64 0, %t1386
  %t1388 = getelementptr i32, ptr %t23, i64 %t1387
  %t1389 = load i32, ptr %t1388
  %t1390 = sext i32 2 to i64
  %t1391 = sub i64 %t1390, 1
  %t1392 = mul i64 %t1391, 1
  %t1393 = add i64 0, %t1392
  %t1394 = getelementptr i32, ptr %t23, i64 %t1393
  %t1395 = sext i32 2 to i64
  %t1396 = sub i64 %t1395, 1
  %t1397 = mul i64 %t1396, 1
  %t1398 = add i64 0, %t1397
  %t1399 = getelementptr i32, ptr %t23, i64 %t1398
  %t1400 = load i32, ptr %t1399
  %t1401 = sext i32 1 to i64
  %t1402 = sub i64 %t1401, 1
  %t1403 = mul i64 %t1402, 1
  %t1404 = add i64 0, %t1403
  %t1405 = sext i32 2 to i64
  %t1406 = sub i64 %t1405, 1
  %t1407 = sext i32 2 to i64
  %t1408 = mul i64 1, %t1407
  %t1409 = mul i64 %t1406, %t1408
  %t1410 = add i64 %t1404, %t1409
  %t1411 = getelementptr i32, ptr %t24, i64 %t1410
  %t1412 = sext i32 1 to i64
  %t1413 = sub i64 %t1412, 1
  %t1414 = mul i64 %t1413, 1
  %t1415 = add i64 0, %t1414
  %t1416 = sext i32 2 to i64
  %t1417 = sub i64 %t1416, 1
  %t1418 = sext i32 2 to i64
  %t1419 = mul i64 1, %t1418
  %t1420 = mul i64 %t1417, %t1419
  %t1421 = add i64 %t1415, %t1420
  %t1422 = getelementptr i32, ptr %t24, i64 %t1421
  %t1423 = load i32, ptr %t1422
  %t1424 = sext i32 2 to i64
  %t1425 = sub i64 %t1424, 1
  %t1426 = mul i64 %t1425, 1
  %t1427 = add i64 0, %t1426
  %t1428 = sext i32 2 to i64
  %t1429 = sub i64 %t1428, 1
  %t1430 = sext i32 2 to i64
  %t1431 = mul i64 1, %t1430
  %t1432 = mul i64 %t1429, %t1431
  %t1433 = add i64 %t1427, %t1432
  %t1434 = getelementptr i32, ptr %t24, i64 %t1433
  %t1435 = sext i32 2 to i64
  %t1436 = sub i64 %t1435, 1
  %t1437 = mul i64 %t1436, 1
  %t1438 = add i64 0, %t1437
  %t1439 = sext i32 2 to i64
  %t1440 = sub i64 %t1439, 1
  %t1441 = sext i32 2 to i64
  %t1442 = mul i64 1, %t1441
  %t1443 = mul i64 %t1440, %t1442
  %t1444 = add i64 %t1438, %t1443
  %t1445 = getelementptr i32, ptr %t24, i64 %t1444
  %t1446 = load i32, ptr %t1445
  %t1447 = sext i32 1 to i64
  %t1448 = sub i64 %t1447, 1
  %t1449 = mul i64 %t1448, 1
  %t1450 = add i64 0, %t1449
  %t1451 = sext i32 1 to i64
  %t1452 = sub i64 %t1451, 1
  %t1453 = sext i32 2 to i64
  %t1454 = mul i64 1, %t1453
  %t1455 = mul i64 %t1452, %t1454
  %t1456 = add i64 %t1450, %t1455
  %t1457 = sext i32 2 to i64
  %t1458 = sub i64 %t1457, 1
  %t1459 = sext i32 2 to i64
  %t1460 = mul i64 1, %t1459
  %t1461 = sext i32 2 to i64
  %t1462 = mul i64 %t1460, %t1461
  %t1463 = mul i64 %t1458, %t1462
  %t1464 = add i64 %t1456, %t1463
  %t1465 = getelementptr i32, ptr %t25, i64 %t1464
  %t1466 = sext i32 1 to i64
  %t1467 = sub i64 %t1466, 1
  %t1468 = mul i64 %t1467, 1
  %t1469 = add i64 0, %t1468
  %t1470 = sext i32 1 to i64
  %t1471 = sub i64 %t1470, 1
  %t1472 = sext i32 2 to i64
  %t1473 = mul i64 1, %t1472
  %t1474 = mul i64 %t1471, %t1473
  %t1475 = add i64 %t1469, %t1474
  %t1476 = sext i32 2 to i64
  %t1477 = sub i64 %t1476, 1
  %t1478 = sext i32 2 to i64
  %t1479 = mul i64 1, %t1478
  %t1480 = sext i32 2 to i64
  %t1481 = mul i64 %t1479, %t1480
  %t1482 = mul i64 %t1477, %t1481
  %t1483 = add i64 %t1475, %t1482
  %t1484 = getelementptr i32, ptr %t25, i64 %t1483
  %t1485 = load i32, ptr %t1484
  %t1486 = sext i32 2 to i64
  %t1487 = sub i64 %t1486, 1
  %t1488 = mul i64 %t1487, 1
  %t1489 = add i64 0, %t1488
  %t1490 = sext i32 1 to i64
  %t1491 = sub i64 %t1490, 1
  %t1492 = sext i32 2 to i64
  %t1493 = mul i64 1, %t1492
  %t1494 = mul i64 %t1491, %t1493
  %t1495 = add i64 %t1489, %t1494
  %t1496 = sext i32 2 to i64
  %t1497 = sub i64 %t1496, 1
  %t1498 = sext i32 2 to i64
  %t1499 = mul i64 1, %t1498
  %t1500 = sext i32 2 to i64
  %t1501 = mul i64 %t1499, %t1500
  %t1502 = mul i64 %t1497, %t1501
  %t1503 = add i64 %t1495, %t1502
  %t1504 = getelementptr i32, ptr %t25, i64 %t1503
  %t1505 = sext i32 2 to i64
  %t1506 = sub i64 %t1505, 1
  %t1507 = mul i64 %t1506, 1
  %t1508 = add i64 0, %t1507
  %t1509 = sext i32 1 to i64
  %t1510 = sub i64 %t1509, 1
  %t1511 = sext i32 2 to i64
  %t1512 = mul i64 1, %t1511
  %t1513 = mul i64 %t1510, %t1512
  %t1514 = add i64 %t1508, %t1513
  %t1515 = sext i32 2 to i64
  %t1516 = sub i64 %t1515, 1
  %t1517 = sext i32 2 to i64
  %t1518 = mul i64 1, %t1517
  %t1519 = sext i32 2 to i64
  %t1520 = mul i64 %t1518, %t1519
  %t1521 = mul i64 %t1516, %t1520
  %t1522 = add i64 %t1514, %t1521
  %t1523 = getelementptr i32, ptr %t25, i64 %t1522
  %t1524 = load i32, ptr %t1523
  %t1525 = sext i32 7 to i64
  %t1526 = sub i64 %t1525, 1
  %t1527 = mul i64 %t1526, 1
  %t1528 = add i64 0, %t1527
  %t1529 = getelementptr i32, ptr %t23, i64 %t1528
  %t1530 = sext i32 7 to i64
  %t1531 = sub i64 %t1530, 1
  %t1532 = mul i64 %t1531, 1
  %t1533 = add i64 0, %t1532
  %t1534 = getelementptr i32, ptr %t23, i64 %t1533
  %t1535 = load i32, ptr %t1534
  %t1536 = sext i32 8 to i64
  %t1537 = sub i64 %t1536, 1
  %t1538 = mul i64 %t1537, 1
  %t1539 = add i64 0, %t1538
  %t1540 = getelementptr i32, ptr %t23, i64 %t1539
  %t1541 = sext i32 8 to i64
  %t1542 = sub i64 %t1541, 1
  %t1543 = mul i64 %t1542, 1
  %t1544 = add i64 0, %t1543
  %t1545 = getelementptr i32, ptr %t23, i64 %t1544
  %t1546 = load i32, ptr %t1545
  %t1547 = alloca ptr, i32 14
  %t1548 = getelementptr ptr, ptr %t1547, i32 0
  store ptr %t58, ptr %t1548
  %t1549 = getelementptr ptr, ptr %t1547, i32 1
  store ptr %t59, ptr %t1549
  %t1550 = getelementptr ptr, ptr %t1547, i32 2
  store ptr %t60, ptr %t1550
  %t1551 = getelementptr ptr, ptr %t1547, i32 3
  store ptr %t61, ptr %t1551
  %t1552 = getelementptr ptr, ptr %t1547, i32 4
  store ptr %t62, ptr %t1552
  %t1553 = getelementptr ptr, ptr %t1547, i32 5
  store ptr %t63, ptr %t1553
  %t1554 = getelementptr ptr, ptr %t1547, i32 6
  store ptr %t1383, ptr %t1554
  %t1555 = getelementptr ptr, ptr %t1547, i32 7
  store ptr %t1394, ptr %t1555
  %t1556 = getelementptr ptr, ptr %t1547, i32 8
  store ptr %t1411, ptr %t1556
  %t1557 = getelementptr ptr, ptr %t1547, i32 9
  store ptr %t1434, ptr %t1557
  %t1558 = getelementptr ptr, ptr %t1547, i32 10
  store ptr %t1465, ptr %t1558
  %t1559 = getelementptr ptr, ptr %t1547, i32 11
  store ptr %t1504, ptr %t1559
  %t1560 = getelementptr ptr, ptr %t1547, i32 12
  store ptr %t1529, ptr %t1560
  %t1561 = getelementptr ptr, ptr %t1547, i32 13
  store ptr %t1540, ptr %t1561
  %t1562 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t1563 = alloca i32, i32 14
  %t1564 = getelementptr i32, ptr %t1563, i32 0
  store i32 0, ptr %t1564
  %t1565 = getelementptr i32, ptr %t1563, i32 1
  store i32 0, ptr %t1565
  %t1566 = getelementptr i32, ptr %t1563, i32 2
  store i32 0, ptr %t1566
  %t1567 = getelementptr i32, ptr %t1563, i32 3
  store i32 0, ptr %t1567
  %t1568 = getelementptr i32, ptr %t1563, i32 4
  store i32 0, ptr %t1568
  %t1569 = getelementptr i32, ptr %t1563, i32 5
  store i32 0, ptr %t1569
  %t1570 = getelementptr i32, ptr %t1563, i32 6
  store i32 0, ptr %t1570
  %t1571 = getelementptr i32, ptr %t1563, i32 7
  store i32 0, ptr %t1571
  %t1572 = getelementptr i32, ptr %t1563, i32 8
  store i32 0, ptr %t1572
  %t1573 = getelementptr i32, ptr %t1563, i32 9
  store i32 0, ptr %t1573
  %t1574 = getelementptr i32, ptr %t1563, i32 10
  store i32 0, ptr %t1574
  %t1575 = getelementptr i32, ptr %t1563, i32 11
  store i32 0, ptr %t1575
  %t1576 = getelementptr i32, ptr %t1563, i32 12
  store i32 0, ptr %t1576
  %t1577 = getelementptr i32, ptr %t1563, i32 13
  store i32 0, ptr %t1577
  call void @col6forge_write_direct_typed(i32 %t1372, i32 04, ptr %t1547, ptr %t1562, ptr %t1563, i32 14)
  br label %bb132
bb132:
  %t1578 = load i32, ptr %t62
  store i32 %t1578, ptr %t66
  br label %L40050
L40050:
  %t1579 = load i32, ptr %t66
  %t1580 = sub i32 %t1579, 04
  %t1581 = icmp slt i32 %t1580, 0
  br i1 %t1581, label %L20050, label %arith_if_zero13
arith_if_zero13:
  %t1582 = icmp eq i32 %t1580, 0
  br i1 %t1582, label %L10050, label %L20050
L30050:
  %t1583 = load i32, ptr %t55
  %t1584 = add i32 %t1583, 1
  store i32 %t1584, ptr %t55
  br label %bb135
bb135:
  %t1585 = load i32, ptr %t52
  %t1586 = load i32, ptr %t64
  %t1587 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t1588 = alloca i32, i32 1
  %t1589 = getelementptr i32, ptr %t1588, i32 0
  store i32 %t1586, ptr %t1589
  %t1590 = alloca ptr, i32 1
  %t1591 = getelementptr ptr, ptr %t1590, i32 0
  store ptr %t1589, ptr %t1591
  %t1592 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1585, ptr %t1587, ptr %t1590, ptr %t1592, i32 1, i32 0)
  br label %bb136
bb136:
  %t1593 = load i32, ptr %t56
  %t1594 = icmp slt i32 %t1593, 0
  br i1 %t1594, label %L10050, label %arith_if_zero14
arith_if_zero14:
  %t1595 = icmp eq i32 %t1593, 0
  br i1 %t1595, label %L61, label %L20050
L10050:
  %t1596 = load i32, ptr %t53
  %t1597 = add i32 %t1596, 1
  store i32 %t1597, ptr %t53
  br label %bb138
bb138:
  %t1598 = load i32, ptr %t52
  %t1599 = load i32, ptr %t64
  %t1600 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1601 = alloca i32, i32 1
  %t1602 = getelementptr i32, ptr %t1601, i32 0
  store i32 %t1599, ptr %t1602
  %t1603 = alloca ptr, i32 1
  %t1604 = getelementptr ptr, ptr %t1603, i32 0
  store ptr %t1602, ptr %t1604
  %t1605 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1598, ptr %t1600, ptr %t1603, ptr %t1605, i32 1, i32 0)
  br label %bb139
bb139:
  br label %L61
L20050:
  %t1606 = load i32, ptr %t54
  %t1607 = add i32 %t1606, 1
  store i32 %t1607, ptr %t54
  br label %bb141
bb141:
  %t1608 = load i32, ptr %t52
  %t1609 = load i32, ptr %t64
  %t1610 = load i32, ptr %t66
  %t1611 = load i32, ptr %t65
  %t1612 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1613 = alloca i32, i32 3
  %t1614 = getelementptr i32, ptr %t1613, i32 0
  store i32 %t1609, ptr %t1614
  %t1615 = getelementptr i32, ptr %t1613, i32 1
  store i32 %t1610, ptr %t1615
  %t1616 = getelementptr i32, ptr %t1613, i32 2
  store i32 %t1611, ptr %t1616
  %t1617 = alloca ptr, i32 3
  %t1618 = getelementptr ptr, ptr %t1617, i32 0
  store ptr %t1614, ptr %t1618
  %t1619 = getelementptr ptr, ptr %t1617, i32 1
  store ptr %t1615, ptr %t1619
  %t1620 = getelementptr ptr, ptr %t1617, i32 2
  store ptr %t1616, ptr %t1620
  %t1621 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1608, ptr %t1612, ptr %t1617, ptr %t1621, i32 3, i32 0)
  br label %L61
L61:
  br label %bb143
bb143:
  store i32 6, ptr %t64
  %t1622 = load i32, ptr %t56
  %t1623 = icmp slt i32 %t1622, 0
  br i1 %t1623, label %L30060, label %arith_if_zero15
arith_if_zero15:
  %t1624 = icmp eq i32 %t1622, 0
  br i1 %t1624, label %L60, label %L30060
L60:
  br label %bb146
bb146:
  store i32 05, ptr %t62
  store i32 05, ptr %t65
  %t1625 = load i32, ptr %t57
  %t1626 = call i32 @col6forge_stream_rec_guard(i32 %t1625)
  %t1627 = load i32, ptr %t57
  %t1628 = load i32, ptr %t58
  %t1629 = load i32, ptr %t59
  %t1630 = load i32, ptr %t60
  %t1631 = load i32, ptr %t61
  %t1632 = load i32, ptr %t62
  %t1633 = load i32, ptr %t63
  %t1634 = sext i32 1 to i64
  %t1635 = sub i64 %t1634, 1
  %t1636 = mul i64 %t1635, 1
  %t1637 = add i64 0, %t1636
  %t1638 = getelementptr float, ptr %t29, i64 %t1637
  %t1639 = sext i32 1 to i64
  %t1640 = sub i64 %t1639, 1
  %t1641 = mul i64 %t1640, 1
  %t1642 = add i64 0, %t1641
  %t1643 = getelementptr float, ptr %t29, i64 %t1642
  %t1644 = load float, ptr %t1643
  %t1645 = sext i32 2 to i64
  %t1646 = sub i64 %t1645, 1
  %t1647 = mul i64 %t1646, 1
  %t1648 = add i64 0, %t1647
  %t1649 = getelementptr float, ptr %t29, i64 %t1648
  %t1650 = sext i32 2 to i64
  %t1651 = sub i64 %t1650, 1
  %t1652 = mul i64 %t1651, 1
  %t1653 = add i64 0, %t1652
  %t1654 = getelementptr float, ptr %t29, i64 %t1653
  %t1655 = load float, ptr %t1654
  %t1656 = sext i32 1 to i64
  %t1657 = sub i64 %t1656, 1
  %t1658 = mul i64 %t1657, 1
  %t1659 = add i64 0, %t1658
  %t1660 = sext i32 2 to i64
  %t1661 = sub i64 %t1660, 1
  %t1662 = sext i32 2 to i64
  %t1663 = mul i64 1, %t1662
  %t1664 = mul i64 %t1661, %t1663
  %t1665 = add i64 %t1659, %t1664
  %t1666 = getelementptr float, ptr %t30, i64 %t1665
  %t1667 = sext i32 1 to i64
  %t1668 = sub i64 %t1667, 1
  %t1669 = mul i64 %t1668, 1
  %t1670 = add i64 0, %t1669
  %t1671 = sext i32 2 to i64
  %t1672 = sub i64 %t1671, 1
  %t1673 = sext i32 2 to i64
  %t1674 = mul i64 1, %t1673
  %t1675 = mul i64 %t1672, %t1674
  %t1676 = add i64 %t1670, %t1675
  %t1677 = getelementptr float, ptr %t30, i64 %t1676
  %t1678 = load float, ptr %t1677
  %t1679 = sext i32 2 to i64
  %t1680 = sub i64 %t1679, 1
  %t1681 = mul i64 %t1680, 1
  %t1682 = add i64 0, %t1681
  %t1683 = sext i32 2 to i64
  %t1684 = sub i64 %t1683, 1
  %t1685 = sext i32 2 to i64
  %t1686 = mul i64 1, %t1685
  %t1687 = mul i64 %t1684, %t1686
  %t1688 = add i64 %t1682, %t1687
  %t1689 = getelementptr float, ptr %t30, i64 %t1688
  %t1690 = sext i32 2 to i64
  %t1691 = sub i64 %t1690, 1
  %t1692 = mul i64 %t1691, 1
  %t1693 = add i64 0, %t1692
  %t1694 = sext i32 2 to i64
  %t1695 = sub i64 %t1694, 1
  %t1696 = sext i32 2 to i64
  %t1697 = mul i64 1, %t1696
  %t1698 = mul i64 %t1695, %t1697
  %t1699 = add i64 %t1693, %t1698
  %t1700 = getelementptr float, ptr %t30, i64 %t1699
  %t1701 = load float, ptr %t1700
  %t1702 = sext i32 1 to i64
  %t1703 = sub i64 %t1702, 1
  %t1704 = mul i64 %t1703, 1
  %t1705 = add i64 0, %t1704
  %t1706 = sext i32 1 to i64
  %t1707 = sub i64 %t1706, 1
  %t1708 = sext i32 2 to i64
  %t1709 = mul i64 1, %t1708
  %t1710 = mul i64 %t1707, %t1709
  %t1711 = add i64 %t1705, %t1710
  %t1712 = sext i32 2 to i64
  %t1713 = sub i64 %t1712, 1
  %t1714 = sext i32 2 to i64
  %t1715 = mul i64 1, %t1714
  %t1716 = sext i32 2 to i64
  %t1717 = mul i64 %t1715, %t1716
  %t1718 = mul i64 %t1713, %t1717
  %t1719 = add i64 %t1711, %t1718
  %t1720 = getelementptr float, ptr %t31, i64 %t1719
  %t1721 = sext i32 1 to i64
  %t1722 = sub i64 %t1721, 1
  %t1723 = mul i64 %t1722, 1
  %t1724 = add i64 0, %t1723
  %t1725 = sext i32 1 to i64
  %t1726 = sub i64 %t1725, 1
  %t1727 = sext i32 2 to i64
  %t1728 = mul i64 1, %t1727
  %t1729 = mul i64 %t1726, %t1728
  %t1730 = add i64 %t1724, %t1729
  %t1731 = sext i32 2 to i64
  %t1732 = sub i64 %t1731, 1
  %t1733 = sext i32 2 to i64
  %t1734 = mul i64 1, %t1733
  %t1735 = sext i32 2 to i64
  %t1736 = mul i64 %t1734, %t1735
  %t1737 = mul i64 %t1732, %t1736
  %t1738 = add i64 %t1730, %t1737
  %t1739 = getelementptr float, ptr %t31, i64 %t1738
  %t1740 = load float, ptr %t1739
  %t1741 = sext i32 2 to i64
  %t1742 = sub i64 %t1741, 1
  %t1743 = mul i64 %t1742, 1
  %t1744 = add i64 0, %t1743
  %t1745 = sext i32 1 to i64
  %t1746 = sub i64 %t1745, 1
  %t1747 = sext i32 2 to i64
  %t1748 = mul i64 1, %t1747
  %t1749 = mul i64 %t1746, %t1748
  %t1750 = add i64 %t1744, %t1749
  %t1751 = sext i32 2 to i64
  %t1752 = sub i64 %t1751, 1
  %t1753 = sext i32 2 to i64
  %t1754 = mul i64 1, %t1753
  %t1755 = sext i32 2 to i64
  %t1756 = mul i64 %t1754, %t1755
  %t1757 = mul i64 %t1752, %t1756
  %t1758 = add i64 %t1750, %t1757
  %t1759 = getelementptr float, ptr %t31, i64 %t1758
  %t1760 = sext i32 2 to i64
  %t1761 = sub i64 %t1760, 1
  %t1762 = mul i64 %t1761, 1
  %t1763 = add i64 0, %t1762
  %t1764 = sext i32 1 to i64
  %t1765 = sub i64 %t1764, 1
  %t1766 = sext i32 2 to i64
  %t1767 = mul i64 1, %t1766
  %t1768 = mul i64 %t1765, %t1767
  %t1769 = add i64 %t1763, %t1768
  %t1770 = sext i32 2 to i64
  %t1771 = sub i64 %t1770, 1
  %t1772 = sext i32 2 to i64
  %t1773 = mul i64 1, %t1772
  %t1774 = sext i32 2 to i64
  %t1775 = mul i64 %t1773, %t1774
  %t1776 = mul i64 %t1771, %t1775
  %t1777 = add i64 %t1769, %t1776
  %t1778 = getelementptr float, ptr %t31, i64 %t1777
  %t1779 = load float, ptr %t1778
  %t1780 = sext i32 7 to i64
  %t1781 = sub i64 %t1780, 1
  %t1782 = mul i64 %t1781, 1
  %t1783 = add i64 0, %t1782
  %t1784 = getelementptr float, ptr %t29, i64 %t1783
  %t1785 = sext i32 7 to i64
  %t1786 = sub i64 %t1785, 1
  %t1787 = mul i64 %t1786, 1
  %t1788 = add i64 0, %t1787
  %t1789 = getelementptr float, ptr %t29, i64 %t1788
  %t1790 = load float, ptr %t1789
  %t1791 = sext i32 8 to i64
  %t1792 = sub i64 %t1791, 1
  %t1793 = mul i64 %t1792, 1
  %t1794 = add i64 0, %t1793
  %t1795 = getelementptr float, ptr %t29, i64 %t1794
  %t1796 = sext i32 8 to i64
  %t1797 = sub i64 %t1796, 1
  %t1798 = mul i64 %t1797, 1
  %t1799 = add i64 0, %t1798
  %t1800 = getelementptr float, ptr %t29, i64 %t1799
  %t1801 = load float, ptr %t1800
  %t1802 = alloca ptr, i32 14
  %t1803 = getelementptr ptr, ptr %t1802, i32 0
  store ptr %t58, ptr %t1803
  %t1804 = getelementptr ptr, ptr %t1802, i32 1
  store ptr %t59, ptr %t1804
  %t1805 = getelementptr ptr, ptr %t1802, i32 2
  store ptr %t60, ptr %t1805
  %t1806 = getelementptr ptr, ptr %t1802, i32 3
  store ptr %t61, ptr %t1806
  %t1807 = getelementptr ptr, ptr %t1802, i32 4
  store ptr %t62, ptr %t1807
  %t1808 = getelementptr ptr, ptr %t1802, i32 5
  store ptr %t63, ptr %t1808
  %t1809 = getelementptr ptr, ptr %t1802, i32 6
  store ptr %t1638, ptr %t1809
  %t1810 = getelementptr ptr, ptr %t1802, i32 7
  store ptr %t1649, ptr %t1810
  %t1811 = getelementptr ptr, ptr %t1802, i32 8
  store ptr %t1666, ptr %t1811
  %t1812 = getelementptr ptr, ptr %t1802, i32 9
  store ptr %t1689, ptr %t1812
  %t1813 = getelementptr ptr, ptr %t1802, i32 10
  store ptr %t1720, ptr %t1813
  %t1814 = getelementptr ptr, ptr %t1802, i32 11
  store ptr %t1759, ptr %t1814
  %t1815 = getelementptr ptr, ptr %t1802, i32 12
  store ptr %t1784, ptr %t1815
  %t1816 = getelementptr ptr, ptr %t1802, i32 13
  store ptr %t1795, ptr %t1816
  %t1817 = getelementptr [15 x i8], ptr @str16, i32 0, i32 0
  %t1818 = alloca i32, i32 14
  %t1819 = getelementptr i32, ptr %t1818, i32 0
  store i32 0, ptr %t1819
  %t1820 = getelementptr i32, ptr %t1818, i32 1
  store i32 0, ptr %t1820
  %t1821 = getelementptr i32, ptr %t1818, i32 2
  store i32 0, ptr %t1821
  %t1822 = getelementptr i32, ptr %t1818, i32 3
  store i32 0, ptr %t1822
  %t1823 = getelementptr i32, ptr %t1818, i32 4
  store i32 0, ptr %t1823
  %t1824 = getelementptr i32, ptr %t1818, i32 5
  store i32 0, ptr %t1824
  %t1825 = getelementptr i32, ptr %t1818, i32 6
  store i32 0, ptr %t1825
  %t1826 = getelementptr i32, ptr %t1818, i32 7
  store i32 0, ptr %t1826
  %t1827 = getelementptr i32, ptr %t1818, i32 8
  store i32 0, ptr %t1827
  %t1828 = getelementptr i32, ptr %t1818, i32 9
  store i32 0, ptr %t1828
  %t1829 = getelementptr i32, ptr %t1818, i32 10
  store i32 0, ptr %t1829
  %t1830 = getelementptr i32, ptr %t1818, i32 11
  store i32 0, ptr %t1830
  %t1831 = getelementptr i32, ptr %t1818, i32 12
  store i32 0, ptr %t1831
  %t1832 = getelementptr i32, ptr %t1818, i32 13
  store i32 0, ptr %t1832
  call void @col6forge_write_direct_typed(i32 %t1627, i32 05, ptr %t1802, ptr %t1817, ptr %t1818, i32 14)
  br label %bb149
bb149:
  %t1833 = load i32, ptr %t62
  store i32 %t1833, ptr %t66
  br label %L40060
L40060:
  %t1834 = load i32, ptr %t66
  %t1835 = sub i32 %t1834, 05
  %t1836 = icmp slt i32 %t1835, 0
  br i1 %t1836, label %L20060, label %arith_if_zero16
arith_if_zero16:
  %t1837 = icmp eq i32 %t1835, 0
  br i1 %t1837, label %L10060, label %L20060
L30060:
  %t1838 = load i32, ptr %t55
  %t1839 = add i32 %t1838, 1
  store i32 %t1839, ptr %t55
  br label %bb152
bb152:
  %t1840 = load i32, ptr %t52
  %t1841 = load i32, ptr %t64
  %t1842 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t1843 = alloca i32, i32 1
  %t1844 = getelementptr i32, ptr %t1843, i32 0
  store i32 %t1841, ptr %t1844
  %t1845 = alloca ptr, i32 1
  %t1846 = getelementptr ptr, ptr %t1845, i32 0
  store ptr %t1844, ptr %t1846
  %t1847 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1840, ptr %t1842, ptr %t1845, ptr %t1847, i32 1, i32 0)
  br label %bb153
bb153:
  %t1848 = load i32, ptr %t56
  %t1849 = icmp slt i32 %t1848, 0
  br i1 %t1849, label %L10060, label %arith_if_zero17
arith_if_zero17:
  %t1850 = icmp eq i32 %t1848, 0
  br i1 %t1850, label %L71, label %L20060
L10060:
  %t1851 = load i32, ptr %t53
  %t1852 = add i32 %t1851, 1
  store i32 %t1852, ptr %t53
  br label %bb155
bb155:
  %t1853 = load i32, ptr %t52
  %t1854 = load i32, ptr %t64
  %t1855 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t1856 = alloca i32, i32 1
  %t1857 = getelementptr i32, ptr %t1856, i32 0
  store i32 %t1854, ptr %t1857
  %t1858 = alloca ptr, i32 1
  %t1859 = getelementptr ptr, ptr %t1858, i32 0
  store ptr %t1857, ptr %t1859
  %t1860 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1853, ptr %t1855, ptr %t1858, ptr %t1860, i32 1, i32 0)
  br label %bb156
bb156:
  br label %L71
L20060:
  %t1861 = load i32, ptr %t54
  %t1862 = add i32 %t1861, 1
  store i32 %t1862, ptr %t54
  br label %bb158
bb158:
  %t1863 = load i32, ptr %t52
  %t1864 = load i32, ptr %t64
  %t1865 = load i32, ptr %t66
  %t1866 = load i32, ptr %t65
  %t1867 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t1868 = alloca i32, i32 3
  %t1869 = getelementptr i32, ptr %t1868, i32 0
  store i32 %t1864, ptr %t1869
  %t1870 = getelementptr i32, ptr %t1868, i32 1
  store i32 %t1865, ptr %t1870
  %t1871 = getelementptr i32, ptr %t1868, i32 2
  store i32 %t1866, ptr %t1871
  %t1872 = alloca ptr, i32 3
  %t1873 = getelementptr ptr, ptr %t1872, i32 0
  store ptr %t1869, ptr %t1873
  %t1874 = getelementptr ptr, ptr %t1872, i32 1
  store ptr %t1870, ptr %t1874
  %t1875 = getelementptr ptr, ptr %t1872, i32 2
  store ptr %t1871, ptr %t1875
  %t1876 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1863, ptr %t1867, ptr %t1872, ptr %t1876, i32 3, i32 0)
  br label %L71
L71:
  br label %bb160
bb160:
  store i32 7, ptr %t64
  %t1877 = load i32, ptr %t56
  %t1878 = icmp slt i32 %t1877, 0
  br i1 %t1878, label %L30070, label %arith_if_zero18
arith_if_zero18:
  %t1879 = icmp eq i32 %t1877, 0
  br i1 %t1879, label %L70, label %L30070
L70:
  br label %bb163
bb163:
  store i32 06, ptr %t62
  store i32 06, ptr %t65
  %t1880 = load i32, ptr %t57
  %t1881 = call i32 @col6forge_stream_rec_guard(i32 %t1880)
  %t1882 = load i32, ptr %t57
  %t1883 = load i32, ptr %t58
  %t1884 = load i32, ptr %t59
  %t1885 = load i32, ptr %t60
  %t1886 = load i32, ptr %t61
  %t1887 = load i32, ptr %t62
  %t1888 = load i32, ptr %t63
  %t1889 = sext i32 1 to i64
  %t1890 = sub i64 %t1889, 1
  %t1891 = mul i64 %t1890, 1
  %t1892 = add i64 0, %t1891
  %t1893 = getelementptr i32, ptr %t0, i64 %t1892
  %t1894 = sext i32 1 to i64
  %t1895 = sub i64 %t1894, 1
  %t1896 = mul i64 %t1895, 1
  %t1897 = add i64 0, %t1896
  %t1898 = getelementptr i32, ptr %t0, i64 %t1897
  %t1899 = load i32, ptr %t1898
  %t1900 = trunc i32 %t1899 to i1
  %t1901 = sext i32 2 to i64
  %t1902 = sub i64 %t1901, 1
  %t1903 = mul i64 %t1902, 1
  %t1904 = add i64 0, %t1903
  %t1905 = getelementptr i32, ptr %t0, i64 %t1904
  %t1906 = sext i32 2 to i64
  %t1907 = sub i64 %t1906, 1
  %t1908 = mul i64 %t1907, 1
  %t1909 = add i64 0, %t1908
  %t1910 = getelementptr i32, ptr %t0, i64 %t1909
  %t1911 = load i32, ptr %t1910
  %t1912 = trunc i32 %t1911 to i1
  %t1913 = sext i32 1 to i64
  %t1914 = sub i64 %t1913, 1
  %t1915 = mul i64 %t1914, 1
  %t1916 = add i64 0, %t1915
  %t1917 = sext i32 2 to i64
  %t1918 = sub i64 %t1917, 1
  %t1919 = sext i32 2 to i64
  %t1920 = mul i64 1, %t1919
  %t1921 = mul i64 %t1918, %t1920
  %t1922 = add i64 %t1916, %t1921
  %t1923 = getelementptr i32, ptr %t1, i64 %t1922
  %t1924 = sext i32 1 to i64
  %t1925 = sub i64 %t1924, 1
  %t1926 = mul i64 %t1925, 1
  %t1927 = add i64 0, %t1926
  %t1928 = sext i32 2 to i64
  %t1929 = sub i64 %t1928, 1
  %t1930 = sext i32 2 to i64
  %t1931 = mul i64 1, %t1930
  %t1932 = mul i64 %t1929, %t1931
  %t1933 = add i64 %t1927, %t1932
  %t1934 = getelementptr i32, ptr %t1, i64 %t1933
  %t1935 = load i32, ptr %t1934
  %t1936 = trunc i32 %t1935 to i1
  %t1937 = sext i32 2 to i64
  %t1938 = sub i64 %t1937, 1
  %t1939 = mul i64 %t1938, 1
  %t1940 = add i64 0, %t1939
  %t1941 = sext i32 2 to i64
  %t1942 = sub i64 %t1941, 1
  %t1943 = sext i32 2 to i64
  %t1944 = mul i64 1, %t1943
  %t1945 = mul i64 %t1942, %t1944
  %t1946 = add i64 %t1940, %t1945
  %t1947 = getelementptr i32, ptr %t1, i64 %t1946
  %t1948 = sext i32 2 to i64
  %t1949 = sub i64 %t1948, 1
  %t1950 = mul i64 %t1949, 1
  %t1951 = add i64 0, %t1950
  %t1952 = sext i32 2 to i64
  %t1953 = sub i64 %t1952, 1
  %t1954 = sext i32 2 to i64
  %t1955 = mul i64 1, %t1954
  %t1956 = mul i64 %t1953, %t1955
  %t1957 = add i64 %t1951, %t1956
  %t1958 = getelementptr i32, ptr %t1, i64 %t1957
  %t1959 = load i32, ptr %t1958
  %t1960 = trunc i32 %t1959 to i1
  %t1961 = sext i32 1 to i64
  %t1962 = sub i64 %t1961, 1
  %t1963 = mul i64 %t1962, 1
  %t1964 = add i64 0, %t1963
  %t1965 = sext i32 1 to i64
  %t1966 = sub i64 %t1965, 1
  %t1967 = sext i32 2 to i64
  %t1968 = mul i64 1, %t1967
  %t1969 = mul i64 %t1966, %t1968
  %t1970 = add i64 %t1964, %t1969
  %t1971 = sext i32 2 to i64
  %t1972 = sub i64 %t1971, 1
  %t1973 = sext i32 2 to i64
  %t1974 = mul i64 1, %t1973
  %t1975 = sext i32 2 to i64
  %t1976 = mul i64 %t1974, %t1975
  %t1977 = mul i64 %t1972, %t1976
  %t1978 = add i64 %t1970, %t1977
  %t1979 = getelementptr i32, ptr %t2, i64 %t1978
  %t1980 = sext i32 1 to i64
  %t1981 = sub i64 %t1980, 1
  %t1982 = mul i64 %t1981, 1
  %t1983 = add i64 0, %t1982
  %t1984 = sext i32 1 to i64
  %t1985 = sub i64 %t1984, 1
  %t1986 = sext i32 2 to i64
  %t1987 = mul i64 1, %t1986
  %t1988 = mul i64 %t1985, %t1987
  %t1989 = add i64 %t1983, %t1988
  %t1990 = sext i32 2 to i64
  %t1991 = sub i64 %t1990, 1
  %t1992 = sext i32 2 to i64
  %t1993 = mul i64 1, %t1992
  %t1994 = sext i32 2 to i64
  %t1995 = mul i64 %t1993, %t1994
  %t1996 = mul i64 %t1991, %t1995
  %t1997 = add i64 %t1989, %t1996
  %t1998 = getelementptr i32, ptr %t2, i64 %t1997
  %t1999 = load i32, ptr %t1998
  %t2000 = trunc i32 %t1999 to i1
  %t2001 = sext i32 2 to i64
  %t2002 = sub i64 %t2001, 1
  %t2003 = mul i64 %t2002, 1
  %t2004 = add i64 0, %t2003
  %t2005 = sext i32 1 to i64
  %t2006 = sub i64 %t2005, 1
  %t2007 = sext i32 2 to i64
  %t2008 = mul i64 1, %t2007
  %t2009 = mul i64 %t2006, %t2008
  %t2010 = add i64 %t2004, %t2009
  %t2011 = sext i32 2 to i64
  %t2012 = sub i64 %t2011, 1
  %t2013 = sext i32 2 to i64
  %t2014 = mul i64 1, %t2013
  %t2015 = sext i32 2 to i64
  %t2016 = mul i64 %t2014, %t2015
  %t2017 = mul i64 %t2012, %t2016
  %t2018 = add i64 %t2010, %t2017
  %t2019 = getelementptr i32, ptr %t2, i64 %t2018
  %t2020 = sext i32 2 to i64
  %t2021 = sub i64 %t2020, 1
  %t2022 = mul i64 %t2021, 1
  %t2023 = add i64 0, %t2022
  %t2024 = sext i32 1 to i64
  %t2025 = sub i64 %t2024, 1
  %t2026 = sext i32 2 to i64
  %t2027 = mul i64 1, %t2026
  %t2028 = mul i64 %t2025, %t2027
  %t2029 = add i64 %t2023, %t2028
  %t2030 = sext i32 2 to i64
  %t2031 = sub i64 %t2030, 1
  %t2032 = sext i32 2 to i64
  %t2033 = mul i64 1, %t2032
  %t2034 = sext i32 2 to i64
  %t2035 = mul i64 %t2033, %t2034
  %t2036 = mul i64 %t2031, %t2035
  %t2037 = add i64 %t2029, %t2036
  %t2038 = getelementptr i32, ptr %t2, i64 %t2037
  %t2039 = load i32, ptr %t2038
  %t2040 = trunc i32 %t2039 to i1
  %t2041 = sext i32 7 to i64
  %t2042 = sub i64 %t2041, 1
  %t2043 = mul i64 %t2042, 1
  %t2044 = add i64 0, %t2043
  %t2045 = getelementptr i32, ptr %t0, i64 %t2044
  %t2046 = sext i32 7 to i64
  %t2047 = sub i64 %t2046, 1
  %t2048 = mul i64 %t2047, 1
  %t2049 = add i64 0, %t2048
  %t2050 = getelementptr i32, ptr %t0, i64 %t2049
  %t2051 = load i32, ptr %t2050
  %t2052 = trunc i32 %t2051 to i1
  %t2053 = sext i32 8 to i64
  %t2054 = sub i64 %t2053, 1
  %t2055 = mul i64 %t2054, 1
  %t2056 = add i64 0, %t2055
  %t2057 = getelementptr i32, ptr %t0, i64 %t2056
  %t2058 = sext i32 8 to i64
  %t2059 = sub i64 %t2058, 1
  %t2060 = mul i64 %t2059, 1
  %t2061 = add i64 0, %t2060
  %t2062 = getelementptr i32, ptr %t0, i64 %t2061
  %t2063 = load i32, ptr %t2062
  %t2064 = trunc i32 %t2063 to i1
  %t2065 = alloca ptr, i32 14
  %t2066 = getelementptr ptr, ptr %t2065, i32 0
  store ptr %t58, ptr %t2066
  %t2067 = getelementptr ptr, ptr %t2065, i32 1
  store ptr %t59, ptr %t2067
  %t2068 = getelementptr ptr, ptr %t2065, i32 2
  store ptr %t60, ptr %t2068
  %t2069 = getelementptr ptr, ptr %t2065, i32 3
  store ptr %t61, ptr %t2069
  %t2070 = getelementptr ptr, ptr %t2065, i32 4
  store ptr %t62, ptr %t2070
  %t2071 = getelementptr ptr, ptr %t2065, i32 5
  store ptr %t63, ptr %t2071
  %t2072 = getelementptr ptr, ptr %t2065, i32 6
  store ptr %t1893, ptr %t2072
  %t2073 = getelementptr ptr, ptr %t2065, i32 7
  store ptr %t1905, ptr %t2073
  %t2074 = getelementptr ptr, ptr %t2065, i32 8
  store ptr %t1923, ptr %t2074
  %t2075 = getelementptr ptr, ptr %t2065, i32 9
  store ptr %t1947, ptr %t2075
  %t2076 = getelementptr ptr, ptr %t2065, i32 10
  store ptr %t1979, ptr %t2076
  %t2077 = getelementptr ptr, ptr %t2065, i32 11
  store ptr %t2019, ptr %t2077
  %t2078 = getelementptr ptr, ptr %t2065, i32 12
  store ptr %t2045, ptr %t2078
  %t2079 = getelementptr ptr, ptr %t2065, i32 13
  store ptr %t2057, ptr %t2079
  %t2080 = getelementptr [15 x i8], ptr @str17, i32 0, i32 0
  %t2081 = alloca i32, i32 14
  %t2082 = getelementptr i32, ptr %t2081, i32 0
  store i32 0, ptr %t2082
  %t2083 = getelementptr i32, ptr %t2081, i32 1
  store i32 0, ptr %t2083
  %t2084 = getelementptr i32, ptr %t2081, i32 2
  store i32 0, ptr %t2084
  %t2085 = getelementptr i32, ptr %t2081, i32 3
  store i32 0, ptr %t2085
  %t2086 = getelementptr i32, ptr %t2081, i32 4
  store i32 0, ptr %t2086
  %t2087 = getelementptr i32, ptr %t2081, i32 5
  store i32 0, ptr %t2087
  %t2088 = getelementptr i32, ptr %t2081, i32 6
  store i32 0, ptr %t2088
  %t2089 = getelementptr i32, ptr %t2081, i32 7
  store i32 0, ptr %t2089
  %t2090 = getelementptr i32, ptr %t2081, i32 8
  store i32 0, ptr %t2090
  %t2091 = getelementptr i32, ptr %t2081, i32 9
  store i32 0, ptr %t2091
  %t2092 = getelementptr i32, ptr %t2081, i32 10
  store i32 0, ptr %t2092
  %t2093 = getelementptr i32, ptr %t2081, i32 11
  store i32 0, ptr %t2093
  %t2094 = getelementptr i32, ptr %t2081, i32 12
  store i32 0, ptr %t2094
  %t2095 = getelementptr i32, ptr %t2081, i32 13
  store i32 0, ptr %t2095
  call void @col6forge_write_direct_typed(i32 %t1882, i32 06, ptr %t2065, ptr %t2080, ptr %t2081, i32 14)
  br label %bb166
bb166:
  %t2096 = load i32, ptr %t62
  store i32 %t2096, ptr %t66
  br label %L40070
L40070:
  %t2097 = load i32, ptr %t66
  %t2098 = sub i32 %t2097, 06
  %t2099 = icmp slt i32 %t2098, 0
  br i1 %t2099, label %L20070, label %arith_if_zero19
arith_if_zero19:
  %t2100 = icmp eq i32 %t2098, 0
  br i1 %t2100, label %L10070, label %L20070
L30070:
  %t2101 = load i32, ptr %t55
  %t2102 = add i32 %t2101, 1
  store i32 %t2102, ptr %t55
  br label %bb169
bb169:
  %t2103 = load i32, ptr %t52
  %t2104 = load i32, ptr %t64
  %t2105 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t2106 = alloca i32, i32 1
  %t2107 = getelementptr i32, ptr %t2106, i32 0
  store i32 %t2104, ptr %t2107
  %t2108 = alloca ptr, i32 1
  %t2109 = getelementptr ptr, ptr %t2108, i32 0
  store ptr %t2107, ptr %t2109
  %t2110 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2103, ptr %t2105, ptr %t2108, ptr %t2110, i32 1, i32 0)
  br label %bb170
bb170:
  %t2111 = load i32, ptr %t56
  %t2112 = icmp slt i32 %t2111, 0
  br i1 %t2112, label %L10070, label %arith_if_zero20
arith_if_zero20:
  %t2113 = icmp eq i32 %t2111, 0
  br i1 %t2113, label %L81, label %L20070
L10070:
  %t2114 = load i32, ptr %t53
  %t2115 = add i32 %t2114, 1
  store i32 %t2115, ptr %t53
  br label %bb172
bb172:
  %t2116 = load i32, ptr %t52
  %t2117 = load i32, ptr %t64
  %t2118 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t2119 = alloca i32, i32 1
  %t2120 = getelementptr i32, ptr %t2119, i32 0
  store i32 %t2117, ptr %t2120
  %t2121 = alloca ptr, i32 1
  %t2122 = getelementptr ptr, ptr %t2121, i32 0
  store ptr %t2120, ptr %t2122
  %t2123 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2116, ptr %t2118, ptr %t2121, ptr %t2123, i32 1, i32 0)
  br label %bb173
bb173:
  br label %L81
L20070:
  %t2124 = load i32, ptr %t54
  %t2125 = add i32 %t2124, 1
  store i32 %t2125, ptr %t54
  br label %bb175
bb175:
  %t2126 = load i32, ptr %t52
  %t2127 = load i32, ptr %t64
  %t2128 = load i32, ptr %t66
  %t2129 = load i32, ptr %t65
  %t2130 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t2131 = alloca i32, i32 3
  %t2132 = getelementptr i32, ptr %t2131, i32 0
  store i32 %t2127, ptr %t2132
  %t2133 = getelementptr i32, ptr %t2131, i32 1
  store i32 %t2128, ptr %t2133
  %t2134 = getelementptr i32, ptr %t2131, i32 2
  store i32 %t2129, ptr %t2134
  %t2135 = alloca ptr, i32 3
  %t2136 = getelementptr ptr, ptr %t2135, i32 0
  store ptr %t2132, ptr %t2136
  %t2137 = getelementptr ptr, ptr %t2135, i32 1
  store ptr %t2133, ptr %t2137
  %t2138 = getelementptr ptr, ptr %t2135, i32 2
  store ptr %t2134, ptr %t2138
  %t2139 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2126, ptr %t2130, ptr %t2135, ptr %t2139, i32 3, i32 0)
  br label %L81
L81:
  br label %bb177
bb177:
  store i32 8, ptr %t64
  %t2140 = load i32, ptr %t56
  %t2141 = icmp slt i32 %t2140, 0
  br i1 %t2141, label %L30080, label %arith_if_zero21
arith_if_zero21:
  %t2142 = icmp eq i32 %t2140, 0
  br i1 %t2142, label %L80, label %L30080
L80:
  br label %bb180
bb180:
  store i32 07, ptr %t62
  store i32 07, ptr %t65
  %t2143 = load i32, ptr %t57
  %t2144 = call i32 @col6forge_stream_rec_guard(i32 %t2143)
  %t2145 = load i32, ptr %t57
  %t2146 = add i32 4, 4
  %t2147 = add i32 %t2146, 4
  %t2148 = add i32 %t2147, 4
  %t2149 = add i32 %t2148, 4
  %t2150 = add i32 %t2149, 4
  %t2151 = mul i32 8, 4
  %t2152 = add i32 %t2150, %t2151
  %t2153 = call ptr @col6forge_direct_write_stream_begin(i32 %t2145, i32 07, i32 %t2152)
  %t2154 = load i32, ptr %t58
  %t2155 = load i32, ptr %t59
  %t2156 = load i32, ptr %t60
  %t2157 = load i32, ptr %t61
  %t2158 = load i32, ptr %t62
  %t2159 = load i32, ptr %t63
  %t2160 = alloca ptr, i32 6
  %t2161 = getelementptr ptr, ptr %t2160, i32 0
  store ptr %t58, ptr %t2161
  %t2162 = getelementptr ptr, ptr %t2160, i32 1
  store ptr %t59, ptr %t2162
  %t2163 = getelementptr ptr, ptr %t2160, i32 2
  store ptr %t60, ptr %t2163
  %t2164 = getelementptr ptr, ptr %t2160, i32 3
  store ptr %t61, ptr %t2164
  %t2165 = getelementptr ptr, ptr %t2160, i32 4
  store ptr %t62, ptr %t2165
  %t2166 = getelementptr ptr, ptr %t2160, i32 5
  store ptr %t63, ptr %t2166
  %t2167 = getelementptr [7 x i8], ptr @str18, i32 0, i32 0
  %t2168 = alloca i32, i32 6
  %t2169 = getelementptr i32, ptr %t2168, i32 0
  store i32 0, ptr %t2169
  %t2170 = getelementptr i32, ptr %t2168, i32 1
  store i32 0, ptr %t2170
  %t2171 = getelementptr i32, ptr %t2168, i32 2
  store i32 0, ptr %t2171
  %t2172 = getelementptr i32, ptr %t2168, i32 3
  store i32 0, ptr %t2172
  %t2173 = getelementptr i32, ptr %t2168, i32 4
  store i32 0, ptr %t2173
  %t2174 = getelementptr i32, ptr %t2168, i32 5
  store i32 0, ptr %t2174
  call i32 @col6forge_write_direct_stream_typed(ptr %t2153, ptr %t2160, ptr %t2167, ptr %t2168, i32 6)
  call i32 @col6forge_write_direct_stream_n(ptr %t2153, i32 105, i32 0, i32 8, i32 1, ptr %t25)
  call i32 @col6forge_direct_write_stream_finish(ptr %t2153)
  br label %bb183
bb183:
  %t2175 = load i32, ptr %t62
  store i32 %t2175, ptr %t66
  br label %L40080
L40080:
  %t2176 = load i32, ptr %t66
  %t2177 = sub i32 %t2176, 07
  %t2178 = icmp slt i32 %t2177, 0
  br i1 %t2178, label %L20080, label %arith_if_zero22
arith_if_zero22:
  %t2179 = icmp eq i32 %t2177, 0
  br i1 %t2179, label %L10080, label %L20080
L30080:
  %t2180 = load i32, ptr %t55
  %t2181 = add i32 %t2180, 1
  store i32 %t2181, ptr %t55
  br label %bb186
bb186:
  %t2182 = load i32, ptr %t52
  %t2183 = load i32, ptr %t64
  %t2184 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t2185 = alloca i32, i32 1
  %t2186 = getelementptr i32, ptr %t2185, i32 0
  store i32 %t2183, ptr %t2186
  %t2187 = alloca ptr, i32 1
  %t2188 = getelementptr ptr, ptr %t2187, i32 0
  store ptr %t2186, ptr %t2188
  %t2189 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2182, ptr %t2184, ptr %t2187, ptr %t2189, i32 1, i32 0)
  br label %bb187
bb187:
  %t2190 = load i32, ptr %t56
  %t2191 = icmp slt i32 %t2190, 0
  br i1 %t2191, label %L10080, label %arith_if_zero23
arith_if_zero23:
  %t2192 = icmp eq i32 %t2190, 0
  br i1 %t2192, label %L91, label %L20080
L10080:
  %t2193 = load i32, ptr %t53
  %t2194 = add i32 %t2193, 1
  store i32 %t2194, ptr %t53
  br label %bb189
bb189:
  %t2195 = load i32, ptr %t52
  %t2196 = load i32, ptr %t64
  %t2197 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t2198 = alloca i32, i32 1
  %t2199 = getelementptr i32, ptr %t2198, i32 0
  store i32 %t2196, ptr %t2199
  %t2200 = alloca ptr, i32 1
  %t2201 = getelementptr ptr, ptr %t2200, i32 0
  store ptr %t2199, ptr %t2201
  %t2202 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2195, ptr %t2197, ptr %t2200, ptr %t2202, i32 1, i32 0)
  br label %bb190
bb190:
  br label %L91
L20080:
  %t2203 = load i32, ptr %t54
  %t2204 = add i32 %t2203, 1
  store i32 %t2204, ptr %t54
  br label %bb192
bb192:
  %t2205 = load i32, ptr %t52
  %t2206 = load i32, ptr %t64
  %t2207 = load i32, ptr %t66
  %t2208 = load i32, ptr %t65
  %t2209 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t2210 = alloca i32, i32 3
  %t2211 = getelementptr i32, ptr %t2210, i32 0
  store i32 %t2206, ptr %t2211
  %t2212 = getelementptr i32, ptr %t2210, i32 1
  store i32 %t2207, ptr %t2212
  %t2213 = getelementptr i32, ptr %t2210, i32 2
  store i32 %t2208, ptr %t2213
  %t2214 = alloca ptr, i32 3
  %t2215 = getelementptr ptr, ptr %t2214, i32 0
  store ptr %t2211, ptr %t2215
  %t2216 = getelementptr ptr, ptr %t2214, i32 1
  store ptr %t2212, ptr %t2216
  %t2217 = getelementptr ptr, ptr %t2214, i32 2
  store ptr %t2213, ptr %t2217
  %t2218 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2205, ptr %t2209, ptr %t2214, ptr %t2218, i32 3, i32 0)
  br label %L91
L91:
  br label %bb194
bb194:
  store i32 9, ptr %t64
  %t2219 = load i32, ptr %t56
  %t2220 = icmp slt i32 %t2219, 0
  br i1 %t2220, label %L30090, label %arith_if_zero24
arith_if_zero24:
  %t2221 = icmp eq i32 %t2219, 0
  br i1 %t2221, label %L90, label %L30090
L90:
  br label %bb197
bb197:
  store i32 08, ptr %t62
  store i32 08, ptr %t65
  %t2222 = load i32, ptr %t57
  %t2223 = call i32 @col6forge_stream_rec_guard(i32 %t2222)
  %t2224 = load i32, ptr %t57
  %t2225 = add i32 4, 4
  %t2226 = add i32 %t2225, 4
  %t2227 = add i32 %t2226, 4
  %t2228 = add i32 %t2227, 4
  %t2229 = add i32 %t2228, 4
  %t2230 = mul i32 8, 4
  %t2231 = add i32 %t2229, %t2230
  %t2232 = call ptr @col6forge_direct_write_stream_begin(i32 %t2224, i32 08, i32 %t2231)
  %t2233 = load i32, ptr %t58
  %t2234 = load i32, ptr %t59
  %t2235 = load i32, ptr %t60
  %t2236 = load i32, ptr %t61
  %t2237 = load i32, ptr %t62
  %t2238 = load i32, ptr %t63
  %t2239 = alloca ptr, i32 6
  %t2240 = getelementptr ptr, ptr %t2239, i32 0
  store ptr %t58, ptr %t2240
  %t2241 = getelementptr ptr, ptr %t2239, i32 1
  store ptr %t59, ptr %t2241
  %t2242 = getelementptr ptr, ptr %t2239, i32 2
  store ptr %t60, ptr %t2242
  %t2243 = getelementptr ptr, ptr %t2239, i32 3
  store ptr %t61, ptr %t2243
  %t2244 = getelementptr ptr, ptr %t2239, i32 4
  store ptr %t62, ptr %t2244
  %t2245 = getelementptr ptr, ptr %t2239, i32 5
  store ptr %t63, ptr %t2245
  %t2246 = getelementptr [7 x i8], ptr @str18, i32 0, i32 0
  %t2247 = alloca i32, i32 6
  %t2248 = getelementptr i32, ptr %t2247, i32 0
  store i32 0, ptr %t2248
  %t2249 = getelementptr i32, ptr %t2247, i32 1
  store i32 0, ptr %t2249
  %t2250 = getelementptr i32, ptr %t2247, i32 2
  store i32 0, ptr %t2250
  %t2251 = getelementptr i32, ptr %t2247, i32 3
  store i32 0, ptr %t2251
  %t2252 = getelementptr i32, ptr %t2247, i32 4
  store i32 0, ptr %t2252
  %t2253 = getelementptr i32, ptr %t2247, i32 5
  store i32 0, ptr %t2253
  call i32 @col6forge_write_direct_stream_typed(ptr %t2232, ptr %t2239, ptr %t2246, ptr %t2247, i32 6)
  call i32 @col6forge_write_direct_stream_n(ptr %t2232, i32 102, i32 0, i32 8, i32 1, ptr %t31)
  call i32 @col6forge_direct_write_stream_finish(ptr %t2232)
  br label %bb200
bb200:
  %t2254 = load i32, ptr %t62
  store i32 %t2254, ptr %t66
  br label %L40090
L40090:
  %t2255 = load i32, ptr %t66
  %t2256 = sub i32 %t2255, 08
  %t2257 = icmp slt i32 %t2256, 0
  br i1 %t2257, label %L20090, label %arith_if_zero25
arith_if_zero25:
  %t2258 = icmp eq i32 %t2256, 0
  br i1 %t2258, label %L10090, label %L20090
L30090:
  %t2259 = load i32, ptr %t55
  %t2260 = add i32 %t2259, 1
  store i32 %t2260, ptr %t55
  br label %bb203
bb203:
  %t2261 = load i32, ptr %t52
  %t2262 = load i32, ptr %t64
  %t2263 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t2264 = alloca i32, i32 1
  %t2265 = getelementptr i32, ptr %t2264, i32 0
  store i32 %t2262, ptr %t2265
  %t2266 = alloca ptr, i32 1
  %t2267 = getelementptr ptr, ptr %t2266, i32 0
  store ptr %t2265, ptr %t2267
  %t2268 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2261, ptr %t2263, ptr %t2266, ptr %t2268, i32 1, i32 0)
  br label %bb204
bb204:
  %t2269 = load i32, ptr %t56
  %t2270 = icmp slt i32 %t2269, 0
  br i1 %t2270, label %L10090, label %arith_if_zero26
arith_if_zero26:
  %t2271 = icmp eq i32 %t2269, 0
  br i1 %t2271, label %L101, label %L20090
L10090:
  %t2272 = load i32, ptr %t53
  %t2273 = add i32 %t2272, 1
  store i32 %t2273, ptr %t53
  br label %bb206
bb206:
  %t2274 = load i32, ptr %t52
  %t2275 = load i32, ptr %t64
  %t2276 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t2277 = alloca i32, i32 1
  %t2278 = getelementptr i32, ptr %t2277, i32 0
  store i32 %t2275, ptr %t2278
  %t2279 = alloca ptr, i32 1
  %t2280 = getelementptr ptr, ptr %t2279, i32 0
  store ptr %t2278, ptr %t2280
  %t2281 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2274, ptr %t2276, ptr %t2279, ptr %t2281, i32 1, i32 0)
  br label %bb207
bb207:
  br label %L101
L20090:
  %t2282 = load i32, ptr %t54
  %t2283 = add i32 %t2282, 1
  store i32 %t2283, ptr %t54
  br label %bb209
bb209:
  %t2284 = load i32, ptr %t52
  %t2285 = load i32, ptr %t64
  %t2286 = load i32, ptr %t66
  %t2287 = load i32, ptr %t65
  %t2288 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t2289 = alloca i32, i32 3
  %t2290 = getelementptr i32, ptr %t2289, i32 0
  store i32 %t2285, ptr %t2290
  %t2291 = getelementptr i32, ptr %t2289, i32 1
  store i32 %t2286, ptr %t2291
  %t2292 = getelementptr i32, ptr %t2289, i32 2
  store i32 %t2287, ptr %t2292
  %t2293 = alloca ptr, i32 3
  %t2294 = getelementptr ptr, ptr %t2293, i32 0
  store ptr %t2290, ptr %t2294
  %t2295 = getelementptr ptr, ptr %t2293, i32 1
  store ptr %t2291, ptr %t2295
  %t2296 = getelementptr ptr, ptr %t2293, i32 2
  store ptr %t2292, ptr %t2296
  %t2297 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2284, ptr %t2288, ptr %t2293, ptr %t2297, i32 3, i32 0)
  br label %L101
L101:
  br label %bb211
bb211:
  store i32 10, ptr %t64
  %t2298 = load i32, ptr %t56
  %t2299 = icmp slt i32 %t2298, 0
  br i1 %t2299, label %L30100, label %arith_if_zero27
arith_if_zero27:
  %t2300 = icmp eq i32 %t2298, 0
  br i1 %t2300, label %L100, label %L30100
L100:
  br label %bb214
bb214:
  store i32 09, ptr %t62
  store i32 09, ptr %t65
  %t2301 = load i32, ptr %t57
  %t2302 = call i32 @col6forge_stream_rec_guard(i32 %t2301)
  %t2303 = load i32, ptr %t57
  %t2304 = add i32 4, 4
  %t2305 = add i32 %t2304, 4
  %t2306 = add i32 %t2305, 4
  %t2307 = add i32 %t2306, 4
  %t2308 = add i32 %t2307, 4
  %t2309 = mul i32 8, 4
  %t2310 = add i32 %t2308, %t2309
  %t2311 = call ptr @col6forge_direct_write_stream_begin(i32 %t2303, i32 09, i32 %t2310)
  %t2312 = load i32, ptr %t58
  %t2313 = load i32, ptr %t59
  %t2314 = load i32, ptr %t60
  %t2315 = load i32, ptr %t61
  %t2316 = load i32, ptr %t62
  %t2317 = load i32, ptr %t63
  %t2318 = alloca ptr, i32 6
  %t2319 = getelementptr ptr, ptr %t2318, i32 0
  store ptr %t58, ptr %t2319
  %t2320 = getelementptr ptr, ptr %t2318, i32 1
  store ptr %t59, ptr %t2320
  %t2321 = getelementptr ptr, ptr %t2318, i32 2
  store ptr %t60, ptr %t2321
  %t2322 = getelementptr ptr, ptr %t2318, i32 3
  store ptr %t61, ptr %t2322
  %t2323 = getelementptr ptr, ptr %t2318, i32 4
  store ptr %t62, ptr %t2323
  %t2324 = getelementptr ptr, ptr %t2318, i32 5
  store ptr %t63, ptr %t2324
  %t2325 = getelementptr [7 x i8], ptr @str18, i32 0, i32 0
  %t2326 = alloca i32, i32 6
  %t2327 = getelementptr i32, ptr %t2326, i32 0
  store i32 0, ptr %t2327
  %t2328 = getelementptr i32, ptr %t2326, i32 1
  store i32 0, ptr %t2328
  %t2329 = getelementptr i32, ptr %t2326, i32 2
  store i32 0, ptr %t2329
  %t2330 = getelementptr i32, ptr %t2326, i32 3
  store i32 0, ptr %t2330
  %t2331 = getelementptr i32, ptr %t2326, i32 4
  store i32 0, ptr %t2331
  %t2332 = getelementptr i32, ptr %t2326, i32 5
  store i32 0, ptr %t2332
  call i32 @col6forge_write_direct_stream_typed(ptr %t2311, ptr %t2318, ptr %t2325, ptr %t2326, i32 6)
  call i32 @col6forge_write_direct_stream_n(ptr %t2311, i32 108, i32 0, i32 8, i32 1, ptr %t2)
  call i32 @col6forge_direct_write_stream_finish(ptr %t2311)
  br label %bb217
bb217:
  %t2333 = load i32, ptr %t62
  store i32 %t2333, ptr %t66
  br label %L40100
L40100:
  %t2334 = load i32, ptr %t66
  %t2335 = sub i32 %t2334, 09
  %t2336 = icmp slt i32 %t2335, 0
  br i1 %t2336, label %L20100, label %arith_if_zero28
arith_if_zero28:
  %t2337 = icmp eq i32 %t2335, 0
  br i1 %t2337, label %L10100, label %L20100
L30100:
  %t2338 = load i32, ptr %t55
  %t2339 = add i32 %t2338, 1
  store i32 %t2339, ptr %t55
  br label %bb220
bb220:
  %t2340 = load i32, ptr %t52
  %t2341 = load i32, ptr %t64
  %t2342 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t2343 = alloca i32, i32 1
  %t2344 = getelementptr i32, ptr %t2343, i32 0
  store i32 %t2341, ptr %t2344
  %t2345 = alloca ptr, i32 1
  %t2346 = getelementptr ptr, ptr %t2345, i32 0
  store ptr %t2344, ptr %t2346
  %t2347 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2340, ptr %t2342, ptr %t2345, ptr %t2347, i32 1, i32 0)
  br label %bb221
bb221:
  %t2348 = load i32, ptr %t56
  %t2349 = icmp slt i32 %t2348, 0
  br i1 %t2349, label %L10100, label %arith_if_zero29
arith_if_zero29:
  %t2350 = icmp eq i32 %t2348, 0
  br i1 %t2350, label %L111, label %L20100
L10100:
  %t2351 = load i32, ptr %t53
  %t2352 = add i32 %t2351, 1
  store i32 %t2352, ptr %t53
  br label %bb223
bb223:
  %t2353 = load i32, ptr %t52
  %t2354 = load i32, ptr %t64
  %t2355 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t2356 = alloca i32, i32 1
  %t2357 = getelementptr i32, ptr %t2356, i32 0
  store i32 %t2354, ptr %t2357
  %t2358 = alloca ptr, i32 1
  %t2359 = getelementptr ptr, ptr %t2358, i32 0
  store ptr %t2357, ptr %t2359
  %t2360 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2353, ptr %t2355, ptr %t2358, ptr %t2360, i32 1, i32 0)
  br label %bb224
bb224:
  br label %L111
L20100:
  %t2361 = load i32, ptr %t54
  %t2362 = add i32 %t2361, 1
  store i32 %t2362, ptr %t54
  br label %bb226
bb226:
  %t2363 = load i32, ptr %t52
  %t2364 = load i32, ptr %t64
  %t2365 = load i32, ptr %t66
  %t2366 = load i32, ptr %t65
  %t2367 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t2368 = alloca i32, i32 3
  %t2369 = getelementptr i32, ptr %t2368, i32 0
  store i32 %t2364, ptr %t2369
  %t2370 = getelementptr i32, ptr %t2368, i32 1
  store i32 %t2365, ptr %t2370
  %t2371 = getelementptr i32, ptr %t2368, i32 2
  store i32 %t2366, ptr %t2371
  %t2372 = alloca ptr, i32 3
  %t2373 = getelementptr ptr, ptr %t2372, i32 0
  store ptr %t2369, ptr %t2373
  %t2374 = getelementptr ptr, ptr %t2372, i32 1
  store ptr %t2370, ptr %t2374
  %t2375 = getelementptr ptr, ptr %t2372, i32 2
  store ptr %t2371, ptr %t2375
  %t2376 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2363, ptr %t2367, ptr %t2372, ptr %t2376, i32 3, i32 0)
  br label %L111
L111:
  br label %bb228
bb228:
  store i32 11, ptr %t64
  %t2377 = load i32, ptr %t56
  %t2378 = icmp slt i32 %t2377, 0
  br i1 %t2378, label %L30110, label %arith_if_zero30
arith_if_zero30:
  %t2379 = icmp eq i32 %t2377, 0
  br i1 %t2379, label %L110, label %L30110
L110:
  br label %bb231
bb231:
  store i32 10, ptr %t62
  store i32 10, ptr %t65
  %t2380 = load i32, ptr %t57
  %t2381 = call i32 @col6forge_stream_rec_guard(i32 %t2380)
  %t2382 = load i32, ptr %t57
  %t2383 = add i32 4, 4
  %t2384 = add i32 %t2383, 4
  %t2385 = add i32 %t2384, 4
  %t2386 = add i32 %t2385, 4
  %t2387 = add i32 %t2386, 4
  %t2388 = add i32 4, 4
  %t2389 = add i32 %t2388, 4
  %t2390 = add i32 %t2389, 4
  %t2391 = add i32 %t2390, 4
  %t2392 = add i32 %t2391, 4
  %t2393 = add i32 %t2392, 4
  %t2394 = add i32 %t2393, 4
  %t2395 = add i32 %t2387, %t2394
  %t2396 = call ptr @col6forge_direct_write_stream_begin(i32 %t2382, i32 10, i32 %t2395)
  %t2397 = load i32, ptr %t58
  %t2398 = load i32, ptr %t59
  %t2399 = load i32, ptr %t60
  %t2400 = load i32, ptr %t61
  %t2401 = load i32, ptr %t62
  %t2402 = load i32, ptr %t63
  %t2403 = sext i32 1 to i64
  %t2404 = sub i64 %t2403, 1
  %t2405 = mul i64 %t2404, 1
  %t2406 = add i64 0, %t2405
  %t2407 = sext i32 1 to i64
  %t2408 = sub i64 %t2407, 1
  %t2409 = sext i32 2 to i64
  %t2410 = mul i64 1, %t2409
  %t2411 = mul i64 %t2408, %t2410
  %t2412 = add i64 %t2406, %t2411
  %t2413 = sext i32 1 to i64
  %t2414 = sub i64 %t2413, 1
  %t2415 = sext i32 2 to i64
  %t2416 = mul i64 1, %t2415
  %t2417 = sext i32 2 to i64
  %t2418 = mul i64 %t2416, %t2417
  %t2419 = mul i64 %t2414, %t2418
  %t2420 = add i64 %t2412, %t2419
  %t2421 = getelementptr i32, ptr %t25, i64 %t2420
  %t2422 = sext i32 1 to i64
  %t2423 = sub i64 %t2422, 1
  %t2424 = mul i64 %t2423, 1
  %t2425 = add i64 0, %t2424
  %t2426 = sext i32 1 to i64
  %t2427 = sub i64 %t2426, 1
  %t2428 = sext i32 2 to i64
  %t2429 = mul i64 1, %t2428
  %t2430 = mul i64 %t2427, %t2429
  %t2431 = add i64 %t2425, %t2430
  %t2432 = sext i32 1 to i64
  %t2433 = sub i64 %t2432, 1
  %t2434 = sext i32 2 to i64
  %t2435 = mul i64 1, %t2434
  %t2436 = sext i32 2 to i64
  %t2437 = mul i64 %t2435, %t2436
  %t2438 = mul i64 %t2433, %t2437
  %t2439 = add i64 %t2431, %t2438
  %t2440 = getelementptr i32, ptr %t25, i64 %t2439
  %t2441 = load i32, ptr %t2440
  %t2442 = sext i32 1 to i64
  %t2443 = sub i64 %t2442, 1
  %t2444 = mul i64 %t2443, 1
  %t2445 = add i64 0, %t2444
  %t2446 = sext i32 1 to i64
  %t2447 = sub i64 %t2446, 1
  %t2448 = sext i32 2 to i64
  %t2449 = mul i64 1, %t2448
  %t2450 = mul i64 %t2447, %t2449
  %t2451 = add i64 %t2445, %t2450
  %t2452 = sext i32 2 to i64
  %t2453 = sub i64 %t2452, 1
  %t2454 = sext i32 2 to i64
  %t2455 = mul i64 1, %t2454
  %t2456 = sext i32 2 to i64
  %t2457 = mul i64 %t2455, %t2456
  %t2458 = mul i64 %t2453, %t2457
  %t2459 = add i64 %t2451, %t2458
  %t2460 = getelementptr i32, ptr %t25, i64 %t2459
  %t2461 = sext i32 1 to i64
  %t2462 = sub i64 %t2461, 1
  %t2463 = mul i64 %t2462, 1
  %t2464 = add i64 0, %t2463
  %t2465 = sext i32 1 to i64
  %t2466 = sub i64 %t2465, 1
  %t2467 = sext i32 2 to i64
  %t2468 = mul i64 1, %t2467
  %t2469 = mul i64 %t2466, %t2468
  %t2470 = add i64 %t2464, %t2469
  %t2471 = sext i32 2 to i64
  %t2472 = sub i64 %t2471, 1
  %t2473 = sext i32 2 to i64
  %t2474 = mul i64 1, %t2473
  %t2475 = sext i32 2 to i64
  %t2476 = mul i64 %t2474, %t2475
  %t2477 = mul i64 %t2472, %t2476
  %t2478 = add i64 %t2470, %t2477
  %t2479 = getelementptr i32, ptr %t25, i64 %t2478
  %t2480 = load i32, ptr %t2479
  %t2481 = sext i32 1 to i64
  %t2482 = sub i64 %t2481, 1
  %t2483 = mul i64 %t2482, 1
  %t2484 = add i64 0, %t2483
  %t2485 = sext i32 2 to i64
  %t2486 = sub i64 %t2485, 1
  %t2487 = sext i32 2 to i64
  %t2488 = mul i64 1, %t2487
  %t2489 = mul i64 %t2486, %t2488
  %t2490 = add i64 %t2484, %t2489
  %t2491 = sext i32 1 to i64
  %t2492 = sub i64 %t2491, 1
  %t2493 = sext i32 2 to i64
  %t2494 = mul i64 1, %t2493
  %t2495 = sext i32 2 to i64
  %t2496 = mul i64 %t2494, %t2495
  %t2497 = mul i64 %t2492, %t2496
  %t2498 = add i64 %t2490, %t2497
  %t2499 = getelementptr i32, ptr %t25, i64 %t2498
  %t2500 = sext i32 1 to i64
  %t2501 = sub i64 %t2500, 1
  %t2502 = mul i64 %t2501, 1
  %t2503 = add i64 0, %t2502
  %t2504 = sext i32 2 to i64
  %t2505 = sub i64 %t2504, 1
  %t2506 = sext i32 2 to i64
  %t2507 = mul i64 1, %t2506
  %t2508 = mul i64 %t2505, %t2507
  %t2509 = add i64 %t2503, %t2508
  %t2510 = sext i32 1 to i64
  %t2511 = sub i64 %t2510, 1
  %t2512 = sext i32 2 to i64
  %t2513 = mul i64 1, %t2512
  %t2514 = sext i32 2 to i64
  %t2515 = mul i64 %t2513, %t2514
  %t2516 = mul i64 %t2511, %t2515
  %t2517 = add i64 %t2509, %t2516
  %t2518 = getelementptr i32, ptr %t25, i64 %t2517
  %t2519 = load i32, ptr %t2518
  %t2520 = sext i32 1 to i64
  %t2521 = sub i64 %t2520, 1
  %t2522 = mul i64 %t2521, 1
  %t2523 = add i64 0, %t2522
  %t2524 = sext i32 2 to i64
  %t2525 = sub i64 %t2524, 1
  %t2526 = sext i32 2 to i64
  %t2527 = mul i64 1, %t2526
  %t2528 = mul i64 %t2525, %t2527
  %t2529 = add i64 %t2523, %t2528
  %t2530 = sext i32 2 to i64
  %t2531 = sub i64 %t2530, 1
  %t2532 = sext i32 2 to i64
  %t2533 = mul i64 1, %t2532
  %t2534 = sext i32 2 to i64
  %t2535 = mul i64 %t2533, %t2534
  %t2536 = mul i64 %t2531, %t2535
  %t2537 = add i64 %t2529, %t2536
  %t2538 = getelementptr i32, ptr %t25, i64 %t2537
  %t2539 = sext i32 1 to i64
  %t2540 = sub i64 %t2539, 1
  %t2541 = mul i64 %t2540, 1
  %t2542 = add i64 0, %t2541
  %t2543 = sext i32 2 to i64
  %t2544 = sub i64 %t2543, 1
  %t2545 = sext i32 2 to i64
  %t2546 = mul i64 1, %t2545
  %t2547 = mul i64 %t2544, %t2546
  %t2548 = add i64 %t2542, %t2547
  %t2549 = sext i32 2 to i64
  %t2550 = sub i64 %t2549, 1
  %t2551 = sext i32 2 to i64
  %t2552 = mul i64 1, %t2551
  %t2553 = sext i32 2 to i64
  %t2554 = mul i64 %t2552, %t2553
  %t2555 = mul i64 %t2550, %t2554
  %t2556 = add i64 %t2548, %t2555
  %t2557 = getelementptr i32, ptr %t25, i64 %t2556
  %t2558 = load i32, ptr %t2557
  %t2559 = sext i32 2 to i64
  %t2560 = sub i64 %t2559, 1
  %t2561 = mul i64 %t2560, 1
  %t2562 = add i64 0, %t2561
  %t2563 = sext i32 1 to i64
  %t2564 = sub i64 %t2563, 1
  %t2565 = sext i32 2 to i64
  %t2566 = mul i64 1, %t2565
  %t2567 = mul i64 %t2564, %t2566
  %t2568 = add i64 %t2562, %t2567
  %t2569 = sext i32 1 to i64
  %t2570 = sub i64 %t2569, 1
  %t2571 = sext i32 2 to i64
  %t2572 = mul i64 1, %t2571
  %t2573 = sext i32 2 to i64
  %t2574 = mul i64 %t2572, %t2573
  %t2575 = mul i64 %t2570, %t2574
  %t2576 = add i64 %t2568, %t2575
  %t2577 = getelementptr i32, ptr %t25, i64 %t2576
  %t2578 = sext i32 2 to i64
  %t2579 = sub i64 %t2578, 1
  %t2580 = mul i64 %t2579, 1
  %t2581 = add i64 0, %t2580
  %t2582 = sext i32 1 to i64
  %t2583 = sub i64 %t2582, 1
  %t2584 = sext i32 2 to i64
  %t2585 = mul i64 1, %t2584
  %t2586 = mul i64 %t2583, %t2585
  %t2587 = add i64 %t2581, %t2586
  %t2588 = sext i32 1 to i64
  %t2589 = sub i64 %t2588, 1
  %t2590 = sext i32 2 to i64
  %t2591 = mul i64 1, %t2590
  %t2592 = sext i32 2 to i64
  %t2593 = mul i64 %t2591, %t2592
  %t2594 = mul i64 %t2589, %t2593
  %t2595 = add i64 %t2587, %t2594
  %t2596 = getelementptr i32, ptr %t25, i64 %t2595
  %t2597 = load i32, ptr %t2596
  %t2598 = sext i32 2 to i64
  %t2599 = sub i64 %t2598, 1
  %t2600 = mul i64 %t2599, 1
  %t2601 = add i64 0, %t2600
  %t2602 = sext i32 1 to i64
  %t2603 = sub i64 %t2602, 1
  %t2604 = sext i32 2 to i64
  %t2605 = mul i64 1, %t2604
  %t2606 = mul i64 %t2603, %t2605
  %t2607 = add i64 %t2601, %t2606
  %t2608 = sext i32 2 to i64
  %t2609 = sub i64 %t2608, 1
  %t2610 = sext i32 2 to i64
  %t2611 = mul i64 1, %t2610
  %t2612 = sext i32 2 to i64
  %t2613 = mul i64 %t2611, %t2612
  %t2614 = mul i64 %t2609, %t2613
  %t2615 = add i64 %t2607, %t2614
  %t2616 = getelementptr i32, ptr %t25, i64 %t2615
  %t2617 = sext i32 2 to i64
  %t2618 = sub i64 %t2617, 1
  %t2619 = mul i64 %t2618, 1
  %t2620 = add i64 0, %t2619
  %t2621 = sext i32 1 to i64
  %t2622 = sub i64 %t2621, 1
  %t2623 = sext i32 2 to i64
  %t2624 = mul i64 1, %t2623
  %t2625 = mul i64 %t2622, %t2624
  %t2626 = add i64 %t2620, %t2625
  %t2627 = sext i32 2 to i64
  %t2628 = sub i64 %t2627, 1
  %t2629 = sext i32 2 to i64
  %t2630 = mul i64 1, %t2629
  %t2631 = sext i32 2 to i64
  %t2632 = mul i64 %t2630, %t2631
  %t2633 = mul i64 %t2628, %t2632
  %t2634 = add i64 %t2626, %t2633
  %t2635 = getelementptr i32, ptr %t25, i64 %t2634
  %t2636 = load i32, ptr %t2635
  %t2637 = sext i32 2 to i64
  %t2638 = sub i64 %t2637, 1
  %t2639 = mul i64 %t2638, 1
  %t2640 = add i64 0, %t2639
  %t2641 = sext i32 2 to i64
  %t2642 = sub i64 %t2641, 1
  %t2643 = sext i32 2 to i64
  %t2644 = mul i64 1, %t2643
  %t2645 = mul i64 %t2642, %t2644
  %t2646 = add i64 %t2640, %t2645
  %t2647 = sext i32 1 to i64
  %t2648 = sub i64 %t2647, 1
  %t2649 = sext i32 2 to i64
  %t2650 = mul i64 1, %t2649
  %t2651 = sext i32 2 to i64
  %t2652 = mul i64 %t2650, %t2651
  %t2653 = mul i64 %t2648, %t2652
  %t2654 = add i64 %t2646, %t2653
  %t2655 = getelementptr i32, ptr %t25, i64 %t2654
  %t2656 = sext i32 2 to i64
  %t2657 = sub i64 %t2656, 1
  %t2658 = mul i64 %t2657, 1
  %t2659 = add i64 0, %t2658
  %t2660 = sext i32 2 to i64
  %t2661 = sub i64 %t2660, 1
  %t2662 = sext i32 2 to i64
  %t2663 = mul i64 1, %t2662
  %t2664 = mul i64 %t2661, %t2663
  %t2665 = add i64 %t2659, %t2664
  %t2666 = sext i32 1 to i64
  %t2667 = sub i64 %t2666, 1
  %t2668 = sext i32 2 to i64
  %t2669 = mul i64 1, %t2668
  %t2670 = sext i32 2 to i64
  %t2671 = mul i64 %t2669, %t2670
  %t2672 = mul i64 %t2667, %t2671
  %t2673 = add i64 %t2665, %t2672
  %t2674 = getelementptr i32, ptr %t25, i64 %t2673
  %t2675 = load i32, ptr %t2674
  %t2676 = sext i32 2 to i64
  %t2677 = sub i64 %t2676, 1
  %t2678 = mul i64 %t2677, 1
  %t2679 = add i64 0, %t2678
  %t2680 = sext i32 2 to i64
  %t2681 = sub i64 %t2680, 1
  %t2682 = sext i32 2 to i64
  %t2683 = mul i64 1, %t2682
  %t2684 = mul i64 %t2681, %t2683
  %t2685 = add i64 %t2679, %t2684
  %t2686 = sext i32 2 to i64
  %t2687 = sub i64 %t2686, 1
  %t2688 = sext i32 2 to i64
  %t2689 = mul i64 1, %t2688
  %t2690 = sext i32 2 to i64
  %t2691 = mul i64 %t2689, %t2690
  %t2692 = mul i64 %t2687, %t2691
  %t2693 = add i64 %t2685, %t2692
  %t2694 = getelementptr i32, ptr %t25, i64 %t2693
  %t2695 = sext i32 2 to i64
  %t2696 = sub i64 %t2695, 1
  %t2697 = mul i64 %t2696, 1
  %t2698 = add i64 0, %t2697
  %t2699 = sext i32 2 to i64
  %t2700 = sub i64 %t2699, 1
  %t2701 = sext i32 2 to i64
  %t2702 = mul i64 1, %t2701
  %t2703 = mul i64 %t2700, %t2702
  %t2704 = add i64 %t2698, %t2703
  %t2705 = sext i32 2 to i64
  %t2706 = sub i64 %t2705, 1
  %t2707 = sext i32 2 to i64
  %t2708 = mul i64 1, %t2707
  %t2709 = sext i32 2 to i64
  %t2710 = mul i64 %t2708, %t2709
  %t2711 = mul i64 %t2706, %t2710
  %t2712 = add i64 %t2704, %t2711
  %t2713 = getelementptr i32, ptr %t25, i64 %t2712
  %t2714 = load i32, ptr %t2713
  %t2715 = alloca ptr, i32 14
  %t2716 = getelementptr ptr, ptr %t2715, i32 0
  store ptr %t58, ptr %t2716
  %t2717 = getelementptr ptr, ptr %t2715, i32 1
  store ptr %t59, ptr %t2717
  %t2718 = getelementptr ptr, ptr %t2715, i32 2
  store ptr %t60, ptr %t2718
  %t2719 = getelementptr ptr, ptr %t2715, i32 3
  store ptr %t61, ptr %t2719
  %t2720 = getelementptr ptr, ptr %t2715, i32 4
  store ptr %t62, ptr %t2720
  %t2721 = getelementptr ptr, ptr %t2715, i32 5
  store ptr %t63, ptr %t2721
  %t2722 = getelementptr ptr, ptr %t2715, i32 6
  store ptr %t2421, ptr %t2722
  %t2723 = getelementptr ptr, ptr %t2715, i32 7
  store ptr %t2460, ptr %t2723
  %t2724 = getelementptr ptr, ptr %t2715, i32 8
  store ptr %t2499, ptr %t2724
  %t2725 = getelementptr ptr, ptr %t2715, i32 9
  store ptr %t2538, ptr %t2725
  %t2726 = getelementptr ptr, ptr %t2715, i32 10
  store ptr %t2577, ptr %t2726
  %t2727 = getelementptr ptr, ptr %t2715, i32 11
  store ptr %t2616, ptr %t2727
  %t2728 = getelementptr ptr, ptr %t2715, i32 12
  store ptr %t2655, ptr %t2728
  %t2729 = getelementptr ptr, ptr %t2715, i32 13
  store ptr %t2694, ptr %t2729
  %t2730 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t2731 = alloca i32, i32 14
  %t2732 = getelementptr i32, ptr %t2731, i32 0
  store i32 0, ptr %t2732
  %t2733 = getelementptr i32, ptr %t2731, i32 1
  store i32 0, ptr %t2733
  %t2734 = getelementptr i32, ptr %t2731, i32 2
  store i32 0, ptr %t2734
  %t2735 = getelementptr i32, ptr %t2731, i32 3
  store i32 0, ptr %t2735
  %t2736 = getelementptr i32, ptr %t2731, i32 4
  store i32 0, ptr %t2736
  %t2737 = getelementptr i32, ptr %t2731, i32 5
  store i32 0, ptr %t2737
  %t2738 = getelementptr i32, ptr %t2731, i32 6
  store i32 0, ptr %t2738
  %t2739 = getelementptr i32, ptr %t2731, i32 7
  store i32 0, ptr %t2739
  %t2740 = getelementptr i32, ptr %t2731, i32 8
  store i32 0, ptr %t2740
  %t2741 = getelementptr i32, ptr %t2731, i32 9
  store i32 0, ptr %t2741
  %t2742 = getelementptr i32, ptr %t2731, i32 10
  store i32 0, ptr %t2742
  %t2743 = getelementptr i32, ptr %t2731, i32 11
  store i32 0, ptr %t2743
  %t2744 = getelementptr i32, ptr %t2731, i32 12
  store i32 0, ptr %t2744
  %t2745 = getelementptr i32, ptr %t2731, i32 13
  store i32 0, ptr %t2745
  call i32 @col6forge_write_direct_stream_typed(ptr %t2396, ptr %t2715, ptr %t2730, ptr %t2731, i32 14)
  call i32 @col6forge_direct_write_stream_finish(ptr %t2396)
  br label %bb234
bb234:
  %t2746 = load i32, ptr %t62
  store i32 %t2746, ptr %t66
  br label %L40110
L40110:
  %t2747 = load i32, ptr %t66
  %t2748 = sub i32 %t2747, 10
  %t2749 = icmp slt i32 %t2748, 0
  br i1 %t2749, label %L20110, label %arith_if_zero31
arith_if_zero31:
  %t2750 = icmp eq i32 %t2748, 0
  br i1 %t2750, label %L10110, label %L20110
L30110:
  %t2751 = load i32, ptr %t55
  %t2752 = add i32 %t2751, 1
  store i32 %t2752, ptr %t55
  br label %bb237
bb237:
  %t2753 = load i32, ptr %t52
  %t2754 = load i32, ptr %t64
  %t2755 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t2756 = alloca i32, i32 1
  %t2757 = getelementptr i32, ptr %t2756, i32 0
  store i32 %t2754, ptr %t2757
  %t2758 = alloca ptr, i32 1
  %t2759 = getelementptr ptr, ptr %t2758, i32 0
  store ptr %t2757, ptr %t2759
  %t2760 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2753, ptr %t2755, ptr %t2758, ptr %t2760, i32 1, i32 0)
  br label %bb238
bb238:
  %t2761 = load i32, ptr %t56
  %t2762 = icmp slt i32 %t2761, 0
  br i1 %t2762, label %L10110, label %arith_if_zero32
arith_if_zero32:
  %t2763 = icmp eq i32 %t2761, 0
  br i1 %t2763, label %L121, label %L20110
L10110:
  %t2764 = load i32, ptr %t53
  %t2765 = add i32 %t2764, 1
  store i32 %t2765, ptr %t53
  br label %bb240
bb240:
  %t2766 = load i32, ptr %t52
  %t2767 = load i32, ptr %t64
  %t2768 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t2769 = alloca i32, i32 1
  %t2770 = getelementptr i32, ptr %t2769, i32 0
  store i32 %t2767, ptr %t2770
  %t2771 = alloca ptr, i32 1
  %t2772 = getelementptr ptr, ptr %t2771, i32 0
  store ptr %t2770, ptr %t2772
  %t2773 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2766, ptr %t2768, ptr %t2771, ptr %t2773, i32 1, i32 0)
  br label %bb241
bb241:
  br label %L121
L20110:
  %t2774 = load i32, ptr %t54
  %t2775 = add i32 %t2774, 1
  store i32 %t2775, ptr %t54
  br label %bb243
bb243:
  %t2776 = load i32, ptr %t52
  %t2777 = load i32, ptr %t64
  %t2778 = load i32, ptr %t66
  %t2779 = load i32, ptr %t65
  %t2780 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t2781 = alloca i32, i32 3
  %t2782 = getelementptr i32, ptr %t2781, i32 0
  store i32 %t2777, ptr %t2782
  %t2783 = getelementptr i32, ptr %t2781, i32 1
  store i32 %t2778, ptr %t2783
  %t2784 = getelementptr i32, ptr %t2781, i32 2
  store i32 %t2779, ptr %t2784
  %t2785 = alloca ptr, i32 3
  %t2786 = getelementptr ptr, ptr %t2785, i32 0
  store ptr %t2782, ptr %t2786
  %t2787 = getelementptr ptr, ptr %t2785, i32 1
  store ptr %t2783, ptr %t2787
  %t2788 = getelementptr ptr, ptr %t2785, i32 2
  store ptr %t2784, ptr %t2788
  %t2789 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2776, ptr %t2780, ptr %t2785, ptr %t2789, i32 3, i32 0)
  br label %L121
L121:
  br label %bb245
bb245:
  store i32 12, ptr %t64
  %t2790 = load i32, ptr %t56
  %t2791 = icmp slt i32 %t2790, 0
  br i1 %t2791, label %L30120, label %arith_if_zero33
arith_if_zero33:
  %t2792 = icmp eq i32 %t2790, 0
  br i1 %t2792, label %L120, label %L30120
L120:
  br label %bb248
bb248:
  store i32 11, ptr %t62
  store i32 11, ptr %t65
  %t2793 = load i32, ptr %t57
  %t2794 = call i32 @col6forge_stream_rec_guard(i32 %t2793)
  %t2795 = load i32, ptr %t57
  %t2796 = add i32 4, 4
  %t2797 = add i32 %t2796, 4
  %t2798 = add i32 %t2797, 4
  %t2799 = add i32 %t2798, 4
  %t2800 = add i32 %t2799, 4
  %t2801 = add i32 4, 4
  %t2802 = add i32 %t2801, 4
  %t2803 = add i32 %t2802, 4
  %t2804 = add i32 %t2803, 4
  %t2805 = add i32 %t2804, 4
  %t2806 = add i32 %t2805, 4
  %t2807 = add i32 %t2806, 4
  %t2808 = add i32 %t2800, %t2807
  %t2809 = call ptr @col6forge_direct_write_stream_begin(i32 %t2795, i32 11, i32 %t2808)
  %t2810 = load i32, ptr %t58
  %t2811 = load i32, ptr %t59
  %t2812 = load i32, ptr %t60
  %t2813 = load i32, ptr %t61
  %t2814 = load i32, ptr %t62
  %t2815 = load i32, ptr %t63
  %t2816 = sext i32 1 to i64
  %t2817 = sub i64 %t2816, 1
  %t2818 = mul i64 %t2817, 1
  %t2819 = add i64 0, %t2818
  %t2820 = sext i32 1 to i64
  %t2821 = sub i64 %t2820, 1
  %t2822 = sext i32 2 to i64
  %t2823 = mul i64 1, %t2822
  %t2824 = mul i64 %t2821, %t2823
  %t2825 = add i64 %t2819, %t2824
  %t2826 = sext i32 1 to i64
  %t2827 = sub i64 %t2826, 1
  %t2828 = sext i32 2 to i64
  %t2829 = mul i64 1, %t2828
  %t2830 = sext i32 2 to i64
  %t2831 = mul i64 %t2829, %t2830
  %t2832 = mul i64 %t2827, %t2831
  %t2833 = add i64 %t2825, %t2832
  %t2834 = getelementptr float, ptr %t31, i64 %t2833
  %t2835 = sext i32 1 to i64
  %t2836 = sub i64 %t2835, 1
  %t2837 = mul i64 %t2836, 1
  %t2838 = add i64 0, %t2837
  %t2839 = sext i32 1 to i64
  %t2840 = sub i64 %t2839, 1
  %t2841 = sext i32 2 to i64
  %t2842 = mul i64 1, %t2841
  %t2843 = mul i64 %t2840, %t2842
  %t2844 = add i64 %t2838, %t2843
  %t2845 = sext i32 1 to i64
  %t2846 = sub i64 %t2845, 1
  %t2847 = sext i32 2 to i64
  %t2848 = mul i64 1, %t2847
  %t2849 = sext i32 2 to i64
  %t2850 = mul i64 %t2848, %t2849
  %t2851 = mul i64 %t2846, %t2850
  %t2852 = add i64 %t2844, %t2851
  %t2853 = getelementptr float, ptr %t31, i64 %t2852
  %t2854 = load float, ptr %t2853
  %t2855 = sext i32 2 to i64
  %t2856 = sub i64 %t2855, 1
  %t2857 = mul i64 %t2856, 1
  %t2858 = add i64 0, %t2857
  %t2859 = sext i32 1 to i64
  %t2860 = sub i64 %t2859, 1
  %t2861 = sext i32 2 to i64
  %t2862 = mul i64 1, %t2861
  %t2863 = mul i64 %t2860, %t2862
  %t2864 = add i64 %t2858, %t2863
  %t2865 = sext i32 1 to i64
  %t2866 = sub i64 %t2865, 1
  %t2867 = sext i32 2 to i64
  %t2868 = mul i64 1, %t2867
  %t2869 = sext i32 2 to i64
  %t2870 = mul i64 %t2868, %t2869
  %t2871 = mul i64 %t2866, %t2870
  %t2872 = add i64 %t2864, %t2871
  %t2873 = getelementptr float, ptr %t31, i64 %t2872
  %t2874 = sext i32 2 to i64
  %t2875 = sub i64 %t2874, 1
  %t2876 = mul i64 %t2875, 1
  %t2877 = add i64 0, %t2876
  %t2878 = sext i32 1 to i64
  %t2879 = sub i64 %t2878, 1
  %t2880 = sext i32 2 to i64
  %t2881 = mul i64 1, %t2880
  %t2882 = mul i64 %t2879, %t2881
  %t2883 = add i64 %t2877, %t2882
  %t2884 = sext i32 1 to i64
  %t2885 = sub i64 %t2884, 1
  %t2886 = sext i32 2 to i64
  %t2887 = mul i64 1, %t2886
  %t2888 = sext i32 2 to i64
  %t2889 = mul i64 %t2887, %t2888
  %t2890 = mul i64 %t2885, %t2889
  %t2891 = add i64 %t2883, %t2890
  %t2892 = getelementptr float, ptr %t31, i64 %t2891
  %t2893 = load float, ptr %t2892
  %t2894 = sext i32 1 to i64
  %t2895 = sub i64 %t2894, 1
  %t2896 = mul i64 %t2895, 1
  %t2897 = add i64 0, %t2896
  %t2898 = sext i32 2 to i64
  %t2899 = sub i64 %t2898, 1
  %t2900 = sext i32 2 to i64
  %t2901 = mul i64 1, %t2900
  %t2902 = mul i64 %t2899, %t2901
  %t2903 = add i64 %t2897, %t2902
  %t2904 = sext i32 1 to i64
  %t2905 = sub i64 %t2904, 1
  %t2906 = sext i32 2 to i64
  %t2907 = mul i64 1, %t2906
  %t2908 = sext i32 2 to i64
  %t2909 = mul i64 %t2907, %t2908
  %t2910 = mul i64 %t2905, %t2909
  %t2911 = add i64 %t2903, %t2910
  %t2912 = getelementptr float, ptr %t31, i64 %t2911
  %t2913 = sext i32 1 to i64
  %t2914 = sub i64 %t2913, 1
  %t2915 = mul i64 %t2914, 1
  %t2916 = add i64 0, %t2915
  %t2917 = sext i32 2 to i64
  %t2918 = sub i64 %t2917, 1
  %t2919 = sext i32 2 to i64
  %t2920 = mul i64 1, %t2919
  %t2921 = mul i64 %t2918, %t2920
  %t2922 = add i64 %t2916, %t2921
  %t2923 = sext i32 1 to i64
  %t2924 = sub i64 %t2923, 1
  %t2925 = sext i32 2 to i64
  %t2926 = mul i64 1, %t2925
  %t2927 = sext i32 2 to i64
  %t2928 = mul i64 %t2926, %t2927
  %t2929 = mul i64 %t2924, %t2928
  %t2930 = add i64 %t2922, %t2929
  %t2931 = getelementptr float, ptr %t31, i64 %t2930
  %t2932 = load float, ptr %t2931
  %t2933 = sext i32 2 to i64
  %t2934 = sub i64 %t2933, 1
  %t2935 = mul i64 %t2934, 1
  %t2936 = add i64 0, %t2935
  %t2937 = sext i32 2 to i64
  %t2938 = sub i64 %t2937, 1
  %t2939 = sext i32 2 to i64
  %t2940 = mul i64 1, %t2939
  %t2941 = mul i64 %t2938, %t2940
  %t2942 = add i64 %t2936, %t2941
  %t2943 = sext i32 1 to i64
  %t2944 = sub i64 %t2943, 1
  %t2945 = sext i32 2 to i64
  %t2946 = mul i64 1, %t2945
  %t2947 = sext i32 2 to i64
  %t2948 = mul i64 %t2946, %t2947
  %t2949 = mul i64 %t2944, %t2948
  %t2950 = add i64 %t2942, %t2949
  %t2951 = getelementptr float, ptr %t31, i64 %t2950
  %t2952 = sext i32 2 to i64
  %t2953 = sub i64 %t2952, 1
  %t2954 = mul i64 %t2953, 1
  %t2955 = add i64 0, %t2954
  %t2956 = sext i32 2 to i64
  %t2957 = sub i64 %t2956, 1
  %t2958 = sext i32 2 to i64
  %t2959 = mul i64 1, %t2958
  %t2960 = mul i64 %t2957, %t2959
  %t2961 = add i64 %t2955, %t2960
  %t2962 = sext i32 1 to i64
  %t2963 = sub i64 %t2962, 1
  %t2964 = sext i32 2 to i64
  %t2965 = mul i64 1, %t2964
  %t2966 = sext i32 2 to i64
  %t2967 = mul i64 %t2965, %t2966
  %t2968 = mul i64 %t2963, %t2967
  %t2969 = add i64 %t2961, %t2968
  %t2970 = getelementptr float, ptr %t31, i64 %t2969
  %t2971 = load float, ptr %t2970
  %t2972 = sext i32 1 to i64
  %t2973 = sub i64 %t2972, 1
  %t2974 = mul i64 %t2973, 1
  %t2975 = add i64 0, %t2974
  %t2976 = sext i32 1 to i64
  %t2977 = sub i64 %t2976, 1
  %t2978 = sext i32 2 to i64
  %t2979 = mul i64 1, %t2978
  %t2980 = mul i64 %t2977, %t2979
  %t2981 = add i64 %t2975, %t2980
  %t2982 = sext i32 2 to i64
  %t2983 = sub i64 %t2982, 1
  %t2984 = sext i32 2 to i64
  %t2985 = mul i64 1, %t2984
  %t2986 = sext i32 2 to i64
  %t2987 = mul i64 %t2985, %t2986
  %t2988 = mul i64 %t2983, %t2987
  %t2989 = add i64 %t2981, %t2988
  %t2990 = getelementptr float, ptr %t31, i64 %t2989
  %t2991 = sext i32 1 to i64
  %t2992 = sub i64 %t2991, 1
  %t2993 = mul i64 %t2992, 1
  %t2994 = add i64 0, %t2993
  %t2995 = sext i32 1 to i64
  %t2996 = sub i64 %t2995, 1
  %t2997 = sext i32 2 to i64
  %t2998 = mul i64 1, %t2997
  %t2999 = mul i64 %t2996, %t2998
  %t3000 = add i64 %t2994, %t2999
  %t3001 = sext i32 2 to i64
  %t3002 = sub i64 %t3001, 1
  %t3003 = sext i32 2 to i64
  %t3004 = mul i64 1, %t3003
  %t3005 = sext i32 2 to i64
  %t3006 = mul i64 %t3004, %t3005
  %t3007 = mul i64 %t3002, %t3006
  %t3008 = add i64 %t3000, %t3007
  %t3009 = getelementptr float, ptr %t31, i64 %t3008
  %t3010 = load float, ptr %t3009
  %t3011 = sext i32 2 to i64
  %t3012 = sub i64 %t3011, 1
  %t3013 = mul i64 %t3012, 1
  %t3014 = add i64 0, %t3013
  %t3015 = sext i32 1 to i64
  %t3016 = sub i64 %t3015, 1
  %t3017 = sext i32 2 to i64
  %t3018 = mul i64 1, %t3017
  %t3019 = mul i64 %t3016, %t3018
  %t3020 = add i64 %t3014, %t3019
  %t3021 = sext i32 2 to i64
  %t3022 = sub i64 %t3021, 1
  %t3023 = sext i32 2 to i64
  %t3024 = mul i64 1, %t3023
  %t3025 = sext i32 2 to i64
  %t3026 = mul i64 %t3024, %t3025
  %t3027 = mul i64 %t3022, %t3026
  %t3028 = add i64 %t3020, %t3027
  %t3029 = getelementptr float, ptr %t31, i64 %t3028
  %t3030 = sext i32 2 to i64
  %t3031 = sub i64 %t3030, 1
  %t3032 = mul i64 %t3031, 1
  %t3033 = add i64 0, %t3032
  %t3034 = sext i32 1 to i64
  %t3035 = sub i64 %t3034, 1
  %t3036 = sext i32 2 to i64
  %t3037 = mul i64 1, %t3036
  %t3038 = mul i64 %t3035, %t3037
  %t3039 = add i64 %t3033, %t3038
  %t3040 = sext i32 2 to i64
  %t3041 = sub i64 %t3040, 1
  %t3042 = sext i32 2 to i64
  %t3043 = mul i64 1, %t3042
  %t3044 = sext i32 2 to i64
  %t3045 = mul i64 %t3043, %t3044
  %t3046 = mul i64 %t3041, %t3045
  %t3047 = add i64 %t3039, %t3046
  %t3048 = getelementptr float, ptr %t31, i64 %t3047
  %t3049 = load float, ptr %t3048
  %t3050 = sext i32 1 to i64
  %t3051 = sub i64 %t3050, 1
  %t3052 = mul i64 %t3051, 1
  %t3053 = add i64 0, %t3052
  %t3054 = sext i32 2 to i64
  %t3055 = sub i64 %t3054, 1
  %t3056 = sext i32 2 to i64
  %t3057 = mul i64 1, %t3056
  %t3058 = mul i64 %t3055, %t3057
  %t3059 = add i64 %t3053, %t3058
  %t3060 = sext i32 2 to i64
  %t3061 = sub i64 %t3060, 1
  %t3062 = sext i32 2 to i64
  %t3063 = mul i64 1, %t3062
  %t3064 = sext i32 2 to i64
  %t3065 = mul i64 %t3063, %t3064
  %t3066 = mul i64 %t3061, %t3065
  %t3067 = add i64 %t3059, %t3066
  %t3068 = getelementptr float, ptr %t31, i64 %t3067
  %t3069 = sext i32 1 to i64
  %t3070 = sub i64 %t3069, 1
  %t3071 = mul i64 %t3070, 1
  %t3072 = add i64 0, %t3071
  %t3073 = sext i32 2 to i64
  %t3074 = sub i64 %t3073, 1
  %t3075 = sext i32 2 to i64
  %t3076 = mul i64 1, %t3075
  %t3077 = mul i64 %t3074, %t3076
  %t3078 = add i64 %t3072, %t3077
  %t3079 = sext i32 2 to i64
  %t3080 = sub i64 %t3079, 1
  %t3081 = sext i32 2 to i64
  %t3082 = mul i64 1, %t3081
  %t3083 = sext i32 2 to i64
  %t3084 = mul i64 %t3082, %t3083
  %t3085 = mul i64 %t3080, %t3084
  %t3086 = add i64 %t3078, %t3085
  %t3087 = getelementptr float, ptr %t31, i64 %t3086
  %t3088 = load float, ptr %t3087
  %t3089 = sext i32 2 to i64
  %t3090 = sub i64 %t3089, 1
  %t3091 = mul i64 %t3090, 1
  %t3092 = add i64 0, %t3091
  %t3093 = sext i32 2 to i64
  %t3094 = sub i64 %t3093, 1
  %t3095 = sext i32 2 to i64
  %t3096 = mul i64 1, %t3095
  %t3097 = mul i64 %t3094, %t3096
  %t3098 = add i64 %t3092, %t3097
  %t3099 = sext i32 2 to i64
  %t3100 = sub i64 %t3099, 1
  %t3101 = sext i32 2 to i64
  %t3102 = mul i64 1, %t3101
  %t3103 = sext i32 2 to i64
  %t3104 = mul i64 %t3102, %t3103
  %t3105 = mul i64 %t3100, %t3104
  %t3106 = add i64 %t3098, %t3105
  %t3107 = getelementptr float, ptr %t31, i64 %t3106
  %t3108 = sext i32 2 to i64
  %t3109 = sub i64 %t3108, 1
  %t3110 = mul i64 %t3109, 1
  %t3111 = add i64 0, %t3110
  %t3112 = sext i32 2 to i64
  %t3113 = sub i64 %t3112, 1
  %t3114 = sext i32 2 to i64
  %t3115 = mul i64 1, %t3114
  %t3116 = mul i64 %t3113, %t3115
  %t3117 = add i64 %t3111, %t3116
  %t3118 = sext i32 2 to i64
  %t3119 = sub i64 %t3118, 1
  %t3120 = sext i32 2 to i64
  %t3121 = mul i64 1, %t3120
  %t3122 = sext i32 2 to i64
  %t3123 = mul i64 %t3121, %t3122
  %t3124 = mul i64 %t3119, %t3123
  %t3125 = add i64 %t3117, %t3124
  %t3126 = getelementptr float, ptr %t31, i64 %t3125
  %t3127 = load float, ptr %t3126
  %t3128 = alloca ptr, i32 14
  %t3129 = getelementptr ptr, ptr %t3128, i32 0
  store ptr %t58, ptr %t3129
  %t3130 = getelementptr ptr, ptr %t3128, i32 1
  store ptr %t59, ptr %t3130
  %t3131 = getelementptr ptr, ptr %t3128, i32 2
  store ptr %t60, ptr %t3131
  %t3132 = getelementptr ptr, ptr %t3128, i32 3
  store ptr %t61, ptr %t3132
  %t3133 = getelementptr ptr, ptr %t3128, i32 4
  store ptr %t62, ptr %t3133
  %t3134 = getelementptr ptr, ptr %t3128, i32 5
  store ptr %t63, ptr %t3134
  %t3135 = getelementptr ptr, ptr %t3128, i32 6
  store ptr %t2834, ptr %t3135
  %t3136 = getelementptr ptr, ptr %t3128, i32 7
  store ptr %t2873, ptr %t3136
  %t3137 = getelementptr ptr, ptr %t3128, i32 8
  store ptr %t2912, ptr %t3137
  %t3138 = getelementptr ptr, ptr %t3128, i32 9
  store ptr %t2951, ptr %t3138
  %t3139 = getelementptr ptr, ptr %t3128, i32 10
  store ptr %t2990, ptr %t3139
  %t3140 = getelementptr ptr, ptr %t3128, i32 11
  store ptr %t3029, ptr %t3140
  %t3141 = getelementptr ptr, ptr %t3128, i32 12
  store ptr %t3068, ptr %t3141
  %t3142 = getelementptr ptr, ptr %t3128, i32 13
  store ptr %t3107, ptr %t3142
  %t3143 = getelementptr [15 x i8], ptr @str16, i32 0, i32 0
  %t3144 = alloca i32, i32 14
  %t3145 = getelementptr i32, ptr %t3144, i32 0
  store i32 0, ptr %t3145
  %t3146 = getelementptr i32, ptr %t3144, i32 1
  store i32 0, ptr %t3146
  %t3147 = getelementptr i32, ptr %t3144, i32 2
  store i32 0, ptr %t3147
  %t3148 = getelementptr i32, ptr %t3144, i32 3
  store i32 0, ptr %t3148
  %t3149 = getelementptr i32, ptr %t3144, i32 4
  store i32 0, ptr %t3149
  %t3150 = getelementptr i32, ptr %t3144, i32 5
  store i32 0, ptr %t3150
  %t3151 = getelementptr i32, ptr %t3144, i32 6
  store i32 0, ptr %t3151
  %t3152 = getelementptr i32, ptr %t3144, i32 7
  store i32 0, ptr %t3152
  %t3153 = getelementptr i32, ptr %t3144, i32 8
  store i32 0, ptr %t3153
  %t3154 = getelementptr i32, ptr %t3144, i32 9
  store i32 0, ptr %t3154
  %t3155 = getelementptr i32, ptr %t3144, i32 10
  store i32 0, ptr %t3155
  %t3156 = getelementptr i32, ptr %t3144, i32 11
  store i32 0, ptr %t3156
  %t3157 = getelementptr i32, ptr %t3144, i32 12
  store i32 0, ptr %t3157
  %t3158 = getelementptr i32, ptr %t3144, i32 13
  store i32 0, ptr %t3158
  call i32 @col6forge_write_direct_stream_typed(ptr %t2809, ptr %t3128, ptr %t3143, ptr %t3144, i32 14)
  call i32 @col6forge_direct_write_stream_finish(ptr %t2809)
  br label %bb251
bb251:
  %t3159 = load i32, ptr %t62
  store i32 %t3159, ptr %t66
  br label %L40120
L40120:
  %t3160 = load i32, ptr %t66
  %t3161 = sub i32 %t3160, 11
  %t3162 = icmp slt i32 %t3161, 0
  br i1 %t3162, label %L20120, label %arith_if_zero34
arith_if_zero34:
  %t3163 = icmp eq i32 %t3161, 0
  br i1 %t3163, label %L10120, label %L20120
L30120:
  %t3164 = load i32, ptr %t55
  %t3165 = add i32 %t3164, 1
  store i32 %t3165, ptr %t55
  br label %bb254
bb254:
  %t3166 = load i32, ptr %t52
  %t3167 = load i32, ptr %t64
  %t3168 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t3169 = alloca i32, i32 1
  %t3170 = getelementptr i32, ptr %t3169, i32 0
  store i32 %t3167, ptr %t3170
  %t3171 = alloca ptr, i32 1
  %t3172 = getelementptr ptr, ptr %t3171, i32 0
  store ptr %t3170, ptr %t3172
  %t3173 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3166, ptr %t3168, ptr %t3171, ptr %t3173, i32 1, i32 0)
  br label %bb255
bb255:
  %t3174 = load i32, ptr %t56
  %t3175 = icmp slt i32 %t3174, 0
  br i1 %t3175, label %L10120, label %arith_if_zero35
arith_if_zero35:
  %t3176 = icmp eq i32 %t3174, 0
  br i1 %t3176, label %L131, label %L20120
L10120:
  %t3177 = load i32, ptr %t53
  %t3178 = add i32 %t3177, 1
  store i32 %t3178, ptr %t53
  br label %bb257
bb257:
  %t3179 = load i32, ptr %t52
  %t3180 = load i32, ptr %t64
  %t3181 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t3182 = alloca i32, i32 1
  %t3183 = getelementptr i32, ptr %t3182, i32 0
  store i32 %t3180, ptr %t3183
  %t3184 = alloca ptr, i32 1
  %t3185 = getelementptr ptr, ptr %t3184, i32 0
  store ptr %t3183, ptr %t3185
  %t3186 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3179, ptr %t3181, ptr %t3184, ptr %t3186, i32 1, i32 0)
  br label %bb258
bb258:
  br label %L131
L20120:
  %t3187 = load i32, ptr %t54
  %t3188 = add i32 %t3187, 1
  store i32 %t3188, ptr %t54
  br label %bb260
bb260:
  %t3189 = load i32, ptr %t52
  %t3190 = load i32, ptr %t64
  %t3191 = load i32, ptr %t66
  %t3192 = load i32, ptr %t65
  %t3193 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t3194 = alloca i32, i32 3
  %t3195 = getelementptr i32, ptr %t3194, i32 0
  store i32 %t3190, ptr %t3195
  %t3196 = getelementptr i32, ptr %t3194, i32 1
  store i32 %t3191, ptr %t3196
  %t3197 = getelementptr i32, ptr %t3194, i32 2
  store i32 %t3192, ptr %t3197
  %t3198 = alloca ptr, i32 3
  %t3199 = getelementptr ptr, ptr %t3198, i32 0
  store ptr %t3195, ptr %t3199
  %t3200 = getelementptr ptr, ptr %t3198, i32 1
  store ptr %t3196, ptr %t3200
  %t3201 = getelementptr ptr, ptr %t3198, i32 2
  store ptr %t3197, ptr %t3201
  %t3202 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3189, ptr %t3193, ptr %t3198, ptr %t3202, i32 3, i32 0)
  br label %L131
L131:
  br label %bb262
bb262:
  store i32 13, ptr %t64
  %t3203 = load i32, ptr %t56
  %t3204 = icmp slt i32 %t3203, 0
  br i1 %t3204, label %L30130, label %arith_if_zero36
arith_if_zero36:
  %t3205 = icmp eq i32 %t3203, 0
  br i1 %t3205, label %L130, label %L30130
L130:
  br label %bb265
bb265:
  store i32 12, ptr %t62
  store i32 12, ptr %t65
  %t3206 = load i32, ptr %t57
  %t3207 = call i32 @col6forge_stream_rec_guard(i32 %t3206)
  %t3208 = load i32, ptr %t57
  %t3209 = add i32 4, 4
  %t3210 = add i32 %t3209, 4
  %t3211 = add i32 %t3210, 4
  %t3212 = add i32 %t3211, 4
  %t3213 = add i32 %t3212, 4
  %t3214 = add i32 4, 4
  %t3215 = add i32 %t3214, 4
  %t3216 = add i32 %t3215, 4
  %t3217 = add i32 %t3216, 4
  %t3218 = add i32 %t3217, 4
  %t3219 = add i32 %t3218, 4
  %t3220 = add i32 %t3219, 4
  %t3221 = add i32 %t3213, %t3220
  %t3222 = call ptr @col6forge_direct_write_stream_begin(i32 %t3208, i32 12, i32 %t3221)
  %t3223 = load i32, ptr %t58
  %t3224 = load i32, ptr %t59
  %t3225 = load i32, ptr %t60
  %t3226 = load i32, ptr %t61
  %t3227 = load i32, ptr %t62
  %t3228 = load i32, ptr %t63
  %t3229 = sext i32 1 to i64
  %t3230 = sub i64 %t3229, 1
  %t3231 = mul i64 %t3230, 1
  %t3232 = add i64 0, %t3231
  %t3233 = sext i32 1 to i64
  %t3234 = sub i64 %t3233, 1
  %t3235 = sext i32 2 to i64
  %t3236 = mul i64 1, %t3235
  %t3237 = mul i64 %t3234, %t3236
  %t3238 = add i64 %t3232, %t3237
  %t3239 = sext i32 1 to i64
  %t3240 = sub i64 %t3239, 1
  %t3241 = sext i32 2 to i64
  %t3242 = mul i64 1, %t3241
  %t3243 = sext i32 2 to i64
  %t3244 = mul i64 %t3242, %t3243
  %t3245 = mul i64 %t3240, %t3244
  %t3246 = add i64 %t3238, %t3245
  %t3247 = getelementptr i32, ptr %t2, i64 %t3246
  %t3248 = sext i32 1 to i64
  %t3249 = sub i64 %t3248, 1
  %t3250 = mul i64 %t3249, 1
  %t3251 = add i64 0, %t3250
  %t3252 = sext i32 1 to i64
  %t3253 = sub i64 %t3252, 1
  %t3254 = sext i32 2 to i64
  %t3255 = mul i64 1, %t3254
  %t3256 = mul i64 %t3253, %t3255
  %t3257 = add i64 %t3251, %t3256
  %t3258 = sext i32 1 to i64
  %t3259 = sub i64 %t3258, 1
  %t3260 = sext i32 2 to i64
  %t3261 = mul i64 1, %t3260
  %t3262 = sext i32 2 to i64
  %t3263 = mul i64 %t3261, %t3262
  %t3264 = mul i64 %t3259, %t3263
  %t3265 = add i64 %t3257, %t3264
  %t3266 = getelementptr i32, ptr %t2, i64 %t3265
  %t3267 = load i32, ptr %t3266
  %t3268 = trunc i32 %t3267 to i1
  %t3269 = sext i32 1 to i64
  %t3270 = sub i64 %t3269, 1
  %t3271 = mul i64 %t3270, 1
  %t3272 = add i64 0, %t3271
  %t3273 = sext i32 2 to i64
  %t3274 = sub i64 %t3273, 1
  %t3275 = sext i32 2 to i64
  %t3276 = mul i64 1, %t3275
  %t3277 = mul i64 %t3274, %t3276
  %t3278 = add i64 %t3272, %t3277
  %t3279 = sext i32 1 to i64
  %t3280 = sub i64 %t3279, 1
  %t3281 = sext i32 2 to i64
  %t3282 = mul i64 1, %t3281
  %t3283 = sext i32 2 to i64
  %t3284 = mul i64 %t3282, %t3283
  %t3285 = mul i64 %t3280, %t3284
  %t3286 = add i64 %t3278, %t3285
  %t3287 = getelementptr i32, ptr %t2, i64 %t3286
  %t3288 = sext i32 1 to i64
  %t3289 = sub i64 %t3288, 1
  %t3290 = mul i64 %t3289, 1
  %t3291 = add i64 0, %t3290
  %t3292 = sext i32 2 to i64
  %t3293 = sub i64 %t3292, 1
  %t3294 = sext i32 2 to i64
  %t3295 = mul i64 1, %t3294
  %t3296 = mul i64 %t3293, %t3295
  %t3297 = add i64 %t3291, %t3296
  %t3298 = sext i32 1 to i64
  %t3299 = sub i64 %t3298, 1
  %t3300 = sext i32 2 to i64
  %t3301 = mul i64 1, %t3300
  %t3302 = sext i32 2 to i64
  %t3303 = mul i64 %t3301, %t3302
  %t3304 = mul i64 %t3299, %t3303
  %t3305 = add i64 %t3297, %t3304
  %t3306 = getelementptr i32, ptr %t2, i64 %t3305
  %t3307 = load i32, ptr %t3306
  %t3308 = trunc i32 %t3307 to i1
  %t3309 = sext i32 2 to i64
  %t3310 = sub i64 %t3309, 1
  %t3311 = mul i64 %t3310, 1
  %t3312 = add i64 0, %t3311
  %t3313 = sext i32 1 to i64
  %t3314 = sub i64 %t3313, 1
  %t3315 = sext i32 2 to i64
  %t3316 = mul i64 1, %t3315
  %t3317 = mul i64 %t3314, %t3316
  %t3318 = add i64 %t3312, %t3317
  %t3319 = sext i32 1 to i64
  %t3320 = sub i64 %t3319, 1
  %t3321 = sext i32 2 to i64
  %t3322 = mul i64 1, %t3321
  %t3323 = sext i32 2 to i64
  %t3324 = mul i64 %t3322, %t3323
  %t3325 = mul i64 %t3320, %t3324
  %t3326 = add i64 %t3318, %t3325
  %t3327 = getelementptr i32, ptr %t2, i64 %t3326
  %t3328 = sext i32 2 to i64
  %t3329 = sub i64 %t3328, 1
  %t3330 = mul i64 %t3329, 1
  %t3331 = add i64 0, %t3330
  %t3332 = sext i32 1 to i64
  %t3333 = sub i64 %t3332, 1
  %t3334 = sext i32 2 to i64
  %t3335 = mul i64 1, %t3334
  %t3336 = mul i64 %t3333, %t3335
  %t3337 = add i64 %t3331, %t3336
  %t3338 = sext i32 1 to i64
  %t3339 = sub i64 %t3338, 1
  %t3340 = sext i32 2 to i64
  %t3341 = mul i64 1, %t3340
  %t3342 = sext i32 2 to i64
  %t3343 = mul i64 %t3341, %t3342
  %t3344 = mul i64 %t3339, %t3343
  %t3345 = add i64 %t3337, %t3344
  %t3346 = getelementptr i32, ptr %t2, i64 %t3345
  %t3347 = load i32, ptr %t3346
  %t3348 = trunc i32 %t3347 to i1
  %t3349 = sext i32 2 to i64
  %t3350 = sub i64 %t3349, 1
  %t3351 = mul i64 %t3350, 1
  %t3352 = add i64 0, %t3351
  %t3353 = sext i32 2 to i64
  %t3354 = sub i64 %t3353, 1
  %t3355 = sext i32 2 to i64
  %t3356 = mul i64 1, %t3355
  %t3357 = mul i64 %t3354, %t3356
  %t3358 = add i64 %t3352, %t3357
  %t3359 = sext i32 1 to i64
  %t3360 = sub i64 %t3359, 1
  %t3361 = sext i32 2 to i64
  %t3362 = mul i64 1, %t3361
  %t3363 = sext i32 2 to i64
  %t3364 = mul i64 %t3362, %t3363
  %t3365 = mul i64 %t3360, %t3364
  %t3366 = add i64 %t3358, %t3365
  %t3367 = getelementptr i32, ptr %t2, i64 %t3366
  %t3368 = sext i32 2 to i64
  %t3369 = sub i64 %t3368, 1
  %t3370 = mul i64 %t3369, 1
  %t3371 = add i64 0, %t3370
  %t3372 = sext i32 2 to i64
  %t3373 = sub i64 %t3372, 1
  %t3374 = sext i32 2 to i64
  %t3375 = mul i64 1, %t3374
  %t3376 = mul i64 %t3373, %t3375
  %t3377 = add i64 %t3371, %t3376
  %t3378 = sext i32 1 to i64
  %t3379 = sub i64 %t3378, 1
  %t3380 = sext i32 2 to i64
  %t3381 = mul i64 1, %t3380
  %t3382 = sext i32 2 to i64
  %t3383 = mul i64 %t3381, %t3382
  %t3384 = mul i64 %t3379, %t3383
  %t3385 = add i64 %t3377, %t3384
  %t3386 = getelementptr i32, ptr %t2, i64 %t3385
  %t3387 = load i32, ptr %t3386
  %t3388 = trunc i32 %t3387 to i1
  %t3389 = sext i32 1 to i64
  %t3390 = sub i64 %t3389, 1
  %t3391 = mul i64 %t3390, 1
  %t3392 = add i64 0, %t3391
  %t3393 = sext i32 1 to i64
  %t3394 = sub i64 %t3393, 1
  %t3395 = sext i32 2 to i64
  %t3396 = mul i64 1, %t3395
  %t3397 = mul i64 %t3394, %t3396
  %t3398 = add i64 %t3392, %t3397
  %t3399 = sext i32 2 to i64
  %t3400 = sub i64 %t3399, 1
  %t3401 = sext i32 2 to i64
  %t3402 = mul i64 1, %t3401
  %t3403 = sext i32 2 to i64
  %t3404 = mul i64 %t3402, %t3403
  %t3405 = mul i64 %t3400, %t3404
  %t3406 = add i64 %t3398, %t3405
  %t3407 = getelementptr i32, ptr %t2, i64 %t3406
  %t3408 = sext i32 1 to i64
  %t3409 = sub i64 %t3408, 1
  %t3410 = mul i64 %t3409, 1
  %t3411 = add i64 0, %t3410
  %t3412 = sext i32 1 to i64
  %t3413 = sub i64 %t3412, 1
  %t3414 = sext i32 2 to i64
  %t3415 = mul i64 1, %t3414
  %t3416 = mul i64 %t3413, %t3415
  %t3417 = add i64 %t3411, %t3416
  %t3418 = sext i32 2 to i64
  %t3419 = sub i64 %t3418, 1
  %t3420 = sext i32 2 to i64
  %t3421 = mul i64 1, %t3420
  %t3422 = sext i32 2 to i64
  %t3423 = mul i64 %t3421, %t3422
  %t3424 = mul i64 %t3419, %t3423
  %t3425 = add i64 %t3417, %t3424
  %t3426 = getelementptr i32, ptr %t2, i64 %t3425
  %t3427 = load i32, ptr %t3426
  %t3428 = trunc i32 %t3427 to i1
  %t3429 = sext i32 1 to i64
  %t3430 = sub i64 %t3429, 1
  %t3431 = mul i64 %t3430, 1
  %t3432 = add i64 0, %t3431
  %t3433 = sext i32 2 to i64
  %t3434 = sub i64 %t3433, 1
  %t3435 = sext i32 2 to i64
  %t3436 = mul i64 1, %t3435
  %t3437 = mul i64 %t3434, %t3436
  %t3438 = add i64 %t3432, %t3437
  %t3439 = sext i32 2 to i64
  %t3440 = sub i64 %t3439, 1
  %t3441 = sext i32 2 to i64
  %t3442 = mul i64 1, %t3441
  %t3443 = sext i32 2 to i64
  %t3444 = mul i64 %t3442, %t3443
  %t3445 = mul i64 %t3440, %t3444
  %t3446 = add i64 %t3438, %t3445
  %t3447 = getelementptr i32, ptr %t2, i64 %t3446
  %t3448 = sext i32 1 to i64
  %t3449 = sub i64 %t3448, 1
  %t3450 = mul i64 %t3449, 1
  %t3451 = add i64 0, %t3450
  %t3452 = sext i32 2 to i64
  %t3453 = sub i64 %t3452, 1
  %t3454 = sext i32 2 to i64
  %t3455 = mul i64 1, %t3454
  %t3456 = mul i64 %t3453, %t3455
  %t3457 = add i64 %t3451, %t3456
  %t3458 = sext i32 2 to i64
  %t3459 = sub i64 %t3458, 1
  %t3460 = sext i32 2 to i64
  %t3461 = mul i64 1, %t3460
  %t3462 = sext i32 2 to i64
  %t3463 = mul i64 %t3461, %t3462
  %t3464 = mul i64 %t3459, %t3463
  %t3465 = add i64 %t3457, %t3464
  %t3466 = getelementptr i32, ptr %t2, i64 %t3465
  %t3467 = load i32, ptr %t3466
  %t3468 = trunc i32 %t3467 to i1
  %t3469 = sext i32 2 to i64
  %t3470 = sub i64 %t3469, 1
  %t3471 = mul i64 %t3470, 1
  %t3472 = add i64 0, %t3471
  %t3473 = sext i32 1 to i64
  %t3474 = sub i64 %t3473, 1
  %t3475 = sext i32 2 to i64
  %t3476 = mul i64 1, %t3475
  %t3477 = mul i64 %t3474, %t3476
  %t3478 = add i64 %t3472, %t3477
  %t3479 = sext i32 2 to i64
  %t3480 = sub i64 %t3479, 1
  %t3481 = sext i32 2 to i64
  %t3482 = mul i64 1, %t3481
  %t3483 = sext i32 2 to i64
  %t3484 = mul i64 %t3482, %t3483
  %t3485 = mul i64 %t3480, %t3484
  %t3486 = add i64 %t3478, %t3485
  %t3487 = getelementptr i32, ptr %t2, i64 %t3486
  %t3488 = sext i32 2 to i64
  %t3489 = sub i64 %t3488, 1
  %t3490 = mul i64 %t3489, 1
  %t3491 = add i64 0, %t3490
  %t3492 = sext i32 1 to i64
  %t3493 = sub i64 %t3492, 1
  %t3494 = sext i32 2 to i64
  %t3495 = mul i64 1, %t3494
  %t3496 = mul i64 %t3493, %t3495
  %t3497 = add i64 %t3491, %t3496
  %t3498 = sext i32 2 to i64
  %t3499 = sub i64 %t3498, 1
  %t3500 = sext i32 2 to i64
  %t3501 = mul i64 1, %t3500
  %t3502 = sext i32 2 to i64
  %t3503 = mul i64 %t3501, %t3502
  %t3504 = mul i64 %t3499, %t3503
  %t3505 = add i64 %t3497, %t3504
  %t3506 = getelementptr i32, ptr %t2, i64 %t3505
  %t3507 = load i32, ptr %t3506
  %t3508 = trunc i32 %t3507 to i1
  %t3509 = sext i32 2 to i64
  %t3510 = sub i64 %t3509, 1
  %t3511 = mul i64 %t3510, 1
  %t3512 = add i64 0, %t3511
  %t3513 = sext i32 2 to i64
  %t3514 = sub i64 %t3513, 1
  %t3515 = sext i32 2 to i64
  %t3516 = mul i64 1, %t3515
  %t3517 = mul i64 %t3514, %t3516
  %t3518 = add i64 %t3512, %t3517
  %t3519 = sext i32 2 to i64
  %t3520 = sub i64 %t3519, 1
  %t3521 = sext i32 2 to i64
  %t3522 = mul i64 1, %t3521
  %t3523 = sext i32 2 to i64
  %t3524 = mul i64 %t3522, %t3523
  %t3525 = mul i64 %t3520, %t3524
  %t3526 = add i64 %t3518, %t3525
  %t3527 = getelementptr i32, ptr %t2, i64 %t3526
  %t3528 = sext i32 2 to i64
  %t3529 = sub i64 %t3528, 1
  %t3530 = mul i64 %t3529, 1
  %t3531 = add i64 0, %t3530
  %t3532 = sext i32 2 to i64
  %t3533 = sub i64 %t3532, 1
  %t3534 = sext i32 2 to i64
  %t3535 = mul i64 1, %t3534
  %t3536 = mul i64 %t3533, %t3535
  %t3537 = add i64 %t3531, %t3536
  %t3538 = sext i32 2 to i64
  %t3539 = sub i64 %t3538, 1
  %t3540 = sext i32 2 to i64
  %t3541 = mul i64 1, %t3540
  %t3542 = sext i32 2 to i64
  %t3543 = mul i64 %t3541, %t3542
  %t3544 = mul i64 %t3539, %t3543
  %t3545 = add i64 %t3537, %t3544
  %t3546 = getelementptr i32, ptr %t2, i64 %t3545
  %t3547 = load i32, ptr %t3546
  %t3548 = trunc i32 %t3547 to i1
  %t3549 = alloca ptr, i32 14
  %t3550 = getelementptr ptr, ptr %t3549, i32 0
  store ptr %t58, ptr %t3550
  %t3551 = getelementptr ptr, ptr %t3549, i32 1
  store ptr %t59, ptr %t3551
  %t3552 = getelementptr ptr, ptr %t3549, i32 2
  store ptr %t60, ptr %t3552
  %t3553 = getelementptr ptr, ptr %t3549, i32 3
  store ptr %t61, ptr %t3553
  %t3554 = getelementptr ptr, ptr %t3549, i32 4
  store ptr %t62, ptr %t3554
  %t3555 = getelementptr ptr, ptr %t3549, i32 5
  store ptr %t63, ptr %t3555
  %t3556 = getelementptr ptr, ptr %t3549, i32 6
  store ptr %t3247, ptr %t3556
  %t3557 = getelementptr ptr, ptr %t3549, i32 7
  store ptr %t3287, ptr %t3557
  %t3558 = getelementptr ptr, ptr %t3549, i32 8
  store ptr %t3327, ptr %t3558
  %t3559 = getelementptr ptr, ptr %t3549, i32 9
  store ptr %t3367, ptr %t3559
  %t3560 = getelementptr ptr, ptr %t3549, i32 10
  store ptr %t3407, ptr %t3560
  %t3561 = getelementptr ptr, ptr %t3549, i32 11
  store ptr %t3447, ptr %t3561
  %t3562 = getelementptr ptr, ptr %t3549, i32 12
  store ptr %t3487, ptr %t3562
  %t3563 = getelementptr ptr, ptr %t3549, i32 13
  store ptr %t3527, ptr %t3563
  %t3564 = getelementptr [15 x i8], ptr @str17, i32 0, i32 0
  %t3565 = alloca i32, i32 14
  %t3566 = getelementptr i32, ptr %t3565, i32 0
  store i32 0, ptr %t3566
  %t3567 = getelementptr i32, ptr %t3565, i32 1
  store i32 0, ptr %t3567
  %t3568 = getelementptr i32, ptr %t3565, i32 2
  store i32 0, ptr %t3568
  %t3569 = getelementptr i32, ptr %t3565, i32 3
  store i32 0, ptr %t3569
  %t3570 = getelementptr i32, ptr %t3565, i32 4
  store i32 0, ptr %t3570
  %t3571 = getelementptr i32, ptr %t3565, i32 5
  store i32 0, ptr %t3571
  %t3572 = getelementptr i32, ptr %t3565, i32 6
  store i32 0, ptr %t3572
  %t3573 = getelementptr i32, ptr %t3565, i32 7
  store i32 0, ptr %t3573
  %t3574 = getelementptr i32, ptr %t3565, i32 8
  store i32 0, ptr %t3574
  %t3575 = getelementptr i32, ptr %t3565, i32 9
  store i32 0, ptr %t3575
  %t3576 = getelementptr i32, ptr %t3565, i32 10
  store i32 0, ptr %t3576
  %t3577 = getelementptr i32, ptr %t3565, i32 11
  store i32 0, ptr %t3577
  %t3578 = getelementptr i32, ptr %t3565, i32 12
  store i32 0, ptr %t3578
  %t3579 = getelementptr i32, ptr %t3565, i32 13
  store i32 0, ptr %t3579
  call i32 @col6forge_write_direct_stream_typed(ptr %t3222, ptr %t3549, ptr %t3564, ptr %t3565, i32 14)
  call i32 @col6forge_direct_write_stream_finish(ptr %t3222)
  br label %bb268
bb268:
  %t3580 = load i32, ptr %t62
  store i32 %t3580, ptr %t66
  br label %L40130
L40130:
  %t3581 = load i32, ptr %t66
  %t3582 = sub i32 %t3581, 12
  %t3583 = icmp slt i32 %t3582, 0
  br i1 %t3583, label %L20130, label %arith_if_zero37
arith_if_zero37:
  %t3584 = icmp eq i32 %t3582, 0
  br i1 %t3584, label %L10130, label %L20130
L30130:
  %t3585 = load i32, ptr %t55
  %t3586 = add i32 %t3585, 1
  store i32 %t3586, ptr %t55
  br label %bb271
bb271:
  %t3587 = load i32, ptr %t52
  %t3588 = load i32, ptr %t64
  %t3589 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t3590 = alloca i32, i32 1
  %t3591 = getelementptr i32, ptr %t3590, i32 0
  store i32 %t3588, ptr %t3591
  %t3592 = alloca ptr, i32 1
  %t3593 = getelementptr ptr, ptr %t3592, i32 0
  store ptr %t3591, ptr %t3593
  %t3594 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3587, ptr %t3589, ptr %t3592, ptr %t3594, i32 1, i32 0)
  br label %bb272
bb272:
  %t3595 = load i32, ptr %t56
  %t3596 = icmp slt i32 %t3595, 0
  br i1 %t3596, label %L10130, label %arith_if_zero38
arith_if_zero38:
  %t3597 = icmp eq i32 %t3595, 0
  br i1 %t3597, label %L141, label %L20130
L10130:
  %t3598 = load i32, ptr %t53
  %t3599 = add i32 %t3598, 1
  store i32 %t3599, ptr %t53
  br label %bb274
bb274:
  %t3600 = load i32, ptr %t52
  %t3601 = load i32, ptr %t64
  %t3602 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t3603 = alloca i32, i32 1
  %t3604 = getelementptr i32, ptr %t3603, i32 0
  store i32 %t3601, ptr %t3604
  %t3605 = alloca ptr, i32 1
  %t3606 = getelementptr ptr, ptr %t3605, i32 0
  store ptr %t3604, ptr %t3606
  %t3607 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3600, ptr %t3602, ptr %t3605, ptr %t3607, i32 1, i32 0)
  br label %bb275
bb275:
  br label %L141
L20130:
  %t3608 = load i32, ptr %t54
  %t3609 = add i32 %t3608, 1
  store i32 %t3609, ptr %t54
  br label %bb277
bb277:
  %t3610 = load i32, ptr %t52
  %t3611 = load i32, ptr %t64
  %t3612 = load i32, ptr %t66
  %t3613 = load i32, ptr %t65
  %t3614 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t3615 = alloca i32, i32 3
  %t3616 = getelementptr i32, ptr %t3615, i32 0
  store i32 %t3611, ptr %t3616
  %t3617 = getelementptr i32, ptr %t3615, i32 1
  store i32 %t3612, ptr %t3617
  %t3618 = getelementptr i32, ptr %t3615, i32 2
  store i32 %t3613, ptr %t3618
  %t3619 = alloca ptr, i32 3
  %t3620 = getelementptr ptr, ptr %t3619, i32 0
  store ptr %t3616, ptr %t3620
  %t3621 = getelementptr ptr, ptr %t3619, i32 1
  store ptr %t3617, ptr %t3621
  %t3622 = getelementptr ptr, ptr %t3619, i32 2
  store ptr %t3618, ptr %t3622
  %t3623 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3610, ptr %t3614, ptr %t3619, ptr %t3623, i32 3, i32 0)
  br label %L141
L141:
  br label %bb279
bb279:
  store i32 14, ptr %t64
  %t3624 = load i32, ptr %t56
  %t3625 = icmp slt i32 %t3624, 0
  br i1 %t3625, label %L30140, label %arith_if_zero39
arith_if_zero39:
  %t3626 = icmp eq i32 %t3624, 0
  br i1 %t3626, label %L140, label %L30140
L140:
  br label %bb282
bb282:
  store i32 13, ptr %t62
  store i32 13, ptr %t65
  %t3627 = load i32, ptr %t57
  %t3628 = call i32 @col6forge_stream_rec_guard(i32 %t3627)
  %t3629 = load i32, ptr %t57
  call void @col6forge_write_direct_typed(i32 %t3629, i32 13, ptr null, ptr null, ptr null, i32 0)
  br label %bb285
bb285:
  %t3630 = load i32, ptr %t62
  store i32 %t3630, ptr %t66
  br label %L40140
L40140:
  %t3631 = load i32, ptr %t66
  %t3632 = sub i32 %t3631, 13
  %t3633 = icmp slt i32 %t3632, 0
  br i1 %t3633, label %L20140, label %arith_if_zero40
arith_if_zero40:
  %t3634 = icmp eq i32 %t3632, 0
  br i1 %t3634, label %L10140, label %L20140
L30140:
  %t3635 = load i32, ptr %t55
  %t3636 = add i32 %t3635, 1
  store i32 %t3636, ptr %t55
  br label %bb288
bb288:
  %t3637 = load i32, ptr %t52
  %t3638 = load i32, ptr %t64
  %t3639 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t3640 = alloca i32, i32 1
  %t3641 = getelementptr i32, ptr %t3640, i32 0
  store i32 %t3638, ptr %t3641
  %t3642 = alloca ptr, i32 1
  %t3643 = getelementptr ptr, ptr %t3642, i32 0
  store ptr %t3641, ptr %t3643
  %t3644 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3637, ptr %t3639, ptr %t3642, ptr %t3644, i32 1, i32 0)
  br label %bb289
bb289:
  %t3645 = load i32, ptr %t56
  %t3646 = icmp slt i32 %t3645, 0
  br i1 %t3646, label %L10140, label %arith_if_zero41
arith_if_zero41:
  %t3647 = icmp eq i32 %t3645, 0
  br i1 %t3647, label %L151, label %L20140
L10140:
  %t3648 = load i32, ptr %t53
  %t3649 = add i32 %t3648, 1
  store i32 %t3649, ptr %t53
  br label %bb291
bb291:
  %t3650 = load i32, ptr %t52
  %t3651 = load i32, ptr %t64
  %t3652 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t3653 = alloca i32, i32 1
  %t3654 = getelementptr i32, ptr %t3653, i32 0
  store i32 %t3651, ptr %t3654
  %t3655 = alloca ptr, i32 1
  %t3656 = getelementptr ptr, ptr %t3655, i32 0
  store ptr %t3654, ptr %t3656
  %t3657 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3650, ptr %t3652, ptr %t3655, ptr %t3657, i32 1, i32 0)
  br label %bb292
bb292:
  br label %L151
L20140:
  %t3658 = load i32, ptr %t54
  %t3659 = add i32 %t3658, 1
  store i32 %t3659, ptr %t54
  br label %bb294
bb294:
  %t3660 = load i32, ptr %t52
  %t3661 = load i32, ptr %t64
  %t3662 = load i32, ptr %t66
  %t3663 = load i32, ptr %t65
  %t3664 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t3665 = alloca i32, i32 3
  %t3666 = getelementptr i32, ptr %t3665, i32 0
  store i32 %t3661, ptr %t3666
  %t3667 = getelementptr i32, ptr %t3665, i32 1
  store i32 %t3662, ptr %t3667
  %t3668 = getelementptr i32, ptr %t3665, i32 2
  store i32 %t3663, ptr %t3668
  %t3669 = alloca ptr, i32 3
  %t3670 = getelementptr ptr, ptr %t3669, i32 0
  store ptr %t3666, ptr %t3670
  %t3671 = getelementptr ptr, ptr %t3669, i32 1
  store ptr %t3667, ptr %t3671
  %t3672 = getelementptr ptr, ptr %t3669, i32 2
  store ptr %t3668, ptr %t3672
  %t3673 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3660, ptr %t3664, ptr %t3669, ptr %t3673, i32 3, i32 0)
  br label %L151
L151:
  br label %bb296
bb296:
  store i32 15, ptr %t64
  %t3674 = load i32, ptr %t56
  %t3675 = icmp slt i32 %t3674, 0
  br i1 %t3675, label %L30150, label %arith_if_zero42
arith_if_zero42:
  %t3676 = icmp eq i32 %t3674, 0
  br i1 %t3676, label %L150, label %L30150
L150:
  br label %bb299
bb299:
  store i32 14, ptr %t62
  store i32 14, ptr %t65
  store i32 14, ptr %t70
  %t3677 = load i32, ptr %t57
  %t3678 = call i32 @col6forge_stream_rec_guard(i32 %t3677)
  %t3679 = load i32, ptr %t57
  %t3680 = load i32, ptr %t70
  call void @col6forge_write_direct_typed(i32 %t3679, i32 %t3680, ptr null, ptr null, ptr null, i32 0)
  br label %bb303
bb303:
  %t3681 = load i32, ptr %t62
  store i32 %t3681, ptr %t66
  br label %L40150
L40150:
  %t3682 = load i32, ptr %t66
  %t3683 = sub i32 %t3682, 14
  %t3684 = icmp slt i32 %t3683, 0
  br i1 %t3684, label %L20150, label %arith_if_zero43
arith_if_zero43:
  %t3685 = icmp eq i32 %t3683, 0
  br i1 %t3685, label %L10150, label %L20150
L30150:
  %t3686 = load i32, ptr %t55
  %t3687 = add i32 %t3686, 1
  store i32 %t3687, ptr %t55
  br label %bb306
bb306:
  %t3688 = load i32, ptr %t52
  %t3689 = load i32, ptr %t64
  %t3690 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t3691 = alloca i32, i32 1
  %t3692 = getelementptr i32, ptr %t3691, i32 0
  store i32 %t3689, ptr %t3692
  %t3693 = alloca ptr, i32 1
  %t3694 = getelementptr ptr, ptr %t3693, i32 0
  store ptr %t3692, ptr %t3694
  %t3695 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3688, ptr %t3690, ptr %t3693, ptr %t3695, i32 1, i32 0)
  br label %bb307
bb307:
  %t3696 = load i32, ptr %t56
  %t3697 = icmp slt i32 %t3696, 0
  br i1 %t3697, label %L10150, label %arith_if_zero44
arith_if_zero44:
  %t3698 = icmp eq i32 %t3696, 0
  br i1 %t3698, label %L161, label %L20150
L10150:
  %t3699 = load i32, ptr %t53
  %t3700 = add i32 %t3699, 1
  store i32 %t3700, ptr %t53
  br label %bb309
bb309:
  %t3701 = load i32, ptr %t52
  %t3702 = load i32, ptr %t64
  %t3703 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t3704 = alloca i32, i32 1
  %t3705 = getelementptr i32, ptr %t3704, i32 0
  store i32 %t3702, ptr %t3705
  %t3706 = alloca ptr, i32 1
  %t3707 = getelementptr ptr, ptr %t3706, i32 0
  store ptr %t3705, ptr %t3707
  %t3708 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3701, ptr %t3703, ptr %t3706, ptr %t3708, i32 1, i32 0)
  br label %bb310
bb310:
  br label %L161
L20150:
  %t3709 = load i32, ptr %t54
  %t3710 = add i32 %t3709, 1
  store i32 %t3710, ptr %t54
  br label %bb312
bb312:
  %t3711 = load i32, ptr %t52
  %t3712 = load i32, ptr %t64
  %t3713 = load i32, ptr %t66
  %t3714 = load i32, ptr %t65
  %t3715 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t3716 = alloca i32, i32 3
  %t3717 = getelementptr i32, ptr %t3716, i32 0
  store i32 %t3712, ptr %t3717
  %t3718 = getelementptr i32, ptr %t3716, i32 1
  store i32 %t3713, ptr %t3718
  %t3719 = getelementptr i32, ptr %t3716, i32 2
  store i32 %t3714, ptr %t3719
  %t3720 = alloca ptr, i32 3
  %t3721 = getelementptr ptr, ptr %t3720, i32 0
  store ptr %t3717, ptr %t3721
  %t3722 = getelementptr ptr, ptr %t3720, i32 1
  store ptr %t3718, ptr %t3722
  %t3723 = getelementptr ptr, ptr %t3720, i32 2
  store ptr %t3719, ptr %t3723
  %t3724 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3711, ptr %t3715, ptr %t3720, ptr %t3724, i32 3, i32 0)
  br label %L161
L161:
  br label %bb314
bb314:
  store i32 16, ptr %t64
  %t3725 = load i32, ptr %t56
  %t3726 = icmp slt i32 %t3725, 0
  br i1 %t3726, label %L30160, label %arith_if_zero45
arith_if_zero45:
  %t3727 = icmp eq i32 %t3725, 0
  br i1 %t3727, label %L160, label %L30160
L160:
  br label %bb317
bb317:
  store i32 13, ptr %t62
  store i32 13, ptr %t70
  br label %do_prelude46
do_prelude46:
  store i32 1, ptr %t69
  %t3728 = icmp sle i32 1, 100
  %t3729 = icmp ne i32 1, 0
  br i1 %t3729, label %do_trip_range49, label %do_trip_zero_step50
do_trip_zero_step50:
  %t3730 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t3730, i32 686, i32 7)
  %t3731 = getelementptr [6 x i8], ptr @str20, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t3731)
  call void @llvm.trap()
  unreachable
do_trip_range49:
  br i1 %t3728, label %do_trip_calc47, label %do_trip_empty48
do_trip_calc47:
  %t3732 = sub i32 100, 1
  %t3733 = add i32 %t3732, 1
  %t3734 = sdiv i32 %t3733, 1
  %t3735 = sext i32 %t3734 to i64
  br label %do_trip_done51
do_trip_empty48:
  br label %do_trip_done51
do_trip_done51:
  %t3736 = phi i64 [ %t3735, %do_trip_calc47 ], [ 0, %do_trip_empty48 ]
  br label %do_test52
do_test52:
  %t3737 = phi i64 [ 0, %do_trip_done51 ], [ %t3738, %do_inc53 ]
  %t3739 = icmp slt i64 %t3737, %t3736
  br i1 %t3739, label %bb320, label %bb324
bb320:
  %t3740 = load i32, ptr %t70
  %t3741 = add i32 %t3740, 2
  store i32 %t3741, ptr %t70
  %t3742 = load i32, ptr %t62
  %t3743 = add i32 %t3742, 2
  store i32 %t3743, ptr %t62
  %t3744 = load i32, ptr %t57
  %t3745 = call i32 @col6forge_stream_rec_guard(i32 %t3744)
  %t3746 = load i32, ptr %t57
  %t3747 = load i32, ptr %t70
  %t3748 = load i32, ptr %t58
  %t3749 = load i32, ptr %t59
  %t3750 = load i32, ptr %t60
  %t3751 = load i32, ptr %t61
  %t3752 = load i32, ptr %t62
  %t3753 = load i32, ptr %t63
  %t3754 = load i32, ptr %t35
  %t3755 = load i32, ptr %t36
  %t3756 = load i32, ptr %t37
  %t3757 = load i32, ptr %t38
  %t3758 = load i32, ptr %t39
  %t3759 = load i32, ptr %t40
  %t3760 = load i32, ptr %t41
  %t3761 = load i32, ptr %t42
  %t3762 = alloca ptr, i32 14
  %t3763 = getelementptr ptr, ptr %t3762, i32 0
  store ptr %t58, ptr %t3763
  %t3764 = getelementptr ptr, ptr %t3762, i32 1
  store ptr %t59, ptr %t3764
  %t3765 = getelementptr ptr, ptr %t3762, i32 2
  store ptr %t60, ptr %t3765
  %t3766 = getelementptr ptr, ptr %t3762, i32 3
  store ptr %t61, ptr %t3766
  %t3767 = getelementptr ptr, ptr %t3762, i32 4
  store ptr %t62, ptr %t3767
  %t3768 = getelementptr ptr, ptr %t3762, i32 5
  store ptr %t63, ptr %t3768
  %t3769 = getelementptr ptr, ptr %t3762, i32 6
  store ptr %t35, ptr %t3769
  %t3770 = getelementptr ptr, ptr %t3762, i32 7
  store ptr %t36, ptr %t3770
  %t3771 = getelementptr ptr, ptr %t3762, i32 8
  store ptr %t37, ptr %t3771
  %t3772 = getelementptr ptr, ptr %t3762, i32 9
  store ptr %t38, ptr %t3772
  %t3773 = getelementptr ptr, ptr %t3762, i32 10
  store ptr %t39, ptr %t3773
  %t3774 = getelementptr ptr, ptr %t3762, i32 11
  store ptr %t40, ptr %t3774
  %t3775 = getelementptr ptr, ptr %t3762, i32 12
  store ptr %t41, ptr %t3775
  %t3776 = getelementptr ptr, ptr %t3762, i32 13
  store ptr %t42, ptr %t3776
  %t3777 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t3778 = alloca i32, i32 14
  %t3779 = getelementptr i32, ptr %t3778, i32 0
  store i32 0, ptr %t3779
  %t3780 = getelementptr i32, ptr %t3778, i32 1
  store i32 0, ptr %t3780
  %t3781 = getelementptr i32, ptr %t3778, i32 2
  store i32 0, ptr %t3781
  %t3782 = getelementptr i32, ptr %t3778, i32 3
  store i32 0, ptr %t3782
  %t3783 = getelementptr i32, ptr %t3778, i32 4
  store i32 0, ptr %t3783
  %t3784 = getelementptr i32, ptr %t3778, i32 5
  store i32 0, ptr %t3784
  %t3785 = getelementptr i32, ptr %t3778, i32 6
  store i32 0, ptr %t3785
  %t3786 = getelementptr i32, ptr %t3778, i32 7
  store i32 0, ptr %t3786
  %t3787 = getelementptr i32, ptr %t3778, i32 8
  store i32 0, ptr %t3787
  %t3788 = getelementptr i32, ptr %t3778, i32 9
  store i32 0, ptr %t3788
  %t3789 = getelementptr i32, ptr %t3778, i32 10
  store i32 0, ptr %t3789
  %t3790 = getelementptr i32, ptr %t3778, i32 11
  store i32 0, ptr %t3790
  %t3791 = getelementptr i32, ptr %t3778, i32 12
  store i32 0, ptr %t3791
  %t3792 = getelementptr i32, ptr %t3778, i32 13
  store i32 0, ptr %t3792
  call void @col6forge_write_direct_typed(i32 %t3746, i32 %t3747, ptr %t3762, ptr %t3777, ptr %t3778, i32 14)
  br label %L4132
L4132:
  br label %do_inc53
do_inc53:
  %t3793 = load i32, ptr %t69
  %t3794 = add i32 %t3793, 1
  store i32 %t3794, ptr %t69
  %t3738 = add i64 %t3737, 1
  br label %do_test52
bb324:
  store i32 100, ptr %t65
  %t3795 = load i32, ptr %t70
  %t3796 = sub i32 %t3795, 113
  store i32 %t3796, ptr %t66
  br label %L40160
L40160:
  %t3797 = load i32, ptr %t66
  %t3798 = sub i32 %t3797, 100
  %t3799 = icmp slt i32 %t3798, 0
  br i1 %t3799, label %L20160, label %arith_if_zero54
arith_if_zero54:
  %t3800 = icmp eq i32 %t3798, 0
  br i1 %t3800, label %L10160, label %L20160
L30160:
  %t3801 = load i32, ptr %t55
  %t3802 = add i32 %t3801, 1
  store i32 %t3802, ptr %t55
  br label %bb328
bb328:
  %t3803 = load i32, ptr %t52
  %t3804 = load i32, ptr %t64
  %t3805 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t3806 = alloca i32, i32 1
  %t3807 = getelementptr i32, ptr %t3806, i32 0
  store i32 %t3804, ptr %t3807
  %t3808 = alloca ptr, i32 1
  %t3809 = getelementptr ptr, ptr %t3808, i32 0
  store ptr %t3807, ptr %t3809
  %t3810 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3803, ptr %t3805, ptr %t3808, ptr %t3810, i32 1, i32 0)
  br label %bb329
bb329:
  %t3811 = load i32, ptr %t56
  %t3812 = icmp slt i32 %t3811, 0
  br i1 %t3812, label %L10160, label %arith_if_zero55
arith_if_zero55:
  %t3813 = icmp eq i32 %t3811, 0
  br i1 %t3813, label %L171, label %L20160
L10160:
  %t3814 = load i32, ptr %t53
  %t3815 = add i32 %t3814, 1
  store i32 %t3815, ptr %t53
  br label %bb331
bb331:
  %t3816 = load i32, ptr %t52
  %t3817 = load i32, ptr %t64
  %t3818 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t3819 = alloca i32, i32 1
  %t3820 = getelementptr i32, ptr %t3819, i32 0
  store i32 %t3817, ptr %t3820
  %t3821 = alloca ptr, i32 1
  %t3822 = getelementptr ptr, ptr %t3821, i32 0
  store ptr %t3820, ptr %t3822
  %t3823 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3816, ptr %t3818, ptr %t3821, ptr %t3823, i32 1, i32 0)
  br label %bb332
bb332:
  br label %L171
L20160:
  %t3824 = load i32, ptr %t54
  %t3825 = add i32 %t3824, 1
  store i32 %t3825, ptr %t54
  br label %bb334
bb334:
  %t3826 = load i32, ptr %t52
  %t3827 = load i32, ptr %t64
  %t3828 = load i32, ptr %t66
  %t3829 = load i32, ptr %t65
  %t3830 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t3831 = alloca i32, i32 3
  %t3832 = getelementptr i32, ptr %t3831, i32 0
  store i32 %t3827, ptr %t3832
  %t3833 = getelementptr i32, ptr %t3831, i32 1
  store i32 %t3828, ptr %t3833
  %t3834 = getelementptr i32, ptr %t3831, i32 2
  store i32 %t3829, ptr %t3834
  %t3835 = alloca ptr, i32 3
  %t3836 = getelementptr ptr, ptr %t3835, i32 0
  store ptr %t3832, ptr %t3836
  %t3837 = getelementptr ptr, ptr %t3835, i32 1
  store ptr %t3833, ptr %t3837
  %t3838 = getelementptr ptr, ptr %t3835, i32 2
  store ptr %t3834, ptr %t3838
  %t3839 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3826, ptr %t3830, ptr %t3835, ptr %t3839, i32 3, i32 0)
  br label %L171
L171:
  br label %bb336
bb336:
  store i32 17, ptr %t64
  %t3840 = load i32, ptr %t56
  %t3841 = icmp slt i32 %t3840, 0
  br i1 %t3841, label %L30170, label %arith_if_zero56
arith_if_zero56:
  %t3842 = icmp eq i32 %t3840, 0
  br i1 %t3842, label %L170, label %L30170
L170:
  br label %bb339
bb339:
  store i32 216, ptr %t62
  store i32 216, ptr %t70
  store i32 0, ptr %t66
  br label %do_prelude57
do_prelude57:
  store i32 1, ptr %t69
  %t3843 = icmp sle i32 1, 100
  %t3844 = icmp ne i32 1, 0
  br i1 %t3844, label %do_trip_range60, label %do_trip_zero_step61
do_trip_zero_step61:
  %t3845 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t3845, i32 720, i32 7)
  %t3846 = getelementptr [6 x i8], ptr @str20, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t3846)
  call void @llvm.trap()
  unreachable
do_trip_range60:
  br i1 %t3843, label %do_trip_calc58, label %do_trip_empty59
do_trip_calc58:
  %t3847 = sub i32 100, 1
  %t3848 = add i32 %t3847, 1
  %t3849 = sdiv i32 %t3848, 1
  %t3850 = sext i32 %t3849 to i64
  br label %do_trip_done62
do_trip_empty59:
  br label %do_trip_done62
do_trip_done62:
  %t3851 = phi i64 [ %t3850, %do_trip_calc58 ], [ 0, %do_trip_empty59 ]
  br label %do_test63
do_test63:
  %t3852 = phi i64 [ 0, %do_trip_done62 ], [ %t3853, %do_inc64 ]
  %t3854 = icmp slt i64 %t3852, %t3851
  br i1 %t3854, label %bb343, label %bb348
bb343:
  %t3855 = load i32, ptr %t70
  %t3856 = sub i32 %t3855, 2
  store i32 %t3856, ptr %t70
  %t3857 = load i32, ptr %t62
  %t3858 = sub i32 %t3857, 2
  store i32 %t3858, ptr %t62
  %t3859 = load i32, ptr %t57
  %t3860 = call i32 @col6forge_stream_rec_guard(i32 %t3859)
  %t3861 = load i32, ptr %t57
  %t3862 = load i32, ptr %t70
  %t3863 = load i32, ptr %t58
  %t3864 = load i32, ptr %t59
  %t3865 = load i32, ptr %t60
  %t3866 = load i32, ptr %t61
  %t3867 = load i32, ptr %t62
  %t3868 = load i32, ptr %t63
  %t3869 = load i32, ptr %t35
  %t3870 = load i32, ptr %t36
  %t3871 = load i32, ptr %t37
  %t3872 = load i32, ptr %t38
  %t3873 = load i32, ptr %t39
  %t3874 = load i32, ptr %t40
  %t3875 = load i32, ptr %t41
  %t3876 = load i32, ptr %t42
  %t3877 = alloca ptr, i32 14
  %t3878 = getelementptr ptr, ptr %t3877, i32 0
  store ptr %t58, ptr %t3878
  %t3879 = getelementptr ptr, ptr %t3877, i32 1
  store ptr %t59, ptr %t3879
  %t3880 = getelementptr ptr, ptr %t3877, i32 2
  store ptr %t60, ptr %t3880
  %t3881 = getelementptr ptr, ptr %t3877, i32 3
  store ptr %t61, ptr %t3881
  %t3882 = getelementptr ptr, ptr %t3877, i32 4
  store ptr %t62, ptr %t3882
  %t3883 = getelementptr ptr, ptr %t3877, i32 5
  store ptr %t63, ptr %t3883
  %t3884 = getelementptr ptr, ptr %t3877, i32 6
  store ptr %t35, ptr %t3884
  %t3885 = getelementptr ptr, ptr %t3877, i32 7
  store ptr %t36, ptr %t3885
  %t3886 = getelementptr ptr, ptr %t3877, i32 8
  store ptr %t37, ptr %t3886
  %t3887 = getelementptr ptr, ptr %t3877, i32 9
  store ptr %t38, ptr %t3887
  %t3888 = getelementptr ptr, ptr %t3877, i32 10
  store ptr %t39, ptr %t3888
  %t3889 = getelementptr ptr, ptr %t3877, i32 11
  store ptr %t40, ptr %t3889
  %t3890 = getelementptr ptr, ptr %t3877, i32 12
  store ptr %t41, ptr %t3890
  %t3891 = getelementptr ptr, ptr %t3877, i32 13
  store ptr %t42, ptr %t3891
  %t3892 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t3893 = alloca i32, i32 14
  %t3894 = getelementptr i32, ptr %t3893, i32 0
  store i32 0, ptr %t3894
  %t3895 = getelementptr i32, ptr %t3893, i32 1
  store i32 0, ptr %t3895
  %t3896 = getelementptr i32, ptr %t3893, i32 2
  store i32 0, ptr %t3896
  %t3897 = getelementptr i32, ptr %t3893, i32 3
  store i32 0, ptr %t3897
  %t3898 = getelementptr i32, ptr %t3893, i32 4
  store i32 0, ptr %t3898
  %t3899 = getelementptr i32, ptr %t3893, i32 5
  store i32 0, ptr %t3899
  %t3900 = getelementptr i32, ptr %t3893, i32 6
  store i32 0, ptr %t3900
  %t3901 = getelementptr i32, ptr %t3893, i32 7
  store i32 0, ptr %t3901
  %t3902 = getelementptr i32, ptr %t3893, i32 8
  store i32 0, ptr %t3902
  %t3903 = getelementptr i32, ptr %t3893, i32 9
  store i32 0, ptr %t3903
  %t3904 = getelementptr i32, ptr %t3893, i32 10
  store i32 0, ptr %t3904
  %t3905 = getelementptr i32, ptr %t3893, i32 11
  store i32 0, ptr %t3905
  %t3906 = getelementptr i32, ptr %t3893, i32 12
  store i32 0, ptr %t3906
  %t3907 = getelementptr i32, ptr %t3893, i32 13
  store i32 0, ptr %t3907
  call void @col6forge_write_direct_typed(i32 %t3861, i32 %t3862, ptr %t3877, ptr %t3892, ptr %t3893, i32 14)
  br label %bb346
bb346:
  %t3908 = load i32, ptr %t66
  %t3909 = add i32 %t3908, 1
  store i32 %t3909, ptr %t66
  br label %L4133
L4133:
  br label %do_inc64
do_inc64:
  %t3910 = load i32, ptr %t69
  %t3911 = add i32 %t3910, 1
  store i32 %t3911, ptr %t69
  %t3853 = add i64 %t3852, 1
  br label %do_test63
bb348:
  store i32 100, ptr %t65
  br label %L40170
L40170:
  %t3912 = load i32, ptr %t66
  %t3913 = sub i32 %t3912, 100
  %t3914 = icmp slt i32 %t3913, 0
  br i1 %t3914, label %L20170, label %arith_if_zero65
arith_if_zero65:
  %t3915 = icmp eq i32 %t3913, 0
  br i1 %t3915, label %L10170, label %L20170
L30170:
  %t3916 = load i32, ptr %t55
  %t3917 = add i32 %t3916, 1
  store i32 %t3917, ptr %t55
  br label %bb351
bb351:
  %t3918 = load i32, ptr %t52
  %t3919 = load i32, ptr %t64
  %t3920 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t3921 = alloca i32, i32 1
  %t3922 = getelementptr i32, ptr %t3921, i32 0
  store i32 %t3919, ptr %t3922
  %t3923 = alloca ptr, i32 1
  %t3924 = getelementptr ptr, ptr %t3923, i32 0
  store ptr %t3922, ptr %t3924
  %t3925 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3918, ptr %t3920, ptr %t3923, ptr %t3925, i32 1, i32 0)
  br label %bb352
bb352:
  %t3926 = load i32, ptr %t56
  %t3927 = icmp slt i32 %t3926, 0
  br i1 %t3927, label %L10170, label %arith_if_zero66
arith_if_zero66:
  %t3928 = icmp eq i32 %t3926, 0
  br i1 %t3928, label %L181, label %L20170
L10170:
  %t3929 = load i32, ptr %t53
  %t3930 = add i32 %t3929, 1
  store i32 %t3930, ptr %t53
  br label %bb354
bb354:
  %t3931 = load i32, ptr %t52
  %t3932 = load i32, ptr %t64
  %t3933 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t3934 = alloca i32, i32 1
  %t3935 = getelementptr i32, ptr %t3934, i32 0
  store i32 %t3932, ptr %t3935
  %t3936 = alloca ptr, i32 1
  %t3937 = getelementptr ptr, ptr %t3936, i32 0
  store ptr %t3935, ptr %t3937
  %t3938 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3931, ptr %t3933, ptr %t3936, ptr %t3938, i32 1, i32 0)
  br label %bb355
bb355:
  br label %L181
L20170:
  %t3939 = load i32, ptr %t54
  %t3940 = add i32 %t3939, 1
  store i32 %t3940, ptr %t54
  br label %bb357
bb357:
  %t3941 = load i32, ptr %t52
  %t3942 = load i32, ptr %t64
  %t3943 = load i32, ptr %t66
  %t3944 = load i32, ptr %t65
  %t3945 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t3946 = alloca i32, i32 3
  %t3947 = getelementptr i32, ptr %t3946, i32 0
  store i32 %t3942, ptr %t3947
  %t3948 = getelementptr i32, ptr %t3946, i32 1
  store i32 %t3943, ptr %t3948
  %t3949 = getelementptr i32, ptr %t3946, i32 2
  store i32 %t3944, ptr %t3949
  %t3950 = alloca ptr, i32 3
  %t3951 = getelementptr ptr, ptr %t3950, i32 0
  store ptr %t3947, ptr %t3951
  %t3952 = getelementptr ptr, ptr %t3950, i32 1
  store ptr %t3948, ptr %t3952
  %t3953 = getelementptr ptr, ptr %t3950, i32 2
  store ptr %t3949, ptr %t3953
  %t3954 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3941, ptr %t3945, ptr %t3950, ptr %t3954, i32 3, i32 0)
  br label %L181
L181:
  br label %bb359
bb359:
  store i32 18, ptr %t64
  %t3955 = load i32, ptr %t56
  %t3956 = icmp slt i32 %t3955, 0
  br i1 %t3956, label %L30180, label %arith_if_zero67
arith_if_zero67:
  %t3957 = icmp eq i32 %t3955, 0
  br i1 %t3957, label %L180, label %L30180
L180:
  br label %bb362
bb362:
  store i32 0, ptr %t71
  store i32 0, ptr %t72
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t3958 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t3958, i32 764, i32 7)
  %t3959 = load i32, ptr %t57
  %t3960 = alloca ptr, i32 14
  %t3961 = getelementptr ptr, ptr %t3960, i32 0
  store ptr %t58, ptr %t3961
  %t3962 = getelementptr ptr, ptr %t3960, i32 1
  store ptr %t59, ptr %t3962
  %t3963 = getelementptr ptr, ptr %t3960, i32 2
  store ptr %t60, ptr %t3963
  %t3964 = getelementptr ptr, ptr %t3960, i32 3
  store ptr %t61, ptr %t3964
  %t3965 = getelementptr ptr, ptr %t3960, i32 4
  store ptr %t62, ptr %t3965
  %t3966 = getelementptr ptr, ptr %t3960, i32 5
  store ptr %t63, ptr %t3966
  %t3967 = getelementptr ptr, ptr %t3960, i32 6
  store ptr %t73, ptr %t3967
  %t3968 = getelementptr ptr, ptr %t3960, i32 7
  store ptr %t71, ptr %t3968
  %t3969 = getelementptr ptr, ptr %t3960, i32 8
  store ptr %t74, ptr %t3969
  %t3970 = getelementptr ptr, ptr %t3960, i32 9
  store ptr %t75, ptr %t3970
  %t3971 = getelementptr ptr, ptr %t3960, i32 10
  store ptr %t76, ptr %t3971
  %t3972 = getelementptr ptr, ptr %t3960, i32 11
  store ptr %t77, ptr %t3972
  %t3973 = getelementptr ptr, ptr %t3960, i32 12
  store ptr %t78, ptr %t3973
  %t3974 = getelementptr ptr, ptr %t3960, i32 13
  store ptr %t72, ptr %t3974
  %t3975 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t3976 = alloca i32, i32 14
  %t3977 = getelementptr i32, ptr %t3976, i32 0
  store i32 0, ptr %t3977
  %t3978 = getelementptr i32, ptr %t3976, i32 1
  store i32 0, ptr %t3978
  %t3979 = getelementptr i32, ptr %t3976, i32 2
  store i32 0, ptr %t3979
  %t3980 = getelementptr i32, ptr %t3976, i32 3
  store i32 0, ptr %t3980
  %t3981 = getelementptr i32, ptr %t3976, i32 4
  store i32 0, ptr %t3981
  %t3982 = getelementptr i32, ptr %t3976, i32 5
  store i32 0, ptr %t3982
  %t3983 = getelementptr i32, ptr %t3976, i32 6
  store i32 0, ptr %t3983
  %t3984 = getelementptr i32, ptr %t3976, i32 7
  store i32 0, ptr %t3984
  %t3985 = getelementptr i32, ptr %t3976, i32 8
  store i32 0, ptr %t3985
  %t3986 = getelementptr i32, ptr %t3976, i32 9
  store i32 0, ptr %t3986
  %t3987 = getelementptr i32, ptr %t3976, i32 10
  store i32 0, ptr %t3987
  %t3988 = getelementptr i32, ptr %t3976, i32 11
  store i32 0, ptr %t3988
  %t3989 = getelementptr i32, ptr %t3976, i32 12
  store i32 0, ptr %t3989
  %t3990 = getelementptr i32, ptr %t3976, i32 13
  store i32 0, ptr %t3990
  call i32 @col6forge_read_direct_typed(i32 %t3959, i32 01, ptr %t3960, ptr %t3975, ptr %t3976, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb367
bb367:
  %t3991 = load i32, ptr %t62
  %t3992 = icmp eq i32 %t3991, 01
  br i1 %t3992, label %if_then68, label %bb368
if_then68:
  %t3993 = load i32, ptr %t66
  %t3994 = mul i32 %t3993, 2
  store i32 %t3994, ptr %t66
  br label %bb368
bb368:
  %t3995 = load i32, ptr %t71
  %t3996 = sub i32 0, 11
  %t3997 = icmp eq i32 %t3995, %t3996
  br i1 %t3997, label %if_then69, label %bb369
if_then69:
  %t3998 = load i32, ptr %t66
  %t3999 = mul i32 %t3998, 3
  store i32 %t3999, ptr %t66
  br label %bb369
bb369:
  %t4000 = load i32, ptr %t72
  %t4001 = icmp eq i32 %t4000, 32767
  br i1 %t4001, label %if_then70, label %L40180
if_then70:
  %t4002 = load i32, ptr %t66
  %t4003 = mul i32 %t4002, 5
  store i32 %t4003, ptr %t66
  br label %L40180
L40180:
  %t4004 = load i32, ptr %t66
  %t4005 = sub i32 %t4004, 30
  %t4006 = icmp slt i32 %t4005, 0
  br i1 %t4006, label %L20180, label %arith_if_zero71
arith_if_zero71:
  %t4007 = icmp eq i32 %t4005, 0
  br i1 %t4007, label %L10180, label %L20180
L30180:
  %t4008 = load i32, ptr %t55
  %t4009 = add i32 %t4008, 1
  store i32 %t4009, ptr %t55
  br label %bb372
bb372:
  %t4010 = load i32, ptr %t52
  %t4011 = load i32, ptr %t64
  %t4012 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t4013 = alloca i32, i32 1
  %t4014 = getelementptr i32, ptr %t4013, i32 0
  store i32 %t4011, ptr %t4014
  %t4015 = alloca ptr, i32 1
  %t4016 = getelementptr ptr, ptr %t4015, i32 0
  store ptr %t4014, ptr %t4016
  %t4017 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4010, ptr %t4012, ptr %t4015, ptr %t4017, i32 1, i32 0)
  br label %bb373
bb373:
  %t4018 = load i32, ptr %t56
  %t4019 = icmp slt i32 %t4018, 0
  br i1 %t4019, label %L10180, label %arith_if_zero72
arith_if_zero72:
  %t4020 = icmp eq i32 %t4018, 0
  br i1 %t4020, label %L191, label %L20180
L10180:
  %t4021 = load i32, ptr %t53
  %t4022 = add i32 %t4021, 1
  store i32 %t4022, ptr %t53
  br label %bb375
bb375:
  %t4023 = load i32, ptr %t52
  %t4024 = load i32, ptr %t64
  %t4025 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t4026 = alloca i32, i32 1
  %t4027 = getelementptr i32, ptr %t4026, i32 0
  store i32 %t4024, ptr %t4027
  %t4028 = alloca ptr, i32 1
  %t4029 = getelementptr ptr, ptr %t4028, i32 0
  store ptr %t4027, ptr %t4029
  %t4030 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4023, ptr %t4025, ptr %t4028, ptr %t4030, i32 1, i32 0)
  br label %bb376
bb376:
  br label %L191
L20180:
  %t4031 = load i32, ptr %t54
  %t4032 = add i32 %t4031, 1
  store i32 %t4032, ptr %t54
  br label %bb378
bb378:
  %t4033 = load i32, ptr %t52
  %t4034 = load i32, ptr %t64
  %t4035 = load i32, ptr %t66
  %t4036 = load i32, ptr %t65
  %t4037 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t4038 = alloca i32, i32 3
  %t4039 = getelementptr i32, ptr %t4038, i32 0
  store i32 %t4034, ptr %t4039
  %t4040 = getelementptr i32, ptr %t4038, i32 1
  store i32 %t4035, ptr %t4040
  %t4041 = getelementptr i32, ptr %t4038, i32 2
  store i32 %t4036, ptr %t4041
  %t4042 = alloca ptr, i32 3
  %t4043 = getelementptr ptr, ptr %t4042, i32 0
  store ptr %t4039, ptr %t4043
  %t4044 = getelementptr ptr, ptr %t4042, i32 1
  store ptr %t4040, ptr %t4044
  %t4045 = getelementptr ptr, ptr %t4042, i32 2
  store ptr %t4041, ptr %t4045
  %t4046 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4033, ptr %t4037, ptr %t4042, ptr %t4046, i32 3, i32 0)
  br label %L191
L191:
  br label %bb380
bb380:
  store i32 19, ptr %t64
  %t4047 = load i32, ptr %t56
  %t4048 = icmp slt i32 %t4047, 0
  br i1 %t4048, label %L30190, label %arith_if_zero73
arith_if_zero73:
  %t4049 = icmp eq i32 %t4047, 0
  br i1 %t4049, label %L190, label %L30190
L190:
  br label %bb383
bb383:
  store float 0.0, ptr %t79
  store float 0.0, ptr %t80
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t4050 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t4050, i32 794, i32 7)
  %t4051 = load i32, ptr %t57
  %t4052 = alloca ptr, i32 14
  %t4053 = getelementptr ptr, ptr %t4052, i32 0
  store ptr %t58, ptr %t4053
  %t4054 = getelementptr ptr, ptr %t4052, i32 1
  store ptr %t59, ptr %t4054
  %t4055 = getelementptr ptr, ptr %t4052, i32 2
  store ptr %t60, ptr %t4055
  %t4056 = getelementptr ptr, ptr %t4052, i32 3
  store ptr %t61, ptr %t4056
  %t4057 = getelementptr ptr, ptr %t4052, i32 4
  store ptr %t62, ptr %t4057
  %t4058 = getelementptr ptr, ptr %t4052, i32 5
  store ptr %t63, ptr %t4058
  %t4059 = getelementptr ptr, ptr %t4052, i32 6
  store ptr %t81, ptr %t4059
  %t4060 = getelementptr ptr, ptr %t4052, i32 7
  store ptr %t79, ptr %t4060
  %t4061 = getelementptr ptr, ptr %t4052, i32 8
  store ptr %t80, ptr %t4061
  %t4062 = getelementptr ptr, ptr %t4052, i32 9
  store ptr %t82, ptr %t4062
  %t4063 = getelementptr ptr, ptr %t4052, i32 10
  store ptr %t83, ptr %t4063
  %t4064 = getelementptr ptr, ptr %t4052, i32 11
  store ptr %t84, ptr %t4064
  %t4065 = getelementptr ptr, ptr %t4052, i32 12
  store ptr %t85, ptr %t4065
  %t4066 = getelementptr ptr, ptr %t4052, i32 13
  store ptr %t86, ptr %t4066
  %t4067 = getelementptr [15 x i8], ptr @str16, i32 0, i32 0
  %t4068 = alloca i32, i32 14
  %t4069 = getelementptr i32, ptr %t4068, i32 0
  store i32 0, ptr %t4069
  %t4070 = getelementptr i32, ptr %t4068, i32 1
  store i32 0, ptr %t4070
  %t4071 = getelementptr i32, ptr %t4068, i32 2
  store i32 0, ptr %t4071
  %t4072 = getelementptr i32, ptr %t4068, i32 3
  store i32 0, ptr %t4072
  %t4073 = getelementptr i32, ptr %t4068, i32 4
  store i32 0, ptr %t4073
  %t4074 = getelementptr i32, ptr %t4068, i32 5
  store i32 0, ptr %t4074
  %t4075 = getelementptr i32, ptr %t4068, i32 6
  store i32 0, ptr %t4075
  %t4076 = getelementptr i32, ptr %t4068, i32 7
  store i32 0, ptr %t4076
  %t4077 = getelementptr i32, ptr %t4068, i32 8
  store i32 0, ptr %t4077
  %t4078 = getelementptr i32, ptr %t4068, i32 9
  store i32 0, ptr %t4078
  %t4079 = getelementptr i32, ptr %t4068, i32 10
  store i32 0, ptr %t4079
  %t4080 = getelementptr i32, ptr %t4068, i32 11
  store i32 0, ptr %t4080
  %t4081 = getelementptr i32, ptr %t4068, i32 12
  store i32 0, ptr %t4081
  %t4082 = getelementptr i32, ptr %t4068, i32 13
  store i32 0, ptr %t4082
  call i32 @col6forge_read_direct_typed(i32 %t4051, i32 02, ptr %t4052, ptr %t4067, ptr %t4068, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb388
bb388:
  %t4083 = load i32, ptr %t62
  %t4084 = icmp eq i32 %t4083, 02
  br i1 %t4084, label %if_then74, label %bb389
if_then74:
  %t4085 = load i32, ptr %t66
  %t4086 = mul i32 %t4085, 2
  store i32 %t4086, ptr %t66
  br label %bb389
bb389:
  %t4087 = load float, ptr %t79
  %t4088 = fsub float 0.0, 1.1e1
  %t4089 = fcmp oeq float %t4087, %t4088
  br i1 %t4089, label %if_then75, label %bb390
if_then75:
  %t4090 = load i32, ptr %t66
  %t4091 = mul i32 %t4090, 3
  store i32 %t4091, ptr %t66
  br label %bb390
bb390:
  %t4092 = load float, ptr %t80
  %t4093 = fcmp oeq float %t4092, 7.769999980926514e0
  br i1 %t4093, label %if_then76, label %L40190
if_then76:
  %t4094 = load i32, ptr %t66
  %t4095 = mul i32 %t4094, 5
  store i32 %t4095, ptr %t66
  br label %L40190
L40190:
  %t4096 = load i32, ptr %t66
  %t4097 = sub i32 %t4096, 30
  %t4098 = icmp slt i32 %t4097, 0
  br i1 %t4098, label %L20190, label %arith_if_zero77
arith_if_zero77:
  %t4099 = icmp eq i32 %t4097, 0
  br i1 %t4099, label %L10190, label %L20190
L30190:
  %t4100 = load i32, ptr %t55
  %t4101 = add i32 %t4100, 1
  store i32 %t4101, ptr %t55
  br label %bb393
bb393:
  %t4102 = load i32, ptr %t52
  %t4103 = load i32, ptr %t64
  %t4104 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t4105 = alloca i32, i32 1
  %t4106 = getelementptr i32, ptr %t4105, i32 0
  store i32 %t4103, ptr %t4106
  %t4107 = alloca ptr, i32 1
  %t4108 = getelementptr ptr, ptr %t4107, i32 0
  store ptr %t4106, ptr %t4108
  %t4109 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4102, ptr %t4104, ptr %t4107, ptr %t4109, i32 1, i32 0)
  br label %bb394
bb394:
  %t4110 = load i32, ptr %t56
  %t4111 = icmp slt i32 %t4110, 0
  br i1 %t4111, label %L10190, label %arith_if_zero78
arith_if_zero78:
  %t4112 = icmp eq i32 %t4110, 0
  br i1 %t4112, label %L201, label %L20190
L10190:
  %t4113 = load i32, ptr %t53
  %t4114 = add i32 %t4113, 1
  store i32 %t4114, ptr %t53
  br label %bb396
bb396:
  %t4115 = load i32, ptr %t52
  %t4116 = load i32, ptr %t64
  %t4117 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t4118 = alloca i32, i32 1
  %t4119 = getelementptr i32, ptr %t4118, i32 0
  store i32 %t4116, ptr %t4119
  %t4120 = alloca ptr, i32 1
  %t4121 = getelementptr ptr, ptr %t4120, i32 0
  store ptr %t4119, ptr %t4121
  %t4122 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4115, ptr %t4117, ptr %t4120, ptr %t4122, i32 1, i32 0)
  br label %bb397
bb397:
  br label %L201
L20190:
  %t4123 = load i32, ptr %t54
  %t4124 = add i32 %t4123, 1
  store i32 %t4124, ptr %t54
  br label %bb399
bb399:
  %t4125 = load i32, ptr %t52
  %t4126 = load i32, ptr %t64
  %t4127 = load i32, ptr %t66
  %t4128 = load i32, ptr %t65
  %t4129 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t4130 = alloca i32, i32 3
  %t4131 = getelementptr i32, ptr %t4130, i32 0
  store i32 %t4126, ptr %t4131
  %t4132 = getelementptr i32, ptr %t4130, i32 1
  store i32 %t4127, ptr %t4132
  %t4133 = getelementptr i32, ptr %t4130, i32 2
  store i32 %t4128, ptr %t4133
  %t4134 = alloca ptr, i32 3
  %t4135 = getelementptr ptr, ptr %t4134, i32 0
  store ptr %t4131, ptr %t4135
  %t4136 = getelementptr ptr, ptr %t4134, i32 1
  store ptr %t4132, ptr %t4136
  %t4137 = getelementptr ptr, ptr %t4134, i32 2
  store ptr %t4133, ptr %t4137
  %t4138 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4125, ptr %t4129, ptr %t4134, ptr %t4138, i32 3, i32 0)
  br label %L201
L201:
  br label %bb401
bb401:
  store i32 20, ptr %t64
  %t4139 = load i32, ptr %t56
  %t4140 = icmp slt i32 %t4139, 0
  br i1 %t4140, label %L30200, label %arith_if_zero79
arith_if_zero79:
  %t4141 = icmp eq i32 %t4139, 0
  br i1 %t4141, label %L200, label %L30200
L200:
  br label %bb404
bb404:
  %t4142 = zext i1 0 to i32
  store i32 %t4142, ptr %t5
  %t4143 = zext i1 1 to i32
  store i32 %t4143, ptr %t19
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t4144 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t4144, i32 824, i32 7)
  %t4145 = load i32, ptr %t57
  %t4146 = alloca ptr, i32 14
  %t4147 = getelementptr ptr, ptr %t4146, i32 0
  store ptr %t58, ptr %t4147
  %t4148 = getelementptr ptr, ptr %t4146, i32 1
  store ptr %t59, ptr %t4148
  %t4149 = getelementptr ptr, ptr %t4146, i32 2
  store ptr %t60, ptr %t4149
  %t4150 = getelementptr ptr, ptr %t4146, i32 3
  store ptr %t61, ptr %t4150
  %t4151 = getelementptr ptr, ptr %t4146, i32 4
  store ptr %t62, ptr %t4151
  %t4152 = getelementptr ptr, ptr %t4146, i32 5
  store ptr %t63, ptr %t4152
  %t4153 = getelementptr ptr, ptr %t4146, i32 6
  store ptr %t5, ptr %t4153
  %t4154 = getelementptr ptr, ptr %t4146, i32 7
  store ptr %t6, ptr %t4154
  %t4155 = getelementptr ptr, ptr %t4146, i32 8
  store ptr %t12, ptr %t4155
  %t4156 = getelementptr ptr, ptr %t4146, i32 9
  store ptr %t13, ptr %t4156
  %t4157 = getelementptr ptr, ptr %t4146, i32 10
  store ptr %t18, ptr %t4157
  %t4158 = getelementptr ptr, ptr %t4146, i32 11
  store ptr %t19, ptr %t4158
  %t4159 = getelementptr ptr, ptr %t4146, i32 12
  store ptr %t20, ptr %t4159
  %t4160 = getelementptr ptr, ptr %t4146, i32 13
  store ptr %t21, ptr %t4160
  %t4161 = getelementptr [15 x i8], ptr @str17, i32 0, i32 0
  %t4162 = alloca i32, i32 14
  %t4163 = getelementptr i32, ptr %t4162, i32 0
  store i32 0, ptr %t4163
  %t4164 = getelementptr i32, ptr %t4162, i32 1
  store i32 0, ptr %t4164
  %t4165 = getelementptr i32, ptr %t4162, i32 2
  store i32 0, ptr %t4165
  %t4166 = getelementptr i32, ptr %t4162, i32 3
  store i32 0, ptr %t4166
  %t4167 = getelementptr i32, ptr %t4162, i32 4
  store i32 0, ptr %t4167
  %t4168 = getelementptr i32, ptr %t4162, i32 5
  store i32 0, ptr %t4168
  %t4169 = getelementptr i32, ptr %t4162, i32 6
  store i32 0, ptr %t4169
  %t4170 = getelementptr i32, ptr %t4162, i32 7
  store i32 0, ptr %t4170
  %t4171 = getelementptr i32, ptr %t4162, i32 8
  store i32 0, ptr %t4171
  %t4172 = getelementptr i32, ptr %t4162, i32 9
  store i32 0, ptr %t4172
  %t4173 = getelementptr i32, ptr %t4162, i32 10
  store i32 0, ptr %t4173
  %t4174 = getelementptr i32, ptr %t4162, i32 11
  store i32 0, ptr %t4174
  %t4175 = getelementptr i32, ptr %t4162, i32 12
  store i32 0, ptr %t4175
  %t4176 = getelementptr i32, ptr %t4162, i32 13
  store i32 0, ptr %t4176
  call i32 @col6forge_read_direct_typed(i32 %t4145, i32 03, ptr %t4146, ptr %t4161, ptr %t4162, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb409
bb409:
  %t4177 = load i32, ptr %t62
  %t4178 = icmp eq i32 %t4177, 03
  br i1 %t4178, label %if_then80, label %bb410
if_then80:
  %t4179 = load i32, ptr %t66
  %t4180 = mul i32 %t4179, 2
  store i32 %t4180, ptr %t66
  br label %bb410
bb410:
  %t4181 = load i32, ptr %t19
  %t4182 = trunc i32 %t4181 to i1
  %t4183 = xor i1 %t4182, true
  br i1 %t4183, label %if_then81, label %bb411
if_then81:
  %t4184 = load i32, ptr %t66
  %t4185 = mul i32 %t4184, 3
  store i32 %t4185, ptr %t66
  br label %bb411
bb411:
  %t4186 = load i32, ptr %t5
  %t4187 = trunc i32 %t4186 to i1
  br i1 %t4187, label %if_then82, label %L40200
if_then82:
  %t4188 = load i32, ptr %t66
  %t4189 = mul i32 %t4188, 5
  store i32 %t4189, ptr %t66
  br label %L40200
L40200:
  %t4190 = load i32, ptr %t66
  %t4191 = sub i32 %t4190, 30
  %t4192 = icmp slt i32 %t4191, 0
  br i1 %t4192, label %L20200, label %arith_if_zero83
arith_if_zero83:
  %t4193 = icmp eq i32 %t4191, 0
  br i1 %t4193, label %L10200, label %L20200
L30200:
  %t4194 = load i32, ptr %t55
  %t4195 = add i32 %t4194, 1
  store i32 %t4195, ptr %t55
  br label %bb414
bb414:
  %t4196 = load i32, ptr %t52
  %t4197 = load i32, ptr %t64
  %t4198 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t4199 = alloca i32, i32 1
  %t4200 = getelementptr i32, ptr %t4199, i32 0
  store i32 %t4197, ptr %t4200
  %t4201 = alloca ptr, i32 1
  %t4202 = getelementptr ptr, ptr %t4201, i32 0
  store ptr %t4200, ptr %t4202
  %t4203 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4196, ptr %t4198, ptr %t4201, ptr %t4203, i32 1, i32 0)
  br label %bb415
bb415:
  %t4204 = load i32, ptr %t56
  %t4205 = icmp slt i32 %t4204, 0
  br i1 %t4205, label %L10200, label %arith_if_zero84
arith_if_zero84:
  %t4206 = icmp eq i32 %t4204, 0
  br i1 %t4206, label %L211, label %L20200
L10200:
  %t4207 = load i32, ptr %t53
  %t4208 = add i32 %t4207, 1
  store i32 %t4208, ptr %t53
  br label %bb417
bb417:
  %t4209 = load i32, ptr %t52
  %t4210 = load i32, ptr %t64
  %t4211 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t4212 = alloca i32, i32 1
  %t4213 = getelementptr i32, ptr %t4212, i32 0
  store i32 %t4210, ptr %t4213
  %t4214 = alloca ptr, i32 1
  %t4215 = getelementptr ptr, ptr %t4214, i32 0
  store ptr %t4213, ptr %t4215
  %t4216 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4209, ptr %t4211, ptr %t4214, ptr %t4216, i32 1, i32 0)
  br label %bb418
bb418:
  br label %L211
L20200:
  %t4217 = load i32, ptr %t54
  %t4218 = add i32 %t4217, 1
  store i32 %t4218, ptr %t54
  br label %bb420
bb420:
  %t4219 = load i32, ptr %t52
  %t4220 = load i32, ptr %t64
  %t4221 = load i32, ptr %t66
  %t4222 = load i32, ptr %t65
  %t4223 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t4224 = alloca i32, i32 3
  %t4225 = getelementptr i32, ptr %t4224, i32 0
  store i32 %t4220, ptr %t4225
  %t4226 = getelementptr i32, ptr %t4224, i32 1
  store i32 %t4221, ptr %t4226
  %t4227 = getelementptr i32, ptr %t4224, i32 2
  store i32 %t4222, ptr %t4227
  %t4228 = alloca ptr, i32 3
  %t4229 = getelementptr ptr, ptr %t4228, i32 0
  store ptr %t4225, ptr %t4229
  %t4230 = getelementptr ptr, ptr %t4228, i32 1
  store ptr %t4226, ptr %t4230
  %t4231 = getelementptr ptr, ptr %t4228, i32 2
  store ptr %t4227, ptr %t4231
  %t4232 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4219, ptr %t4223, ptr %t4228, ptr %t4232, i32 3, i32 0)
  br label %L211
L211:
  br label %bb422
bb422:
  store i32 21, ptr %t64
  %t4233 = load i32, ptr %t56
  %t4234 = icmp slt i32 %t4233, 0
  br i1 %t4234, label %L30210, label %arith_if_zero85
arith_if_zero85:
  %t4235 = icmp eq i32 %t4233, 0
  br i1 %t4235, label %L210, label %L30210
L210:
  br label %bb425
bb425:
  %t4236 = sext i32 2 to i64
  %t4237 = sub i64 %t4236, 1
  %t4238 = mul i64 %t4237, 1
  %t4239 = add i64 0, %t4238
  %t4240 = getelementptr i32, ptr %t26, i64 %t4239
  store i32 0, ptr %t4240
  %t4241 = sext i32 8 to i64
  %t4242 = sub i64 %t4241, 1
  %t4243 = mul i64 %t4242, 1
  %t4244 = add i64 0, %t4243
  %t4245 = getelementptr i32, ptr %t26, i64 %t4244
  store i32 0, ptr %t4245
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t4246 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t4246, i32 855, i32 7)
  %t4247 = load i32, ptr %t57
  %t4248 = sext i32 1 to i64
  %t4249 = sub i64 %t4248, 1
  %t4250 = mul i64 %t4249, 1
  %t4251 = add i64 0, %t4250
  %t4252 = getelementptr i32, ptr %t26, i64 %t4251
  %t4253 = sext i32 2 to i64
  %t4254 = sub i64 %t4253, 1
  %t4255 = mul i64 %t4254, 1
  %t4256 = add i64 0, %t4255
  %t4257 = getelementptr i32, ptr %t26, i64 %t4256
  %t4258 = sext i32 1 to i64
  %t4259 = sub i64 %t4258, 1
  %t4260 = mul i64 %t4259, 1
  %t4261 = add i64 0, %t4260
  %t4262 = sext i32 2 to i64
  %t4263 = sub i64 %t4262, 1
  %t4264 = sext i32 2 to i64
  %t4265 = mul i64 1, %t4264
  %t4266 = mul i64 %t4263, %t4265
  %t4267 = add i64 %t4261, %t4266
  %t4268 = getelementptr i32, ptr %t27, i64 %t4267
  %t4269 = sext i32 2 to i64
  %t4270 = sub i64 %t4269, 1
  %t4271 = mul i64 %t4270, 1
  %t4272 = add i64 0, %t4271
  %t4273 = sext i32 2 to i64
  %t4274 = sub i64 %t4273, 1
  %t4275 = sext i32 2 to i64
  %t4276 = mul i64 1, %t4275
  %t4277 = mul i64 %t4274, %t4276
  %t4278 = add i64 %t4272, %t4277
  %t4279 = getelementptr i32, ptr %t27, i64 %t4278
  %t4280 = sext i32 1 to i64
  %t4281 = sub i64 %t4280, 1
  %t4282 = mul i64 %t4281, 1
  %t4283 = add i64 0, %t4282
  %t4284 = sext i32 1 to i64
  %t4285 = sub i64 %t4284, 1
  %t4286 = sext i32 2 to i64
  %t4287 = mul i64 1, %t4286
  %t4288 = mul i64 %t4285, %t4287
  %t4289 = add i64 %t4283, %t4288
  %t4290 = sext i32 2 to i64
  %t4291 = sub i64 %t4290, 1
  %t4292 = sext i32 2 to i64
  %t4293 = mul i64 1, %t4292
  %t4294 = sext i32 2 to i64
  %t4295 = mul i64 %t4293, %t4294
  %t4296 = mul i64 %t4291, %t4295
  %t4297 = add i64 %t4289, %t4296
  %t4298 = getelementptr i32, ptr %t28, i64 %t4297
  %t4299 = sext i32 2 to i64
  %t4300 = sub i64 %t4299, 1
  %t4301 = mul i64 %t4300, 1
  %t4302 = add i64 0, %t4301
  %t4303 = sext i32 1 to i64
  %t4304 = sub i64 %t4303, 1
  %t4305 = sext i32 2 to i64
  %t4306 = mul i64 1, %t4305
  %t4307 = mul i64 %t4304, %t4306
  %t4308 = add i64 %t4302, %t4307
  %t4309 = sext i32 2 to i64
  %t4310 = sub i64 %t4309, 1
  %t4311 = sext i32 2 to i64
  %t4312 = mul i64 1, %t4311
  %t4313 = sext i32 2 to i64
  %t4314 = mul i64 %t4312, %t4313
  %t4315 = mul i64 %t4310, %t4314
  %t4316 = add i64 %t4308, %t4315
  %t4317 = getelementptr i32, ptr %t28, i64 %t4316
  %t4318 = sext i32 7 to i64
  %t4319 = sub i64 %t4318, 1
  %t4320 = mul i64 %t4319, 1
  %t4321 = add i64 0, %t4320
  %t4322 = getelementptr i32, ptr %t26, i64 %t4321
  %t4323 = sext i32 8 to i64
  %t4324 = sub i64 %t4323, 1
  %t4325 = mul i64 %t4324, 1
  %t4326 = add i64 0, %t4325
  %t4327 = getelementptr i32, ptr %t26, i64 %t4326
  %t4328 = alloca ptr, i32 14
  %t4329 = getelementptr ptr, ptr %t4328, i32 0
  store ptr %t58, ptr %t4329
  %t4330 = getelementptr ptr, ptr %t4328, i32 1
  store ptr %t59, ptr %t4330
  %t4331 = getelementptr ptr, ptr %t4328, i32 2
  store ptr %t60, ptr %t4331
  %t4332 = getelementptr ptr, ptr %t4328, i32 3
  store ptr %t61, ptr %t4332
  %t4333 = getelementptr ptr, ptr %t4328, i32 4
  store ptr %t62, ptr %t4333
  %t4334 = getelementptr ptr, ptr %t4328, i32 5
  store ptr %t63, ptr %t4334
  %t4335 = getelementptr ptr, ptr %t4328, i32 6
  store ptr %t4252, ptr %t4335
  %t4336 = getelementptr ptr, ptr %t4328, i32 7
  store ptr %t4257, ptr %t4336
  %t4337 = getelementptr ptr, ptr %t4328, i32 8
  store ptr %t4268, ptr %t4337
  %t4338 = getelementptr ptr, ptr %t4328, i32 9
  store ptr %t4279, ptr %t4338
  %t4339 = getelementptr ptr, ptr %t4328, i32 10
  store ptr %t4298, ptr %t4339
  %t4340 = getelementptr ptr, ptr %t4328, i32 11
  store ptr %t4317, ptr %t4340
  %t4341 = getelementptr ptr, ptr %t4328, i32 12
  store ptr %t4322, ptr %t4341
  %t4342 = getelementptr ptr, ptr %t4328, i32 13
  store ptr %t4327, ptr %t4342
  %t4343 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t4344 = alloca i32, i32 14
  %t4345 = getelementptr i32, ptr %t4344, i32 0
  store i32 0, ptr %t4345
  %t4346 = getelementptr i32, ptr %t4344, i32 1
  store i32 0, ptr %t4346
  %t4347 = getelementptr i32, ptr %t4344, i32 2
  store i32 0, ptr %t4347
  %t4348 = getelementptr i32, ptr %t4344, i32 3
  store i32 0, ptr %t4348
  %t4349 = getelementptr i32, ptr %t4344, i32 4
  store i32 0, ptr %t4349
  %t4350 = getelementptr i32, ptr %t4344, i32 5
  store i32 0, ptr %t4350
  %t4351 = getelementptr i32, ptr %t4344, i32 6
  store i32 0, ptr %t4351
  %t4352 = getelementptr i32, ptr %t4344, i32 7
  store i32 0, ptr %t4352
  %t4353 = getelementptr i32, ptr %t4344, i32 8
  store i32 0, ptr %t4353
  %t4354 = getelementptr i32, ptr %t4344, i32 9
  store i32 0, ptr %t4354
  %t4355 = getelementptr i32, ptr %t4344, i32 10
  store i32 0, ptr %t4355
  %t4356 = getelementptr i32, ptr %t4344, i32 11
  store i32 0, ptr %t4356
  %t4357 = getelementptr i32, ptr %t4344, i32 12
  store i32 0, ptr %t4357
  %t4358 = getelementptr i32, ptr %t4344, i32 13
  store i32 0, ptr %t4358
  call i32 @col6forge_read_direct_typed(i32 %t4247, i32 04, ptr %t4328, ptr %t4343, ptr %t4344, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb430
bb430:
  %t4359 = load i32, ptr %t62
  %t4360 = icmp eq i32 %t4359, 04
  br i1 %t4360, label %if_then86, label %bb431
if_then86:
  %t4361 = load i32, ptr %t66
  %t4362 = mul i32 %t4361, 2
  store i32 %t4362, ptr %t66
  br label %bb431
bb431:
  %t4363 = sext i32 2 to i64
  %t4364 = sub i64 %t4363, 1
  %t4365 = mul i64 %t4364, 1
  %t4366 = add i64 0, %t4365
  %t4367 = getelementptr i32, ptr %t26, i64 %t4366
  %t4368 = load i32, ptr %t4367
  %t4369 = sub i32 0, 11
  %t4370 = icmp eq i32 %t4368, %t4369
  br i1 %t4370, label %if_then87, label %bb432
if_then87:
  %t4371 = load i32, ptr %t66
  %t4372 = mul i32 %t4371, 3
  store i32 %t4372, ptr %t66
  br label %bb432
bb432:
  %t4373 = sext i32 8 to i64
  %t4374 = sub i64 %t4373, 1
  %t4375 = mul i64 %t4374, 1
  %t4376 = add i64 0, %t4375
  %t4377 = getelementptr i32, ptr %t26, i64 %t4376
  %t4378 = load i32, ptr %t4377
  %t4379 = icmp eq i32 %t4378, 32767
  br i1 %t4379, label %if_then88, label %L40210
if_then88:
  %t4380 = load i32, ptr %t66
  %t4381 = mul i32 %t4380, 5
  store i32 %t4381, ptr %t66
  br label %L40210
L40210:
  %t4382 = load i32, ptr %t66
  %t4383 = sub i32 %t4382, 30
  %t4384 = icmp slt i32 %t4383, 0
  br i1 %t4384, label %L20210, label %arith_if_zero89
arith_if_zero89:
  %t4385 = icmp eq i32 %t4383, 0
  br i1 %t4385, label %L10210, label %L20210
L30210:
  %t4386 = load i32, ptr %t55
  %t4387 = add i32 %t4386, 1
  store i32 %t4387, ptr %t55
  br label %bb435
bb435:
  %t4388 = load i32, ptr %t52
  %t4389 = load i32, ptr %t64
  %t4390 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t4391 = alloca i32, i32 1
  %t4392 = getelementptr i32, ptr %t4391, i32 0
  store i32 %t4389, ptr %t4392
  %t4393 = alloca ptr, i32 1
  %t4394 = getelementptr ptr, ptr %t4393, i32 0
  store ptr %t4392, ptr %t4394
  %t4395 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4388, ptr %t4390, ptr %t4393, ptr %t4395, i32 1, i32 0)
  br label %bb436
bb436:
  %t4396 = load i32, ptr %t56
  %t4397 = icmp slt i32 %t4396, 0
  br i1 %t4397, label %L10210, label %arith_if_zero90
arith_if_zero90:
  %t4398 = icmp eq i32 %t4396, 0
  br i1 %t4398, label %L221, label %L20210
L10210:
  %t4399 = load i32, ptr %t53
  %t4400 = add i32 %t4399, 1
  store i32 %t4400, ptr %t53
  br label %bb438
bb438:
  %t4401 = load i32, ptr %t52
  %t4402 = load i32, ptr %t64
  %t4403 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t4404 = alloca i32, i32 1
  %t4405 = getelementptr i32, ptr %t4404, i32 0
  store i32 %t4402, ptr %t4405
  %t4406 = alloca ptr, i32 1
  %t4407 = getelementptr ptr, ptr %t4406, i32 0
  store ptr %t4405, ptr %t4407
  %t4408 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4401, ptr %t4403, ptr %t4406, ptr %t4408, i32 1, i32 0)
  br label %bb439
bb439:
  br label %L221
L20210:
  %t4409 = load i32, ptr %t54
  %t4410 = add i32 %t4409, 1
  store i32 %t4410, ptr %t54
  br label %bb441
bb441:
  %t4411 = load i32, ptr %t52
  %t4412 = load i32, ptr %t64
  %t4413 = load i32, ptr %t66
  %t4414 = load i32, ptr %t65
  %t4415 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t4416 = alloca i32, i32 3
  %t4417 = getelementptr i32, ptr %t4416, i32 0
  store i32 %t4412, ptr %t4417
  %t4418 = getelementptr i32, ptr %t4416, i32 1
  store i32 %t4413, ptr %t4418
  %t4419 = getelementptr i32, ptr %t4416, i32 2
  store i32 %t4414, ptr %t4419
  %t4420 = alloca ptr, i32 3
  %t4421 = getelementptr ptr, ptr %t4420, i32 0
  store ptr %t4417, ptr %t4421
  %t4422 = getelementptr ptr, ptr %t4420, i32 1
  store ptr %t4418, ptr %t4422
  %t4423 = getelementptr ptr, ptr %t4420, i32 2
  store ptr %t4419, ptr %t4423
  %t4424 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4411, ptr %t4415, ptr %t4420, ptr %t4424, i32 3, i32 0)
  br label %L221
L221:
  br label %bb443
bb443:
  store i32 22, ptr %t64
  %t4425 = load i32, ptr %t56
  %t4426 = icmp slt i32 %t4425, 0
  br i1 %t4426, label %L30220, label %arith_if_zero91
arith_if_zero91:
  %t4427 = icmp eq i32 %t4425, 0
  br i1 %t4427, label %L220, label %L30220
L220:
  br label %bb446
bb446:
  %t4428 = sext i32 2 to i64
  %t4429 = sub i64 %t4428, 1
  %t4430 = mul i64 %t4429, 1
  %t4431 = add i64 0, %t4430
  %t4432 = sext i32 2 to i64
  %t4433 = sub i64 %t4432, 1
  %t4434 = sext i32 2 to i64
  %t4435 = mul i64 1, %t4434
  %t4436 = mul i64 %t4433, %t4435
  %t4437 = add i64 %t4431, %t4436
  %t4438 = getelementptr float, ptr %t33, i64 %t4437
  store float 0.0, ptr %t4438
  %t4439 = sext i32 1 to i64
  %t4440 = sub i64 %t4439, 1
  %t4441 = mul i64 %t4440, 1
  %t4442 = add i64 0, %t4441
  %t4443 = sext i32 1 to i64
  %t4444 = sub i64 %t4443, 1
  %t4445 = sext i32 2 to i64
  %t4446 = mul i64 1, %t4445
  %t4447 = mul i64 %t4444, %t4446
  %t4448 = add i64 %t4442, %t4447
  %t4449 = sext i32 2 to i64
  %t4450 = sub i64 %t4449, 1
  %t4451 = sext i32 2 to i64
  %t4452 = mul i64 1, %t4451
  %t4453 = sext i32 2 to i64
  %t4454 = mul i64 %t4452, %t4453
  %t4455 = mul i64 %t4450, %t4454
  %t4456 = add i64 %t4448, %t4455
  %t4457 = getelementptr float, ptr %t34, i64 %t4456
  store float 0.0, ptr %t4457
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t4458 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t4458, i32 891, i32 7)
  %t4459 = load i32, ptr %t57
  %t4460 = sext i32 1 to i64
  %t4461 = sub i64 %t4460, 1
  %t4462 = mul i64 %t4461, 1
  %t4463 = add i64 0, %t4462
  %t4464 = getelementptr float, ptr %t32, i64 %t4463
  %t4465 = sext i32 2 to i64
  %t4466 = sub i64 %t4465, 1
  %t4467 = mul i64 %t4466, 1
  %t4468 = add i64 0, %t4467
  %t4469 = getelementptr float, ptr %t32, i64 %t4468
  %t4470 = sext i32 1 to i64
  %t4471 = sub i64 %t4470, 1
  %t4472 = mul i64 %t4471, 1
  %t4473 = add i64 0, %t4472
  %t4474 = sext i32 2 to i64
  %t4475 = sub i64 %t4474, 1
  %t4476 = sext i32 2 to i64
  %t4477 = mul i64 1, %t4476
  %t4478 = mul i64 %t4475, %t4477
  %t4479 = add i64 %t4473, %t4478
  %t4480 = getelementptr float, ptr %t33, i64 %t4479
  %t4481 = sext i32 2 to i64
  %t4482 = sub i64 %t4481, 1
  %t4483 = mul i64 %t4482, 1
  %t4484 = add i64 0, %t4483
  %t4485 = sext i32 2 to i64
  %t4486 = sub i64 %t4485, 1
  %t4487 = sext i32 2 to i64
  %t4488 = mul i64 1, %t4487
  %t4489 = mul i64 %t4486, %t4488
  %t4490 = add i64 %t4484, %t4489
  %t4491 = getelementptr float, ptr %t33, i64 %t4490
  %t4492 = sext i32 1 to i64
  %t4493 = sub i64 %t4492, 1
  %t4494 = mul i64 %t4493, 1
  %t4495 = add i64 0, %t4494
  %t4496 = sext i32 1 to i64
  %t4497 = sub i64 %t4496, 1
  %t4498 = sext i32 2 to i64
  %t4499 = mul i64 1, %t4498
  %t4500 = mul i64 %t4497, %t4499
  %t4501 = add i64 %t4495, %t4500
  %t4502 = sext i32 2 to i64
  %t4503 = sub i64 %t4502, 1
  %t4504 = sext i32 2 to i64
  %t4505 = mul i64 1, %t4504
  %t4506 = sext i32 2 to i64
  %t4507 = mul i64 %t4505, %t4506
  %t4508 = mul i64 %t4503, %t4507
  %t4509 = add i64 %t4501, %t4508
  %t4510 = getelementptr float, ptr %t34, i64 %t4509
  %t4511 = sext i32 2 to i64
  %t4512 = sub i64 %t4511, 1
  %t4513 = mul i64 %t4512, 1
  %t4514 = add i64 0, %t4513
  %t4515 = sext i32 1 to i64
  %t4516 = sub i64 %t4515, 1
  %t4517 = sext i32 2 to i64
  %t4518 = mul i64 1, %t4517
  %t4519 = mul i64 %t4516, %t4518
  %t4520 = add i64 %t4514, %t4519
  %t4521 = sext i32 2 to i64
  %t4522 = sub i64 %t4521, 1
  %t4523 = sext i32 2 to i64
  %t4524 = mul i64 1, %t4523
  %t4525 = sext i32 2 to i64
  %t4526 = mul i64 %t4524, %t4525
  %t4527 = mul i64 %t4522, %t4526
  %t4528 = add i64 %t4520, %t4527
  %t4529 = getelementptr float, ptr %t34, i64 %t4528
  %t4530 = sext i32 7 to i64
  %t4531 = sub i64 %t4530, 1
  %t4532 = mul i64 %t4531, 1
  %t4533 = add i64 0, %t4532
  %t4534 = getelementptr float, ptr %t32, i64 %t4533
  %t4535 = sext i32 8 to i64
  %t4536 = sub i64 %t4535, 1
  %t4537 = mul i64 %t4536, 1
  %t4538 = add i64 0, %t4537
  %t4539 = getelementptr float, ptr %t32, i64 %t4538
  %t4540 = alloca ptr, i32 14
  %t4541 = getelementptr ptr, ptr %t4540, i32 0
  store ptr %t58, ptr %t4541
  %t4542 = getelementptr ptr, ptr %t4540, i32 1
  store ptr %t59, ptr %t4542
  %t4543 = getelementptr ptr, ptr %t4540, i32 2
  store ptr %t60, ptr %t4543
  %t4544 = getelementptr ptr, ptr %t4540, i32 3
  store ptr %t61, ptr %t4544
  %t4545 = getelementptr ptr, ptr %t4540, i32 4
  store ptr %t62, ptr %t4545
  %t4546 = getelementptr ptr, ptr %t4540, i32 5
  store ptr %t63, ptr %t4546
  %t4547 = getelementptr ptr, ptr %t4540, i32 6
  store ptr %t4464, ptr %t4547
  %t4548 = getelementptr ptr, ptr %t4540, i32 7
  store ptr %t4469, ptr %t4548
  %t4549 = getelementptr ptr, ptr %t4540, i32 8
  store ptr %t4480, ptr %t4549
  %t4550 = getelementptr ptr, ptr %t4540, i32 9
  store ptr %t4491, ptr %t4550
  %t4551 = getelementptr ptr, ptr %t4540, i32 10
  store ptr %t4510, ptr %t4551
  %t4552 = getelementptr ptr, ptr %t4540, i32 11
  store ptr %t4529, ptr %t4552
  %t4553 = getelementptr ptr, ptr %t4540, i32 12
  store ptr %t4534, ptr %t4553
  %t4554 = getelementptr ptr, ptr %t4540, i32 13
  store ptr %t4539, ptr %t4554
  %t4555 = getelementptr [15 x i8], ptr @str16, i32 0, i32 0
  %t4556 = alloca i32, i32 14
  %t4557 = getelementptr i32, ptr %t4556, i32 0
  store i32 0, ptr %t4557
  %t4558 = getelementptr i32, ptr %t4556, i32 1
  store i32 0, ptr %t4558
  %t4559 = getelementptr i32, ptr %t4556, i32 2
  store i32 0, ptr %t4559
  %t4560 = getelementptr i32, ptr %t4556, i32 3
  store i32 0, ptr %t4560
  %t4561 = getelementptr i32, ptr %t4556, i32 4
  store i32 0, ptr %t4561
  %t4562 = getelementptr i32, ptr %t4556, i32 5
  store i32 0, ptr %t4562
  %t4563 = getelementptr i32, ptr %t4556, i32 6
  store i32 0, ptr %t4563
  %t4564 = getelementptr i32, ptr %t4556, i32 7
  store i32 0, ptr %t4564
  %t4565 = getelementptr i32, ptr %t4556, i32 8
  store i32 0, ptr %t4565
  %t4566 = getelementptr i32, ptr %t4556, i32 9
  store i32 0, ptr %t4566
  %t4567 = getelementptr i32, ptr %t4556, i32 10
  store i32 0, ptr %t4567
  %t4568 = getelementptr i32, ptr %t4556, i32 11
  store i32 0, ptr %t4568
  %t4569 = getelementptr i32, ptr %t4556, i32 12
  store i32 0, ptr %t4569
  %t4570 = getelementptr i32, ptr %t4556, i32 13
  store i32 0, ptr %t4570
  call i32 @col6forge_read_direct_typed(i32 %t4459, i32 05, ptr %t4540, ptr %t4555, ptr %t4556, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb451
bb451:
  %t4571 = load i32, ptr %t62
  %t4572 = icmp eq i32 %t4571, 05
  br i1 %t4572, label %if_then92, label %bb452
if_then92:
  %t4573 = load i32, ptr %t66
  %t4574 = mul i32 %t4573, 2
  store i32 %t4574, ptr %t66
  br label %bb452
bb452:
  %t4575 = sext i32 2 to i64
  %t4576 = sub i64 %t4575, 1
  %t4577 = mul i64 %t4576, 1
  %t4578 = add i64 0, %t4577
  %t4579 = sext i32 2 to i64
  %t4580 = sub i64 %t4579, 1
  %t4581 = sext i32 2 to i64
  %t4582 = mul i64 1, %t4581
  %t4583 = mul i64 %t4580, %t4582
  %t4584 = add i64 %t4578, %t4583
  %t4585 = getelementptr float, ptr %t33, i64 %t4584
  %t4586 = load float, ptr %t4585
  %t4587 = fsub float 0.0, 7.769999980926514e0
  %t4588 = fcmp oeq float %t4586, %t4587
  br i1 %t4588, label %if_then93, label %bb453
if_then93:
  %t4589 = load i32, ptr %t66
  %t4590 = mul i32 %t4589, 3
  store i32 %t4590, ptr %t66
  br label %bb453
bb453:
  %t4591 = sext i32 1 to i64
  %t4592 = sub i64 %t4591, 1
  %t4593 = mul i64 %t4592, 1
  %t4594 = add i64 0, %t4593
  %t4595 = sext i32 1 to i64
  %t4596 = sub i64 %t4595, 1
  %t4597 = sext i32 2 to i64
  %t4598 = mul i64 1, %t4597
  %t4599 = mul i64 %t4596, %t4598
  %t4600 = add i64 %t4594, %t4599
  %t4601 = sext i32 2 to i64
  %t4602 = sub i64 %t4601, 1
  %t4603 = sext i32 2 to i64
  %t4604 = mul i64 1, %t4603
  %t4605 = sext i32 2 to i64
  %t4606 = mul i64 %t4604, %t4605
  %t4607 = mul i64 %t4602, %t4606
  %t4608 = add i64 %t4600, %t4607
  %t4609 = getelementptr float, ptr %t34, i64 %t4608
  %t4610 = load float, ptr %t4609
  %t4611 = fcmp oeq float %t4610, 5.120000243186951e-1
  br i1 %t4611, label %if_then94, label %L40220
if_then94:
  %t4612 = load i32, ptr %t66
  %t4613 = mul i32 %t4612, 5
  store i32 %t4613, ptr %t66
  br label %L40220
L40220:
  %t4614 = load i32, ptr %t66
  %t4615 = sub i32 %t4614, 30
  %t4616 = icmp slt i32 %t4615, 0
  br i1 %t4616, label %L20220, label %arith_if_zero95
arith_if_zero95:
  %t4617 = icmp eq i32 %t4615, 0
  br i1 %t4617, label %L10220, label %L20220
L30220:
  %t4618 = load i32, ptr %t55
  %t4619 = add i32 %t4618, 1
  store i32 %t4619, ptr %t55
  br label %bb456
bb456:
  %t4620 = load i32, ptr %t52
  %t4621 = load i32, ptr %t64
  %t4622 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t4623 = alloca i32, i32 1
  %t4624 = getelementptr i32, ptr %t4623, i32 0
  store i32 %t4621, ptr %t4624
  %t4625 = alloca ptr, i32 1
  %t4626 = getelementptr ptr, ptr %t4625, i32 0
  store ptr %t4624, ptr %t4626
  %t4627 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4620, ptr %t4622, ptr %t4625, ptr %t4627, i32 1, i32 0)
  br label %bb457
bb457:
  %t4628 = load i32, ptr %t56
  %t4629 = icmp slt i32 %t4628, 0
  br i1 %t4629, label %L10220, label %arith_if_zero96
arith_if_zero96:
  %t4630 = icmp eq i32 %t4628, 0
  br i1 %t4630, label %L231, label %L20220
L10220:
  %t4631 = load i32, ptr %t53
  %t4632 = add i32 %t4631, 1
  store i32 %t4632, ptr %t53
  br label %bb459
bb459:
  %t4633 = load i32, ptr %t52
  %t4634 = load i32, ptr %t64
  %t4635 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t4636 = alloca i32, i32 1
  %t4637 = getelementptr i32, ptr %t4636, i32 0
  store i32 %t4634, ptr %t4637
  %t4638 = alloca ptr, i32 1
  %t4639 = getelementptr ptr, ptr %t4638, i32 0
  store ptr %t4637, ptr %t4639
  %t4640 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4633, ptr %t4635, ptr %t4638, ptr %t4640, i32 1, i32 0)
  br label %bb460
bb460:
  br label %L231
L20220:
  %t4641 = load i32, ptr %t54
  %t4642 = add i32 %t4641, 1
  store i32 %t4642, ptr %t54
  br label %bb462
bb462:
  %t4643 = load i32, ptr %t52
  %t4644 = load i32, ptr %t64
  %t4645 = load i32, ptr %t66
  %t4646 = load i32, ptr %t65
  %t4647 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t4648 = alloca i32, i32 3
  %t4649 = getelementptr i32, ptr %t4648, i32 0
  store i32 %t4644, ptr %t4649
  %t4650 = getelementptr i32, ptr %t4648, i32 1
  store i32 %t4645, ptr %t4650
  %t4651 = getelementptr i32, ptr %t4648, i32 2
  store i32 %t4646, ptr %t4651
  %t4652 = alloca ptr, i32 3
  %t4653 = getelementptr ptr, ptr %t4652, i32 0
  store ptr %t4649, ptr %t4653
  %t4654 = getelementptr ptr, ptr %t4652, i32 1
  store ptr %t4650, ptr %t4654
  %t4655 = getelementptr ptr, ptr %t4652, i32 2
  store ptr %t4651, ptr %t4655
  %t4656 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4643, ptr %t4647, ptr %t4652, ptr %t4656, i32 3, i32 0)
  br label %L231
L231:
  br label %bb464
bb464:
  store i32 23, ptr %t64
  %t4657 = load i32, ptr %t56
  %t4658 = icmp slt i32 %t4657, 0
  br i1 %t4658, label %L30230, label %arith_if_zero97
arith_if_zero97:
  %t4659 = icmp eq i32 %t4657, 0
  br i1 %t4659, label %L230, label %L30230
L230:
  br label %bb467
bb467:
  %t4660 = sext i32 1 to i64
  %t4661 = sub i64 %t4660, 1
  %t4662 = mul i64 %t4661, 1
  %t4663 = add i64 0, %t4662
  %t4664 = getelementptr i32, ptr %t7, i64 %t4663
  %t4665 = zext i1 0 to i32
  store i32 %t4665, ptr %t4664
  %t4666 = sext i32 2 to i64
  %t4667 = sub i64 %t4666, 1
  %t4668 = mul i64 %t4667, 1
  %t4669 = add i64 0, %t4668
  %t4670 = sext i32 1 to i64
  %t4671 = sub i64 %t4670, 1
  %t4672 = sext i32 2 to i64
  %t4673 = mul i64 1, %t4672
  %t4674 = mul i64 %t4671, %t4673
  %t4675 = add i64 %t4669, %t4674
  %t4676 = sext i32 2 to i64
  %t4677 = sub i64 %t4676, 1
  %t4678 = sext i32 2 to i64
  %t4679 = mul i64 1, %t4678
  %t4680 = sext i32 2 to i64
  %t4681 = mul i64 %t4679, %t4680
  %t4682 = mul i64 %t4677, %t4681
  %t4683 = add i64 %t4675, %t4682
  %t4684 = getelementptr i32, ptr %t9, i64 %t4683
  %t4685 = zext i1 1 to i32
  store i32 %t4685, ptr %t4684
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t4686 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t4686, i32 927, i32 7)
  %t4687 = load i32, ptr %t57
  %t4688 = sext i32 1 to i64
  %t4689 = sub i64 %t4688, 1
  %t4690 = mul i64 %t4689, 1
  %t4691 = add i64 0, %t4690
  %t4692 = getelementptr i32, ptr %t7, i64 %t4691
  %t4693 = sext i32 2 to i64
  %t4694 = sub i64 %t4693, 1
  %t4695 = mul i64 %t4694, 1
  %t4696 = add i64 0, %t4695
  %t4697 = getelementptr i32, ptr %t7, i64 %t4696
  %t4698 = sext i32 1 to i64
  %t4699 = sub i64 %t4698, 1
  %t4700 = mul i64 %t4699, 1
  %t4701 = add i64 0, %t4700
  %t4702 = sext i32 2 to i64
  %t4703 = sub i64 %t4702, 1
  %t4704 = sext i32 2 to i64
  %t4705 = mul i64 1, %t4704
  %t4706 = mul i64 %t4703, %t4705
  %t4707 = add i64 %t4701, %t4706
  %t4708 = getelementptr i32, ptr %t8, i64 %t4707
  %t4709 = sext i32 2 to i64
  %t4710 = sub i64 %t4709, 1
  %t4711 = mul i64 %t4710, 1
  %t4712 = add i64 0, %t4711
  %t4713 = sext i32 2 to i64
  %t4714 = sub i64 %t4713, 1
  %t4715 = sext i32 2 to i64
  %t4716 = mul i64 1, %t4715
  %t4717 = mul i64 %t4714, %t4716
  %t4718 = add i64 %t4712, %t4717
  %t4719 = getelementptr i32, ptr %t8, i64 %t4718
  %t4720 = sext i32 1 to i64
  %t4721 = sub i64 %t4720, 1
  %t4722 = mul i64 %t4721, 1
  %t4723 = add i64 0, %t4722
  %t4724 = sext i32 1 to i64
  %t4725 = sub i64 %t4724, 1
  %t4726 = sext i32 2 to i64
  %t4727 = mul i64 1, %t4726
  %t4728 = mul i64 %t4725, %t4727
  %t4729 = add i64 %t4723, %t4728
  %t4730 = sext i32 2 to i64
  %t4731 = sub i64 %t4730, 1
  %t4732 = sext i32 2 to i64
  %t4733 = mul i64 1, %t4732
  %t4734 = sext i32 2 to i64
  %t4735 = mul i64 %t4733, %t4734
  %t4736 = mul i64 %t4731, %t4735
  %t4737 = add i64 %t4729, %t4736
  %t4738 = getelementptr i32, ptr %t9, i64 %t4737
  %t4739 = sext i32 2 to i64
  %t4740 = sub i64 %t4739, 1
  %t4741 = mul i64 %t4740, 1
  %t4742 = add i64 0, %t4741
  %t4743 = sext i32 1 to i64
  %t4744 = sub i64 %t4743, 1
  %t4745 = sext i32 2 to i64
  %t4746 = mul i64 1, %t4745
  %t4747 = mul i64 %t4744, %t4746
  %t4748 = add i64 %t4742, %t4747
  %t4749 = sext i32 2 to i64
  %t4750 = sub i64 %t4749, 1
  %t4751 = sext i32 2 to i64
  %t4752 = mul i64 1, %t4751
  %t4753 = sext i32 2 to i64
  %t4754 = mul i64 %t4752, %t4753
  %t4755 = mul i64 %t4750, %t4754
  %t4756 = add i64 %t4748, %t4755
  %t4757 = getelementptr i32, ptr %t9, i64 %t4756
  %t4758 = sext i32 7 to i64
  %t4759 = sub i64 %t4758, 1
  %t4760 = mul i64 %t4759, 1
  %t4761 = add i64 0, %t4760
  %t4762 = getelementptr i32, ptr %t7, i64 %t4761
  %t4763 = sext i32 8 to i64
  %t4764 = sub i64 %t4763, 1
  %t4765 = mul i64 %t4764, 1
  %t4766 = add i64 0, %t4765
  %t4767 = getelementptr i32, ptr %t7, i64 %t4766
  %t4768 = alloca ptr, i32 14
  %t4769 = getelementptr ptr, ptr %t4768, i32 0
  store ptr %t58, ptr %t4769
  %t4770 = getelementptr ptr, ptr %t4768, i32 1
  store ptr %t59, ptr %t4770
  %t4771 = getelementptr ptr, ptr %t4768, i32 2
  store ptr %t60, ptr %t4771
  %t4772 = getelementptr ptr, ptr %t4768, i32 3
  store ptr %t61, ptr %t4772
  %t4773 = getelementptr ptr, ptr %t4768, i32 4
  store ptr %t62, ptr %t4773
  %t4774 = getelementptr ptr, ptr %t4768, i32 5
  store ptr %t63, ptr %t4774
  %t4775 = getelementptr ptr, ptr %t4768, i32 6
  store ptr %t4692, ptr %t4775
  %t4776 = getelementptr ptr, ptr %t4768, i32 7
  store ptr %t4697, ptr %t4776
  %t4777 = getelementptr ptr, ptr %t4768, i32 8
  store ptr %t4708, ptr %t4777
  %t4778 = getelementptr ptr, ptr %t4768, i32 9
  store ptr %t4719, ptr %t4778
  %t4779 = getelementptr ptr, ptr %t4768, i32 10
  store ptr %t4738, ptr %t4779
  %t4780 = getelementptr ptr, ptr %t4768, i32 11
  store ptr %t4757, ptr %t4780
  %t4781 = getelementptr ptr, ptr %t4768, i32 12
  store ptr %t4762, ptr %t4781
  %t4782 = getelementptr ptr, ptr %t4768, i32 13
  store ptr %t4767, ptr %t4782
  %t4783 = getelementptr [15 x i8], ptr @str17, i32 0, i32 0
  %t4784 = alloca i32, i32 14
  %t4785 = getelementptr i32, ptr %t4784, i32 0
  store i32 0, ptr %t4785
  %t4786 = getelementptr i32, ptr %t4784, i32 1
  store i32 0, ptr %t4786
  %t4787 = getelementptr i32, ptr %t4784, i32 2
  store i32 0, ptr %t4787
  %t4788 = getelementptr i32, ptr %t4784, i32 3
  store i32 0, ptr %t4788
  %t4789 = getelementptr i32, ptr %t4784, i32 4
  store i32 0, ptr %t4789
  %t4790 = getelementptr i32, ptr %t4784, i32 5
  store i32 0, ptr %t4790
  %t4791 = getelementptr i32, ptr %t4784, i32 6
  store i32 0, ptr %t4791
  %t4792 = getelementptr i32, ptr %t4784, i32 7
  store i32 0, ptr %t4792
  %t4793 = getelementptr i32, ptr %t4784, i32 8
  store i32 0, ptr %t4793
  %t4794 = getelementptr i32, ptr %t4784, i32 9
  store i32 0, ptr %t4794
  %t4795 = getelementptr i32, ptr %t4784, i32 10
  store i32 0, ptr %t4795
  %t4796 = getelementptr i32, ptr %t4784, i32 11
  store i32 0, ptr %t4796
  %t4797 = getelementptr i32, ptr %t4784, i32 12
  store i32 0, ptr %t4797
  %t4798 = getelementptr i32, ptr %t4784, i32 13
  store i32 0, ptr %t4798
  call i32 @col6forge_read_direct_typed(i32 %t4687, i32 06, ptr %t4768, ptr %t4783, ptr %t4784, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb472
bb472:
  %t4799 = load i32, ptr %t62
  %t4800 = icmp eq i32 %t4799, 06
  br i1 %t4800, label %if_then98, label %bb473
if_then98:
  %t4801 = load i32, ptr %t66
  %t4802 = mul i32 %t4801, 2
  store i32 %t4802, ptr %t66
  br label %bb473
bb473:
  %t4803 = sext i32 1 to i64
  %t4804 = sub i64 %t4803, 1
  %t4805 = mul i64 %t4804, 1
  %t4806 = add i64 0, %t4805
  %t4807 = getelementptr i32, ptr %t7, i64 %t4806
  %t4808 = load i32, ptr %t4807
  %t4809 = trunc i32 %t4808 to i1
  br i1 %t4809, label %if_then99, label %bb474
if_then99:
  %t4810 = load i32, ptr %t66
  %t4811 = mul i32 %t4810, 3
  store i32 %t4811, ptr %t66
  br label %bb474
bb474:
  %t4812 = sext i32 2 to i64
  %t4813 = sub i64 %t4812, 1
  %t4814 = mul i64 %t4813, 1
  %t4815 = add i64 0, %t4814
  %t4816 = sext i32 1 to i64
  %t4817 = sub i64 %t4816, 1
  %t4818 = sext i32 2 to i64
  %t4819 = mul i64 1, %t4818
  %t4820 = mul i64 %t4817, %t4819
  %t4821 = add i64 %t4815, %t4820
  %t4822 = sext i32 2 to i64
  %t4823 = sub i64 %t4822, 1
  %t4824 = sext i32 2 to i64
  %t4825 = mul i64 1, %t4824
  %t4826 = sext i32 2 to i64
  %t4827 = mul i64 %t4825, %t4826
  %t4828 = mul i64 %t4823, %t4827
  %t4829 = add i64 %t4821, %t4828
  %t4830 = getelementptr i32, ptr %t9, i64 %t4829
  %t4831 = load i32, ptr %t4830
  %t4832 = trunc i32 %t4831 to i1
  %t4833 = xor i1 %t4832, true
  br i1 %t4833, label %if_then100, label %L40230
if_then100:
  %t4834 = load i32, ptr %t66
  %t4835 = mul i32 %t4834, 5
  store i32 %t4835, ptr %t66
  br label %L40230
L40230:
  %t4836 = load i32, ptr %t66
  %t4837 = sub i32 %t4836, 30
  %t4838 = icmp slt i32 %t4837, 0
  br i1 %t4838, label %L20230, label %arith_if_zero101
arith_if_zero101:
  %t4839 = icmp eq i32 %t4837, 0
  br i1 %t4839, label %L10230, label %L20230
L30230:
  %t4840 = load i32, ptr %t55
  %t4841 = add i32 %t4840, 1
  store i32 %t4841, ptr %t55
  br label %bb477
bb477:
  %t4842 = load i32, ptr %t52
  %t4843 = load i32, ptr %t64
  %t4844 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t4845 = alloca i32, i32 1
  %t4846 = getelementptr i32, ptr %t4845, i32 0
  store i32 %t4843, ptr %t4846
  %t4847 = alloca ptr, i32 1
  %t4848 = getelementptr ptr, ptr %t4847, i32 0
  store ptr %t4846, ptr %t4848
  %t4849 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4842, ptr %t4844, ptr %t4847, ptr %t4849, i32 1, i32 0)
  br label %bb478
bb478:
  %t4850 = load i32, ptr %t56
  %t4851 = icmp slt i32 %t4850, 0
  br i1 %t4851, label %L10230, label %arith_if_zero102
arith_if_zero102:
  %t4852 = icmp eq i32 %t4850, 0
  br i1 %t4852, label %L241, label %L20230
L10230:
  %t4853 = load i32, ptr %t53
  %t4854 = add i32 %t4853, 1
  store i32 %t4854, ptr %t53
  br label %bb480
bb480:
  %t4855 = load i32, ptr %t52
  %t4856 = load i32, ptr %t64
  %t4857 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t4858 = alloca i32, i32 1
  %t4859 = getelementptr i32, ptr %t4858, i32 0
  store i32 %t4856, ptr %t4859
  %t4860 = alloca ptr, i32 1
  %t4861 = getelementptr ptr, ptr %t4860, i32 0
  store ptr %t4859, ptr %t4861
  %t4862 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4855, ptr %t4857, ptr %t4860, ptr %t4862, i32 1, i32 0)
  br label %bb481
bb481:
  br label %L241
L20230:
  %t4863 = load i32, ptr %t54
  %t4864 = add i32 %t4863, 1
  store i32 %t4864, ptr %t54
  br label %bb483
bb483:
  %t4865 = load i32, ptr %t52
  %t4866 = load i32, ptr %t64
  %t4867 = load i32, ptr %t66
  %t4868 = load i32, ptr %t65
  %t4869 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t4870 = alloca i32, i32 3
  %t4871 = getelementptr i32, ptr %t4870, i32 0
  store i32 %t4866, ptr %t4871
  %t4872 = getelementptr i32, ptr %t4870, i32 1
  store i32 %t4867, ptr %t4872
  %t4873 = getelementptr i32, ptr %t4870, i32 2
  store i32 %t4868, ptr %t4873
  %t4874 = alloca ptr, i32 3
  %t4875 = getelementptr ptr, ptr %t4874, i32 0
  store ptr %t4871, ptr %t4875
  %t4876 = getelementptr ptr, ptr %t4874, i32 1
  store ptr %t4872, ptr %t4876
  %t4877 = getelementptr ptr, ptr %t4874, i32 2
  store ptr %t4873, ptr %t4877
  %t4878 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4865, ptr %t4869, ptr %t4874, ptr %t4878, i32 3, i32 0)
  br label %L241
L241:
  br label %bb485
bb485:
  store i32 24, ptr %t64
  %t4879 = load i32, ptr %t56
  %t4880 = icmp slt i32 %t4879, 0
  br i1 %t4880, label %L30240, label %arith_if_zero103
arith_if_zero103:
  %t4881 = icmp eq i32 %t4879, 0
  br i1 %t4881, label %L240, label %L30240
L240:
  br label %bb488
bb488:
  %t4882 = sext i32 2 to i64
  %t4883 = sub i64 %t4882, 1
  %t4884 = mul i64 %t4883, 1
  %t4885 = add i64 0, %t4884
  %t4886 = sext i32 1 to i64
  %t4887 = sub i64 %t4886, 1
  %t4888 = sext i32 2 to i64
  %t4889 = mul i64 1, %t4888
  %t4890 = mul i64 %t4887, %t4889
  %t4891 = add i64 %t4885, %t4890
  %t4892 = sext i32 1 to i64
  %t4893 = sub i64 %t4892, 1
  %t4894 = sext i32 2 to i64
  %t4895 = mul i64 1, %t4894
  %t4896 = sext i32 2 to i64
  %t4897 = mul i64 %t4895, %t4896
  %t4898 = mul i64 %t4893, %t4897
  %t4899 = add i64 %t4891, %t4898
  %t4900 = getelementptr i32, ptr %t28, i64 %t4899
  store i32 0, ptr %t4900
  %t4901 = sext i32 2 to i64
  %t4902 = sub i64 %t4901, 1
  %t4903 = mul i64 %t4902, 1
  %t4904 = add i64 0, %t4903
  %t4905 = sext i32 2 to i64
  %t4906 = sub i64 %t4905, 1
  %t4907 = sext i32 2 to i64
  %t4908 = mul i64 1, %t4907
  %t4909 = mul i64 %t4906, %t4908
  %t4910 = add i64 %t4904, %t4909
  %t4911 = sext i32 2 to i64
  %t4912 = sub i64 %t4911, 1
  %t4913 = sext i32 2 to i64
  %t4914 = mul i64 1, %t4913
  %t4915 = sext i32 2 to i64
  %t4916 = mul i64 %t4914, %t4915
  %t4917 = mul i64 %t4912, %t4916
  %t4918 = add i64 %t4910, %t4917
  %t4919 = getelementptr i32, ptr %t28, i64 %t4918
  store i32 0, ptr %t4919
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t4920 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t4920, i32 958, i32 7)
  %t4921 = load i32, ptr %t57
  %t4922 = add i32 4, 4
  %t4923 = add i32 %t4922, 4
  %t4924 = add i32 %t4923, 4
  %t4925 = add i32 %t4924, 4
  %t4926 = add i32 %t4925, 4
  %t4927 = mul i32 8, 4
  %t4928 = add i32 %t4926, %t4927
  %t4929 = call ptr @col6forge_direct_read_stream_begin(i32 %t4921, i32 07, i32 %t4928)
  %t4930 = alloca ptr, i32 6
  %t4931 = getelementptr ptr, ptr %t4930, i32 0
  store ptr %t58, ptr %t4931
  %t4932 = getelementptr ptr, ptr %t4930, i32 1
  store ptr %t59, ptr %t4932
  %t4933 = getelementptr ptr, ptr %t4930, i32 2
  store ptr %t60, ptr %t4933
  %t4934 = getelementptr ptr, ptr %t4930, i32 3
  store ptr %t61, ptr %t4934
  %t4935 = getelementptr ptr, ptr %t4930, i32 4
  store ptr %t62, ptr %t4935
  %t4936 = getelementptr ptr, ptr %t4930, i32 5
  store ptr %t63, ptr %t4936
  %t4937 = getelementptr [7 x i8], ptr @str18, i32 0, i32 0
  %t4938 = alloca i32, i32 6
  %t4939 = getelementptr i32, ptr %t4938, i32 0
  store i32 0, ptr %t4939
  %t4940 = getelementptr i32, ptr %t4938, i32 1
  store i32 0, ptr %t4940
  %t4941 = getelementptr i32, ptr %t4938, i32 2
  store i32 0, ptr %t4941
  %t4942 = getelementptr i32, ptr %t4938, i32 3
  store i32 0, ptr %t4942
  %t4943 = getelementptr i32, ptr %t4938, i32 4
  store i32 0, ptr %t4943
  %t4944 = getelementptr i32, ptr %t4938, i32 5
  store i32 0, ptr %t4944
  call i32 @col6forge_read_direct_stream_typed(ptr %t4929, ptr %t4930, ptr %t4937, ptr %t4938, i32 6)
  call i32 @col6forge_read_direct_stream_n(ptr %t4929, i32 105, i32 0, i32 8, i32 1, ptr %t28)
  call i32 @col6forge_direct_read_stream_finish(ptr %t4929)
  call void @col6forge_clear_runtime_source_context()
  br label %bb493
bb493:
  %t4945 = load i32, ptr %t62
  %t4946 = icmp eq i32 %t4945, 07
  br i1 %t4946, label %if_then104, label %bb494
if_then104:
  %t4947 = load i32, ptr %t66
  %t4948 = mul i32 %t4947, 2
  store i32 %t4948, ptr %t66
  br label %bb494
bb494:
  %t4949 = sext i32 2 to i64
  %t4950 = sub i64 %t4949, 1
  %t4951 = mul i64 %t4950, 1
  %t4952 = add i64 0, %t4951
  %t4953 = sext i32 1 to i64
  %t4954 = sub i64 %t4953, 1
  %t4955 = sext i32 2 to i64
  %t4956 = mul i64 1, %t4955
  %t4957 = mul i64 %t4954, %t4956
  %t4958 = add i64 %t4952, %t4957
  %t4959 = sext i32 1 to i64
  %t4960 = sub i64 %t4959, 1
  %t4961 = sext i32 2 to i64
  %t4962 = mul i64 1, %t4961
  %t4963 = sext i32 2 to i64
  %t4964 = mul i64 %t4962, %t4963
  %t4965 = mul i64 %t4960, %t4964
  %t4966 = add i64 %t4958, %t4965
  %t4967 = getelementptr i32, ptr %t28, i64 %t4966
  %t4968 = load i32, ptr %t4967
  %t4969 = sub i32 0, 11
  %t4970 = icmp eq i32 %t4968, %t4969
  br i1 %t4970, label %if_then105, label %bb495
if_then105:
  %t4971 = load i32, ptr %t66
  %t4972 = mul i32 %t4971, 3
  store i32 %t4972, ptr %t66
  br label %bb495
bb495:
  %t4973 = sext i32 2 to i64
  %t4974 = sub i64 %t4973, 1
  %t4975 = mul i64 %t4974, 1
  %t4976 = add i64 0, %t4975
  %t4977 = sext i32 2 to i64
  %t4978 = sub i64 %t4977, 1
  %t4979 = sext i32 2 to i64
  %t4980 = mul i64 1, %t4979
  %t4981 = mul i64 %t4978, %t4980
  %t4982 = add i64 %t4976, %t4981
  %t4983 = sext i32 2 to i64
  %t4984 = sub i64 %t4983, 1
  %t4985 = sext i32 2 to i64
  %t4986 = mul i64 1, %t4985
  %t4987 = sext i32 2 to i64
  %t4988 = mul i64 %t4986, %t4987
  %t4989 = mul i64 %t4984, %t4988
  %t4990 = add i64 %t4982, %t4989
  %t4991 = getelementptr i32, ptr %t28, i64 %t4990
  %t4992 = load i32, ptr %t4991
  %t4993 = icmp eq i32 %t4992, 32767
  br i1 %t4993, label %if_then106, label %L40240
if_then106:
  %t4994 = load i32, ptr %t66
  %t4995 = mul i32 %t4994, 5
  store i32 %t4995, ptr %t66
  br label %L40240
L40240:
  %t4996 = load i32, ptr %t66
  %t4997 = sub i32 %t4996, 30
  %t4998 = icmp slt i32 %t4997, 0
  br i1 %t4998, label %L20240, label %arith_if_zero107
arith_if_zero107:
  %t4999 = icmp eq i32 %t4997, 0
  br i1 %t4999, label %L10240, label %L20240
L30240:
  %t5000 = load i32, ptr %t55
  %t5001 = add i32 %t5000, 1
  store i32 %t5001, ptr %t55
  br label %bb498
bb498:
  %t5002 = load i32, ptr %t52
  %t5003 = load i32, ptr %t64
  %t5004 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t5005 = alloca i32, i32 1
  %t5006 = getelementptr i32, ptr %t5005, i32 0
  store i32 %t5003, ptr %t5006
  %t5007 = alloca ptr, i32 1
  %t5008 = getelementptr ptr, ptr %t5007, i32 0
  store ptr %t5006, ptr %t5008
  %t5009 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5002, ptr %t5004, ptr %t5007, ptr %t5009, i32 1, i32 0)
  br label %bb499
bb499:
  %t5010 = load i32, ptr %t56
  %t5011 = icmp slt i32 %t5010, 0
  br i1 %t5011, label %L10240, label %arith_if_zero108
arith_if_zero108:
  %t5012 = icmp eq i32 %t5010, 0
  br i1 %t5012, label %L251, label %L20240
L10240:
  %t5013 = load i32, ptr %t53
  %t5014 = add i32 %t5013, 1
  store i32 %t5014, ptr %t53
  br label %bb501
bb501:
  %t5015 = load i32, ptr %t52
  %t5016 = load i32, ptr %t64
  %t5017 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t5018 = alloca i32, i32 1
  %t5019 = getelementptr i32, ptr %t5018, i32 0
  store i32 %t5016, ptr %t5019
  %t5020 = alloca ptr, i32 1
  %t5021 = getelementptr ptr, ptr %t5020, i32 0
  store ptr %t5019, ptr %t5021
  %t5022 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5015, ptr %t5017, ptr %t5020, ptr %t5022, i32 1, i32 0)
  br label %bb502
bb502:
  br label %L251
L20240:
  %t5023 = load i32, ptr %t54
  %t5024 = add i32 %t5023, 1
  store i32 %t5024, ptr %t54
  br label %bb504
bb504:
  %t5025 = load i32, ptr %t52
  %t5026 = load i32, ptr %t64
  %t5027 = load i32, ptr %t66
  %t5028 = load i32, ptr %t65
  %t5029 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t5030 = alloca i32, i32 3
  %t5031 = getelementptr i32, ptr %t5030, i32 0
  store i32 %t5026, ptr %t5031
  %t5032 = getelementptr i32, ptr %t5030, i32 1
  store i32 %t5027, ptr %t5032
  %t5033 = getelementptr i32, ptr %t5030, i32 2
  store i32 %t5028, ptr %t5033
  %t5034 = alloca ptr, i32 3
  %t5035 = getelementptr ptr, ptr %t5034, i32 0
  store ptr %t5031, ptr %t5035
  %t5036 = getelementptr ptr, ptr %t5034, i32 1
  store ptr %t5032, ptr %t5036
  %t5037 = getelementptr ptr, ptr %t5034, i32 2
  store ptr %t5033, ptr %t5037
  %t5038 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5025, ptr %t5029, ptr %t5034, ptr %t5038, i32 3, i32 0)
  br label %L251
L251:
  br label %bb506
bb506:
  store i32 25, ptr %t64
  %t5039 = load i32, ptr %t56
  %t5040 = icmp slt i32 %t5039, 0
  br i1 %t5040, label %L30250, label %arith_if_zero109
arith_if_zero109:
  %t5041 = icmp eq i32 %t5039, 0
  br i1 %t5041, label %L250, label %L30250
L250:
  br label %bb509
bb509:
  %t5042 = sext i32 2 to i64
  %t5043 = sub i64 %t5042, 1
  %t5044 = mul i64 %t5043, 1
  %t5045 = add i64 0, %t5044
  %t5046 = sext i32 1 to i64
  %t5047 = sub i64 %t5046, 1
  %t5048 = sext i32 2 to i64
  %t5049 = mul i64 1, %t5048
  %t5050 = mul i64 %t5047, %t5049
  %t5051 = add i64 %t5045, %t5050
  %t5052 = sext i32 1 to i64
  %t5053 = sub i64 %t5052, 1
  %t5054 = sext i32 2 to i64
  %t5055 = mul i64 1, %t5054
  %t5056 = sext i32 2 to i64
  %t5057 = mul i64 %t5055, %t5056
  %t5058 = mul i64 %t5053, %t5057
  %t5059 = add i64 %t5051, %t5058
  %t5060 = getelementptr float, ptr %t34, i64 %t5059
  store float 0.0, ptr %t5060
  %t5061 = sext i32 2 to i64
  %t5062 = sub i64 %t5061, 1
  %t5063 = mul i64 %t5062, 1
  %t5064 = add i64 0, %t5063
  %t5065 = sext i32 2 to i64
  %t5066 = sub i64 %t5065, 1
  %t5067 = sext i32 2 to i64
  %t5068 = mul i64 1, %t5067
  %t5069 = mul i64 %t5066, %t5068
  %t5070 = add i64 %t5064, %t5069
  %t5071 = sext i32 2 to i64
  %t5072 = sub i64 %t5071, 1
  %t5073 = sext i32 2 to i64
  %t5074 = mul i64 1, %t5073
  %t5075 = sext i32 2 to i64
  %t5076 = mul i64 %t5074, %t5075
  %t5077 = mul i64 %t5072, %t5076
  %t5078 = add i64 %t5070, %t5077
  %t5079 = getelementptr float, ptr %t34, i64 %t5078
  store float 0.0, ptr %t5079
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t5080 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t5080, i32 992, i32 7)
  %t5081 = load i32, ptr %t57
  %t5082 = add i32 4, 4
  %t5083 = add i32 %t5082, 4
  %t5084 = add i32 %t5083, 4
  %t5085 = add i32 %t5084, 4
  %t5086 = add i32 %t5085, 4
  %t5087 = mul i32 8, 4
  %t5088 = add i32 %t5086, %t5087
  %t5089 = call ptr @col6forge_direct_read_stream_begin(i32 %t5081, i32 08, i32 %t5088)
  %t5090 = alloca ptr, i32 6
  %t5091 = getelementptr ptr, ptr %t5090, i32 0
  store ptr %t58, ptr %t5091
  %t5092 = getelementptr ptr, ptr %t5090, i32 1
  store ptr %t59, ptr %t5092
  %t5093 = getelementptr ptr, ptr %t5090, i32 2
  store ptr %t60, ptr %t5093
  %t5094 = getelementptr ptr, ptr %t5090, i32 3
  store ptr %t61, ptr %t5094
  %t5095 = getelementptr ptr, ptr %t5090, i32 4
  store ptr %t62, ptr %t5095
  %t5096 = getelementptr ptr, ptr %t5090, i32 5
  store ptr %t63, ptr %t5096
  %t5097 = getelementptr [7 x i8], ptr @str18, i32 0, i32 0
  %t5098 = alloca i32, i32 6
  %t5099 = getelementptr i32, ptr %t5098, i32 0
  store i32 0, ptr %t5099
  %t5100 = getelementptr i32, ptr %t5098, i32 1
  store i32 0, ptr %t5100
  %t5101 = getelementptr i32, ptr %t5098, i32 2
  store i32 0, ptr %t5101
  %t5102 = getelementptr i32, ptr %t5098, i32 3
  store i32 0, ptr %t5102
  %t5103 = getelementptr i32, ptr %t5098, i32 4
  store i32 0, ptr %t5103
  %t5104 = getelementptr i32, ptr %t5098, i32 5
  store i32 0, ptr %t5104
  call i32 @col6forge_read_direct_stream_typed(ptr %t5089, ptr %t5090, ptr %t5097, ptr %t5098, i32 6)
  call i32 @col6forge_read_direct_stream_n(ptr %t5089, i32 102, i32 0, i32 8, i32 1, ptr %t34)
  call i32 @col6forge_direct_read_stream_finish(ptr %t5089)
  call void @col6forge_clear_runtime_source_context()
  br label %bb514
bb514:
  %t5105 = load i32, ptr %t62
  %t5106 = icmp eq i32 %t5105, 08
  br i1 %t5106, label %if_then110, label %bb515
if_then110:
  %t5107 = load i32, ptr %t66
  %t5108 = mul i32 %t5107, 2
  store i32 %t5108, ptr %t66
  br label %bb515
bb515:
  %t5109 = sext i32 2 to i64
  %t5110 = sub i64 %t5109, 1
  %t5111 = mul i64 %t5110, 1
  %t5112 = add i64 0, %t5111
  %t5113 = sext i32 1 to i64
  %t5114 = sub i64 %t5113, 1
  %t5115 = sext i32 2 to i64
  %t5116 = mul i64 1, %t5115
  %t5117 = mul i64 %t5114, %t5116
  %t5118 = add i64 %t5112, %t5117
  %t5119 = sext i32 1 to i64
  %t5120 = sub i64 %t5119, 1
  %t5121 = sext i32 2 to i64
  %t5122 = mul i64 1, %t5121
  %t5123 = sext i32 2 to i64
  %t5124 = mul i64 %t5122, %t5123
  %t5125 = mul i64 %t5120, %t5124
  %t5126 = add i64 %t5118, %t5125
  %t5127 = getelementptr float, ptr %t34, i64 %t5126
  %t5128 = load float, ptr %t5127
  %t5129 = fsub float 0.0, 1.1e1
  %t5130 = fcmp oeq float %t5128, %t5129
  br i1 %t5130, label %if_then111, label %bb516
if_then111:
  %t5131 = load i32, ptr %t66
  %t5132 = mul i32 %t5131, 3
  store i32 %t5132, ptr %t66
  br label %bb516
bb516:
  %t5133 = sext i32 2 to i64
  %t5134 = sub i64 %t5133, 1
  %t5135 = mul i64 %t5134, 1
  %t5136 = add i64 0, %t5135
  %t5137 = sext i32 2 to i64
  %t5138 = sub i64 %t5137, 1
  %t5139 = sext i32 2 to i64
  %t5140 = mul i64 1, %t5139
  %t5141 = mul i64 %t5138, %t5140
  %t5142 = add i64 %t5136, %t5141
  %t5143 = sext i32 2 to i64
  %t5144 = sub i64 %t5143, 1
  %t5145 = sext i32 2 to i64
  %t5146 = mul i64 1, %t5145
  %t5147 = sext i32 2 to i64
  %t5148 = mul i64 %t5146, %t5147
  %t5149 = mul i64 %t5144, %t5148
  %t5150 = add i64 %t5142, %t5149
  %t5151 = getelementptr float, ptr %t34, i64 %t5150
  %t5152 = load float, ptr %t5151
  %t5153 = fcmp oeq float %t5152, 3.2767e4
  br i1 %t5153, label %if_then112, label %L40250
if_then112:
  %t5154 = load i32, ptr %t66
  %t5155 = mul i32 %t5154, 5
  store i32 %t5155, ptr %t66
  br label %L40250
L40250:
  %t5156 = load i32, ptr %t66
  %t5157 = sub i32 %t5156, 30
  %t5158 = icmp slt i32 %t5157, 0
  br i1 %t5158, label %L20250, label %arith_if_zero113
arith_if_zero113:
  %t5159 = icmp eq i32 %t5157, 0
  br i1 %t5159, label %L10250, label %L20250
L30250:
  %t5160 = load i32, ptr %t55
  %t5161 = add i32 %t5160, 1
  store i32 %t5161, ptr %t55
  br label %bb519
bb519:
  %t5162 = load i32, ptr %t52
  %t5163 = load i32, ptr %t64
  %t5164 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t5165 = alloca i32, i32 1
  %t5166 = getelementptr i32, ptr %t5165, i32 0
  store i32 %t5163, ptr %t5166
  %t5167 = alloca ptr, i32 1
  %t5168 = getelementptr ptr, ptr %t5167, i32 0
  store ptr %t5166, ptr %t5168
  %t5169 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5162, ptr %t5164, ptr %t5167, ptr %t5169, i32 1, i32 0)
  br label %bb520
bb520:
  %t5170 = load i32, ptr %t56
  %t5171 = icmp slt i32 %t5170, 0
  br i1 %t5171, label %L10250, label %arith_if_zero114
arith_if_zero114:
  %t5172 = icmp eq i32 %t5170, 0
  br i1 %t5172, label %L261, label %L20250
L10250:
  %t5173 = load i32, ptr %t53
  %t5174 = add i32 %t5173, 1
  store i32 %t5174, ptr %t53
  br label %bb522
bb522:
  %t5175 = load i32, ptr %t52
  %t5176 = load i32, ptr %t64
  %t5177 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t5178 = alloca i32, i32 1
  %t5179 = getelementptr i32, ptr %t5178, i32 0
  store i32 %t5176, ptr %t5179
  %t5180 = alloca ptr, i32 1
  %t5181 = getelementptr ptr, ptr %t5180, i32 0
  store ptr %t5179, ptr %t5181
  %t5182 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5175, ptr %t5177, ptr %t5180, ptr %t5182, i32 1, i32 0)
  br label %bb523
bb523:
  br label %L261
L20250:
  %t5183 = load i32, ptr %t54
  %t5184 = add i32 %t5183, 1
  store i32 %t5184, ptr %t54
  br label %bb525
bb525:
  %t5185 = load i32, ptr %t52
  %t5186 = load i32, ptr %t64
  %t5187 = load i32, ptr %t66
  %t5188 = load i32, ptr %t65
  %t5189 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t5190 = alloca i32, i32 3
  %t5191 = getelementptr i32, ptr %t5190, i32 0
  store i32 %t5186, ptr %t5191
  %t5192 = getelementptr i32, ptr %t5190, i32 1
  store i32 %t5187, ptr %t5192
  %t5193 = getelementptr i32, ptr %t5190, i32 2
  store i32 %t5188, ptr %t5193
  %t5194 = alloca ptr, i32 3
  %t5195 = getelementptr ptr, ptr %t5194, i32 0
  store ptr %t5191, ptr %t5195
  %t5196 = getelementptr ptr, ptr %t5194, i32 1
  store ptr %t5192, ptr %t5196
  %t5197 = getelementptr ptr, ptr %t5194, i32 2
  store ptr %t5193, ptr %t5197
  %t5198 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5185, ptr %t5189, ptr %t5194, ptr %t5198, i32 3, i32 0)
  br label %L261
L261:
  br label %bb527
bb527:
  store i32 26, ptr %t64
  %t5199 = load i32, ptr %t56
  %t5200 = icmp slt i32 %t5199, 0
  br i1 %t5200, label %L30260, label %arith_if_zero115
arith_if_zero115:
  %t5201 = icmp eq i32 %t5199, 0
  br i1 %t5201, label %L260, label %L30260
L260:
  br label %bb530
bb530:
  %t5202 = sext i32 1 to i64
  %t5203 = sub i64 %t5202, 1
  %t5204 = mul i64 %t5203, 1
  %t5205 = add i64 0, %t5204
  %t5206 = sext i32 1 to i64
  %t5207 = sub i64 %t5206, 1
  %t5208 = sext i32 2 to i64
  %t5209 = mul i64 1, %t5208
  %t5210 = mul i64 %t5207, %t5209
  %t5211 = add i64 %t5205, %t5210
  %t5212 = sext i32 1 to i64
  %t5213 = sub i64 %t5212, 1
  %t5214 = sext i32 2 to i64
  %t5215 = mul i64 1, %t5214
  %t5216 = sext i32 2 to i64
  %t5217 = mul i64 %t5215, %t5216
  %t5218 = mul i64 %t5213, %t5217
  %t5219 = add i64 %t5211, %t5218
  %t5220 = getelementptr i32, ptr %t9, i64 %t5219
  %t5221 = zext i1 0 to i32
  store i32 %t5221, ptr %t5220
  %t5222 = sext i32 2 to i64
  %t5223 = sub i64 %t5222, 1
  %t5224 = mul i64 %t5223, 1
  %t5225 = add i64 0, %t5224
  %t5226 = sext i32 2 to i64
  %t5227 = sub i64 %t5226, 1
  %t5228 = sext i32 2 to i64
  %t5229 = mul i64 1, %t5228
  %t5230 = mul i64 %t5227, %t5229
  %t5231 = add i64 %t5225, %t5230
  %t5232 = sext i32 2 to i64
  %t5233 = sub i64 %t5232, 1
  %t5234 = sext i32 2 to i64
  %t5235 = mul i64 1, %t5234
  %t5236 = sext i32 2 to i64
  %t5237 = mul i64 %t5235, %t5236
  %t5238 = mul i64 %t5233, %t5237
  %t5239 = add i64 %t5231, %t5238
  %t5240 = getelementptr i32, ptr %t9, i64 %t5239
  %t5241 = zext i1 1 to i32
  store i32 %t5241, ptr %t5240
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t5242 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t5242, i32 1026, i32 7)
  %t5243 = load i32, ptr %t57
  %t5244 = add i32 4, 4
  %t5245 = add i32 %t5244, 4
  %t5246 = add i32 %t5245, 4
  %t5247 = add i32 %t5246, 4
  %t5248 = add i32 %t5247, 4
  %t5249 = mul i32 8, 4
  %t5250 = add i32 %t5248, %t5249
  %t5251 = call ptr @col6forge_direct_read_stream_begin(i32 %t5243, i32 09, i32 %t5250)
  %t5252 = alloca ptr, i32 6
  %t5253 = getelementptr ptr, ptr %t5252, i32 0
  store ptr %t58, ptr %t5253
  %t5254 = getelementptr ptr, ptr %t5252, i32 1
  store ptr %t59, ptr %t5254
  %t5255 = getelementptr ptr, ptr %t5252, i32 2
  store ptr %t60, ptr %t5255
  %t5256 = getelementptr ptr, ptr %t5252, i32 3
  store ptr %t61, ptr %t5256
  %t5257 = getelementptr ptr, ptr %t5252, i32 4
  store ptr %t62, ptr %t5257
  %t5258 = getelementptr ptr, ptr %t5252, i32 5
  store ptr %t63, ptr %t5258
  %t5259 = getelementptr [7 x i8], ptr @str18, i32 0, i32 0
  %t5260 = alloca i32, i32 6
  %t5261 = getelementptr i32, ptr %t5260, i32 0
  store i32 0, ptr %t5261
  %t5262 = getelementptr i32, ptr %t5260, i32 1
  store i32 0, ptr %t5262
  %t5263 = getelementptr i32, ptr %t5260, i32 2
  store i32 0, ptr %t5263
  %t5264 = getelementptr i32, ptr %t5260, i32 3
  store i32 0, ptr %t5264
  %t5265 = getelementptr i32, ptr %t5260, i32 4
  store i32 0, ptr %t5265
  %t5266 = getelementptr i32, ptr %t5260, i32 5
  store i32 0, ptr %t5266
  call i32 @col6forge_read_direct_stream_typed(ptr %t5251, ptr %t5252, ptr %t5259, ptr %t5260, i32 6)
  call i32 @col6forge_read_direct_stream_n(ptr %t5251, i32 108, i32 0, i32 8, i32 1, ptr %t9)
  call i32 @col6forge_direct_read_stream_finish(ptr %t5251)
  call void @col6forge_clear_runtime_source_context()
  br label %bb535
bb535:
  %t5267 = load i32, ptr %t62
  %t5268 = icmp eq i32 %t5267, 09
  br i1 %t5268, label %if_then116, label %bb536
if_then116:
  %t5269 = load i32, ptr %t66
  %t5270 = mul i32 %t5269, 2
  store i32 %t5270, ptr %t66
  br label %bb536
bb536:
  %t5271 = sext i32 1 to i64
  %t5272 = sub i64 %t5271, 1
  %t5273 = mul i64 %t5272, 1
  %t5274 = add i64 0, %t5273
  %t5275 = sext i32 1 to i64
  %t5276 = sub i64 %t5275, 1
  %t5277 = sext i32 2 to i64
  %t5278 = mul i64 1, %t5277
  %t5279 = mul i64 %t5276, %t5278
  %t5280 = add i64 %t5274, %t5279
  %t5281 = sext i32 1 to i64
  %t5282 = sub i64 %t5281, 1
  %t5283 = sext i32 2 to i64
  %t5284 = mul i64 1, %t5283
  %t5285 = sext i32 2 to i64
  %t5286 = mul i64 %t5284, %t5285
  %t5287 = mul i64 %t5282, %t5286
  %t5288 = add i64 %t5280, %t5287
  %t5289 = getelementptr i32, ptr %t9, i64 %t5288
  %t5290 = load i32, ptr %t5289
  %t5291 = trunc i32 %t5290 to i1
  br i1 %t5291, label %if_then117, label %bb537
if_then117:
  %t5292 = load i32, ptr %t66
  %t5293 = mul i32 %t5292, 3
  store i32 %t5293, ptr %t66
  br label %bb537
bb537:
  %t5294 = sext i32 2 to i64
  %t5295 = sub i64 %t5294, 1
  %t5296 = mul i64 %t5295, 1
  %t5297 = add i64 0, %t5296
  %t5298 = sext i32 2 to i64
  %t5299 = sub i64 %t5298, 1
  %t5300 = sext i32 2 to i64
  %t5301 = mul i64 1, %t5300
  %t5302 = mul i64 %t5299, %t5301
  %t5303 = add i64 %t5297, %t5302
  %t5304 = sext i32 2 to i64
  %t5305 = sub i64 %t5304, 1
  %t5306 = sext i32 2 to i64
  %t5307 = mul i64 1, %t5306
  %t5308 = sext i32 2 to i64
  %t5309 = mul i64 %t5307, %t5308
  %t5310 = mul i64 %t5305, %t5309
  %t5311 = add i64 %t5303, %t5310
  %t5312 = getelementptr i32, ptr %t9, i64 %t5311
  %t5313 = load i32, ptr %t5312
  %t5314 = trunc i32 %t5313 to i1
  %t5315 = xor i1 %t5314, true
  br i1 %t5315, label %if_then118, label %L40260
if_then118:
  %t5316 = load i32, ptr %t66
  %t5317 = mul i32 %t5316, 5
  store i32 %t5317, ptr %t66
  br label %L40260
L40260:
  %t5318 = load i32, ptr %t66
  %t5319 = sub i32 %t5318, 30
  %t5320 = icmp slt i32 %t5319, 0
  br i1 %t5320, label %L20260, label %arith_if_zero119
arith_if_zero119:
  %t5321 = icmp eq i32 %t5319, 0
  br i1 %t5321, label %L10260, label %L20260
L30260:
  %t5322 = load i32, ptr %t55
  %t5323 = add i32 %t5322, 1
  store i32 %t5323, ptr %t55
  br label %bb540
bb540:
  %t5324 = load i32, ptr %t52
  %t5325 = load i32, ptr %t64
  %t5326 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t5327 = alloca i32, i32 1
  %t5328 = getelementptr i32, ptr %t5327, i32 0
  store i32 %t5325, ptr %t5328
  %t5329 = alloca ptr, i32 1
  %t5330 = getelementptr ptr, ptr %t5329, i32 0
  store ptr %t5328, ptr %t5330
  %t5331 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5324, ptr %t5326, ptr %t5329, ptr %t5331, i32 1, i32 0)
  br label %bb541
bb541:
  %t5332 = load i32, ptr %t56
  %t5333 = icmp slt i32 %t5332, 0
  br i1 %t5333, label %L10260, label %arith_if_zero120
arith_if_zero120:
  %t5334 = icmp eq i32 %t5332, 0
  br i1 %t5334, label %L271, label %L20260
L10260:
  %t5335 = load i32, ptr %t53
  %t5336 = add i32 %t5335, 1
  store i32 %t5336, ptr %t53
  br label %bb543
bb543:
  %t5337 = load i32, ptr %t52
  %t5338 = load i32, ptr %t64
  %t5339 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t5340 = alloca i32, i32 1
  %t5341 = getelementptr i32, ptr %t5340, i32 0
  store i32 %t5338, ptr %t5341
  %t5342 = alloca ptr, i32 1
  %t5343 = getelementptr ptr, ptr %t5342, i32 0
  store ptr %t5341, ptr %t5343
  %t5344 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5337, ptr %t5339, ptr %t5342, ptr %t5344, i32 1, i32 0)
  br label %bb544
bb544:
  br label %L271
L20260:
  %t5345 = load i32, ptr %t54
  %t5346 = add i32 %t5345, 1
  store i32 %t5346, ptr %t54
  br label %bb546
bb546:
  %t5347 = load i32, ptr %t52
  %t5348 = load i32, ptr %t64
  %t5349 = load i32, ptr %t66
  %t5350 = load i32, ptr %t65
  %t5351 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t5352 = alloca i32, i32 3
  %t5353 = getelementptr i32, ptr %t5352, i32 0
  store i32 %t5348, ptr %t5353
  %t5354 = getelementptr i32, ptr %t5352, i32 1
  store i32 %t5349, ptr %t5354
  %t5355 = getelementptr i32, ptr %t5352, i32 2
  store i32 %t5350, ptr %t5355
  %t5356 = alloca ptr, i32 3
  %t5357 = getelementptr ptr, ptr %t5356, i32 0
  store ptr %t5353, ptr %t5357
  %t5358 = getelementptr ptr, ptr %t5356, i32 1
  store ptr %t5354, ptr %t5358
  %t5359 = getelementptr ptr, ptr %t5356, i32 2
  store ptr %t5355, ptr %t5359
  %t5360 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5347, ptr %t5351, ptr %t5356, ptr %t5360, i32 3, i32 0)
  br label %L271
L271:
  br label %bb548
bb548:
  store i32 27, ptr %t64
  %t5361 = load i32, ptr %t56
  %t5362 = icmp slt i32 %t5361, 0
  br i1 %t5362, label %L30270, label %arith_if_zero121
arith_if_zero121:
  %t5363 = icmp eq i32 %t5361, 0
  br i1 %t5363, label %L270, label %L30270
L270:
  br label %bb551
bb551:
  %t5364 = sext i32 2 to i64
  %t5365 = sub i64 %t5364, 1
  %t5366 = mul i64 %t5365, 1
  %t5367 = add i64 0, %t5366
  %t5368 = sext i32 1 to i64
  %t5369 = sub i64 %t5368, 1
  %t5370 = sext i32 2 to i64
  %t5371 = mul i64 1, %t5370
  %t5372 = mul i64 %t5369, %t5371
  %t5373 = add i64 %t5367, %t5372
  %t5374 = sext i32 1 to i64
  %t5375 = sub i64 %t5374, 1
  %t5376 = sext i32 2 to i64
  %t5377 = mul i64 1, %t5376
  %t5378 = sext i32 2 to i64
  %t5379 = mul i64 %t5377, %t5378
  %t5380 = mul i64 %t5375, %t5379
  %t5381 = add i64 %t5373, %t5380
  %t5382 = getelementptr i32, ptr %t28, i64 %t5381
  store i32 0, ptr %t5382
  %t5383 = sext i32 2 to i64
  %t5384 = sub i64 %t5383, 1
  %t5385 = mul i64 %t5384, 1
  %t5386 = add i64 0, %t5385
  %t5387 = sext i32 2 to i64
  %t5388 = sub i64 %t5387, 1
  %t5389 = sext i32 2 to i64
  %t5390 = mul i64 1, %t5389
  %t5391 = mul i64 %t5388, %t5390
  %t5392 = add i64 %t5386, %t5391
  %t5393 = sext i32 1 to i64
  %t5394 = sub i64 %t5393, 1
  %t5395 = sext i32 2 to i64
  %t5396 = mul i64 1, %t5395
  %t5397 = sext i32 2 to i64
  %t5398 = mul i64 %t5396, %t5397
  %t5399 = mul i64 %t5394, %t5398
  %t5400 = add i64 %t5392, %t5399
  %t5401 = getelementptr i32, ptr %t28, i64 %t5400
  store i32 0, ptr %t5401
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t5402 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t5402, i32 1066, i32 7)
  %t5403 = load i32, ptr %t57
  %t5404 = add i32 4, 4
  %t5405 = add i32 %t5404, 4
  %t5406 = add i32 %t5405, 4
  %t5407 = add i32 %t5406, 4
  %t5408 = add i32 %t5407, 4
  %t5409 = add i32 4, 4
  %t5410 = add i32 %t5409, 4
  %t5411 = add i32 %t5410, 4
  %t5412 = add i32 %t5411, 4
  %t5413 = add i32 %t5412, 4
  %t5414 = add i32 %t5413, 4
  %t5415 = add i32 %t5414, 4
  %t5416 = add i32 %t5408, %t5415
  %t5417 = call ptr @col6forge_direct_read_stream_begin(i32 %t5403, i32 10, i32 %t5416)
  %t5418 = sext i32 1 to i64
  %t5419 = sub i64 %t5418, 1
  %t5420 = mul i64 %t5419, 1
  %t5421 = add i64 0, %t5420
  %t5422 = sext i32 1 to i64
  %t5423 = sub i64 %t5422, 1
  %t5424 = sext i32 2 to i64
  %t5425 = mul i64 1, %t5424
  %t5426 = mul i64 %t5423, %t5425
  %t5427 = add i64 %t5421, %t5426
  %t5428 = sext i32 1 to i64
  %t5429 = sub i64 %t5428, 1
  %t5430 = sext i32 2 to i64
  %t5431 = mul i64 1, %t5430
  %t5432 = sext i32 2 to i64
  %t5433 = mul i64 %t5431, %t5432
  %t5434 = mul i64 %t5429, %t5433
  %t5435 = add i64 %t5427, %t5434
  %t5436 = getelementptr i32, ptr %t28, i64 %t5435
  %t5437 = sext i32 1 to i64
  %t5438 = sub i64 %t5437, 1
  %t5439 = mul i64 %t5438, 1
  %t5440 = add i64 0, %t5439
  %t5441 = sext i32 2 to i64
  %t5442 = sub i64 %t5441, 1
  %t5443 = sext i32 2 to i64
  %t5444 = mul i64 1, %t5443
  %t5445 = mul i64 %t5442, %t5444
  %t5446 = add i64 %t5440, %t5445
  %t5447 = sext i32 1 to i64
  %t5448 = sub i64 %t5447, 1
  %t5449 = sext i32 2 to i64
  %t5450 = mul i64 1, %t5449
  %t5451 = sext i32 2 to i64
  %t5452 = mul i64 %t5450, %t5451
  %t5453 = mul i64 %t5448, %t5452
  %t5454 = add i64 %t5446, %t5453
  %t5455 = getelementptr i32, ptr %t28, i64 %t5454
  %t5456 = sext i32 2 to i64
  %t5457 = sub i64 %t5456, 1
  %t5458 = mul i64 %t5457, 1
  %t5459 = add i64 0, %t5458
  %t5460 = sext i32 1 to i64
  %t5461 = sub i64 %t5460, 1
  %t5462 = sext i32 2 to i64
  %t5463 = mul i64 1, %t5462
  %t5464 = mul i64 %t5461, %t5463
  %t5465 = add i64 %t5459, %t5464
  %t5466 = sext i32 1 to i64
  %t5467 = sub i64 %t5466, 1
  %t5468 = sext i32 2 to i64
  %t5469 = mul i64 1, %t5468
  %t5470 = sext i32 2 to i64
  %t5471 = mul i64 %t5469, %t5470
  %t5472 = mul i64 %t5467, %t5471
  %t5473 = add i64 %t5465, %t5472
  %t5474 = getelementptr i32, ptr %t28, i64 %t5473
  %t5475 = sext i32 2 to i64
  %t5476 = sub i64 %t5475, 1
  %t5477 = mul i64 %t5476, 1
  %t5478 = add i64 0, %t5477
  %t5479 = sext i32 2 to i64
  %t5480 = sub i64 %t5479, 1
  %t5481 = sext i32 2 to i64
  %t5482 = mul i64 1, %t5481
  %t5483 = mul i64 %t5480, %t5482
  %t5484 = add i64 %t5478, %t5483
  %t5485 = sext i32 1 to i64
  %t5486 = sub i64 %t5485, 1
  %t5487 = sext i32 2 to i64
  %t5488 = mul i64 1, %t5487
  %t5489 = sext i32 2 to i64
  %t5490 = mul i64 %t5488, %t5489
  %t5491 = mul i64 %t5486, %t5490
  %t5492 = add i64 %t5484, %t5491
  %t5493 = getelementptr i32, ptr %t28, i64 %t5492
  %t5494 = sext i32 1 to i64
  %t5495 = sub i64 %t5494, 1
  %t5496 = mul i64 %t5495, 1
  %t5497 = add i64 0, %t5496
  %t5498 = sext i32 1 to i64
  %t5499 = sub i64 %t5498, 1
  %t5500 = sext i32 2 to i64
  %t5501 = mul i64 1, %t5500
  %t5502 = mul i64 %t5499, %t5501
  %t5503 = add i64 %t5497, %t5502
  %t5504 = sext i32 2 to i64
  %t5505 = sub i64 %t5504, 1
  %t5506 = sext i32 2 to i64
  %t5507 = mul i64 1, %t5506
  %t5508 = sext i32 2 to i64
  %t5509 = mul i64 %t5507, %t5508
  %t5510 = mul i64 %t5505, %t5509
  %t5511 = add i64 %t5503, %t5510
  %t5512 = getelementptr i32, ptr %t28, i64 %t5511
  %t5513 = sext i32 1 to i64
  %t5514 = sub i64 %t5513, 1
  %t5515 = mul i64 %t5514, 1
  %t5516 = add i64 0, %t5515
  %t5517 = sext i32 2 to i64
  %t5518 = sub i64 %t5517, 1
  %t5519 = sext i32 2 to i64
  %t5520 = mul i64 1, %t5519
  %t5521 = mul i64 %t5518, %t5520
  %t5522 = add i64 %t5516, %t5521
  %t5523 = sext i32 2 to i64
  %t5524 = sub i64 %t5523, 1
  %t5525 = sext i32 2 to i64
  %t5526 = mul i64 1, %t5525
  %t5527 = sext i32 2 to i64
  %t5528 = mul i64 %t5526, %t5527
  %t5529 = mul i64 %t5524, %t5528
  %t5530 = add i64 %t5522, %t5529
  %t5531 = getelementptr i32, ptr %t28, i64 %t5530
  %t5532 = sext i32 2 to i64
  %t5533 = sub i64 %t5532, 1
  %t5534 = mul i64 %t5533, 1
  %t5535 = add i64 0, %t5534
  %t5536 = sext i32 1 to i64
  %t5537 = sub i64 %t5536, 1
  %t5538 = sext i32 2 to i64
  %t5539 = mul i64 1, %t5538
  %t5540 = mul i64 %t5537, %t5539
  %t5541 = add i64 %t5535, %t5540
  %t5542 = sext i32 2 to i64
  %t5543 = sub i64 %t5542, 1
  %t5544 = sext i32 2 to i64
  %t5545 = mul i64 1, %t5544
  %t5546 = sext i32 2 to i64
  %t5547 = mul i64 %t5545, %t5546
  %t5548 = mul i64 %t5543, %t5547
  %t5549 = add i64 %t5541, %t5548
  %t5550 = getelementptr i32, ptr %t28, i64 %t5549
  %t5551 = sext i32 2 to i64
  %t5552 = sub i64 %t5551, 1
  %t5553 = mul i64 %t5552, 1
  %t5554 = add i64 0, %t5553
  %t5555 = sext i32 2 to i64
  %t5556 = sub i64 %t5555, 1
  %t5557 = sext i32 2 to i64
  %t5558 = mul i64 1, %t5557
  %t5559 = mul i64 %t5556, %t5558
  %t5560 = add i64 %t5554, %t5559
  %t5561 = sext i32 2 to i64
  %t5562 = sub i64 %t5561, 1
  %t5563 = sext i32 2 to i64
  %t5564 = mul i64 1, %t5563
  %t5565 = sext i32 2 to i64
  %t5566 = mul i64 %t5564, %t5565
  %t5567 = mul i64 %t5562, %t5566
  %t5568 = add i64 %t5560, %t5567
  %t5569 = getelementptr i32, ptr %t28, i64 %t5568
  %t5570 = alloca ptr, i32 14
  %t5571 = getelementptr ptr, ptr %t5570, i32 0
  store ptr %t58, ptr %t5571
  %t5572 = getelementptr ptr, ptr %t5570, i32 1
  store ptr %t59, ptr %t5572
  %t5573 = getelementptr ptr, ptr %t5570, i32 2
  store ptr %t60, ptr %t5573
  %t5574 = getelementptr ptr, ptr %t5570, i32 3
  store ptr %t61, ptr %t5574
  %t5575 = getelementptr ptr, ptr %t5570, i32 4
  store ptr %t62, ptr %t5575
  %t5576 = getelementptr ptr, ptr %t5570, i32 5
  store ptr %t63, ptr %t5576
  %t5577 = getelementptr ptr, ptr %t5570, i32 6
  store ptr %t5436, ptr %t5577
  %t5578 = getelementptr ptr, ptr %t5570, i32 7
  store ptr %t5455, ptr %t5578
  %t5579 = getelementptr ptr, ptr %t5570, i32 8
  store ptr %t5474, ptr %t5579
  %t5580 = getelementptr ptr, ptr %t5570, i32 9
  store ptr %t5493, ptr %t5580
  %t5581 = getelementptr ptr, ptr %t5570, i32 10
  store ptr %t5512, ptr %t5581
  %t5582 = getelementptr ptr, ptr %t5570, i32 11
  store ptr %t5531, ptr %t5582
  %t5583 = getelementptr ptr, ptr %t5570, i32 12
  store ptr %t5550, ptr %t5583
  %t5584 = getelementptr ptr, ptr %t5570, i32 13
  store ptr %t5569, ptr %t5584
  %t5585 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t5586 = alloca i32, i32 14
  %t5587 = getelementptr i32, ptr %t5586, i32 0
  store i32 0, ptr %t5587
  %t5588 = getelementptr i32, ptr %t5586, i32 1
  store i32 0, ptr %t5588
  %t5589 = getelementptr i32, ptr %t5586, i32 2
  store i32 0, ptr %t5589
  %t5590 = getelementptr i32, ptr %t5586, i32 3
  store i32 0, ptr %t5590
  %t5591 = getelementptr i32, ptr %t5586, i32 4
  store i32 0, ptr %t5591
  %t5592 = getelementptr i32, ptr %t5586, i32 5
  store i32 0, ptr %t5592
  %t5593 = getelementptr i32, ptr %t5586, i32 6
  store i32 0, ptr %t5593
  %t5594 = getelementptr i32, ptr %t5586, i32 7
  store i32 0, ptr %t5594
  %t5595 = getelementptr i32, ptr %t5586, i32 8
  store i32 0, ptr %t5595
  %t5596 = getelementptr i32, ptr %t5586, i32 9
  store i32 0, ptr %t5596
  %t5597 = getelementptr i32, ptr %t5586, i32 10
  store i32 0, ptr %t5597
  %t5598 = getelementptr i32, ptr %t5586, i32 11
  store i32 0, ptr %t5598
  %t5599 = getelementptr i32, ptr %t5586, i32 12
  store i32 0, ptr %t5599
  %t5600 = getelementptr i32, ptr %t5586, i32 13
  store i32 0, ptr %t5600
  call i32 @col6forge_read_direct_stream_typed(ptr %t5417, ptr %t5570, ptr %t5585, ptr %t5586, i32 14)
  call i32 @col6forge_direct_read_stream_finish(ptr %t5417)
  call void @col6forge_clear_runtime_source_context()
  br label %bb556
bb556:
  %t5601 = load i32, ptr %t62
  %t5602 = icmp eq i32 %t5601, 10
  br i1 %t5602, label %if_then122, label %bb557
if_then122:
  %t5603 = load i32, ptr %t66
  %t5604 = mul i32 %t5603, 2
  store i32 %t5604, ptr %t66
  br label %bb557
bb557:
  %t5605 = sext i32 2 to i64
  %t5606 = sub i64 %t5605, 1
  %t5607 = mul i64 %t5606, 1
  %t5608 = add i64 0, %t5607
  %t5609 = sext i32 1 to i64
  %t5610 = sub i64 %t5609, 1
  %t5611 = sext i32 2 to i64
  %t5612 = mul i64 1, %t5611
  %t5613 = mul i64 %t5610, %t5612
  %t5614 = add i64 %t5608, %t5613
  %t5615 = sext i32 1 to i64
  %t5616 = sub i64 %t5615, 1
  %t5617 = sext i32 2 to i64
  %t5618 = mul i64 1, %t5617
  %t5619 = sext i32 2 to i64
  %t5620 = mul i64 %t5618, %t5619
  %t5621 = mul i64 %t5616, %t5620
  %t5622 = add i64 %t5614, %t5621
  %t5623 = getelementptr i32, ptr %t28, i64 %t5622
  %t5624 = load i32, ptr %t5623
  %t5625 = icmp eq i32 %t5624, 777
  br i1 %t5625, label %if_then123, label %bb558
if_then123:
  %t5626 = load i32, ptr %t66
  %t5627 = mul i32 %t5626, 3
  store i32 %t5627, ptr %t66
  br label %bb558
bb558:
  %t5628 = sext i32 2 to i64
  %t5629 = sub i64 %t5628, 1
  %t5630 = mul i64 %t5629, 1
  %t5631 = add i64 0, %t5630
  %t5632 = sext i32 2 to i64
  %t5633 = sub i64 %t5632, 1
  %t5634 = sext i32 2 to i64
  %t5635 = mul i64 1, %t5634
  %t5636 = mul i64 %t5633, %t5635
  %t5637 = add i64 %t5631, %t5636
  %t5638 = sext i32 1 to i64
  %t5639 = sub i64 %t5638, 1
  %t5640 = sext i32 2 to i64
  %t5641 = mul i64 1, %t5640
  %t5642 = sext i32 2 to i64
  %t5643 = mul i64 %t5641, %t5642
  %t5644 = mul i64 %t5639, %t5643
  %t5645 = add i64 %t5637, %t5644
  %t5646 = getelementptr i32, ptr %t28, i64 %t5645
  %t5647 = load i32, ptr %t5646
  %t5648 = sub i32 0, 32767
  %t5649 = icmp eq i32 %t5647, %t5648
  br i1 %t5649, label %if_then124, label %L40270
if_then124:
  %t5650 = load i32, ptr %t66
  %t5651 = mul i32 %t5650, 5
  store i32 %t5651, ptr %t66
  br label %L40270
L40270:
  %t5652 = load i32, ptr %t66
  %t5653 = sub i32 %t5652, 30
  %t5654 = icmp slt i32 %t5653, 0
  br i1 %t5654, label %L20270, label %arith_if_zero125
arith_if_zero125:
  %t5655 = icmp eq i32 %t5653, 0
  br i1 %t5655, label %L10270, label %L20270
L30270:
  %t5656 = load i32, ptr %t55
  %t5657 = add i32 %t5656, 1
  store i32 %t5657, ptr %t55
  br label %bb561
bb561:
  %t5658 = load i32, ptr %t52
  %t5659 = load i32, ptr %t64
  %t5660 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t5661 = alloca i32, i32 1
  %t5662 = getelementptr i32, ptr %t5661, i32 0
  store i32 %t5659, ptr %t5662
  %t5663 = alloca ptr, i32 1
  %t5664 = getelementptr ptr, ptr %t5663, i32 0
  store ptr %t5662, ptr %t5664
  %t5665 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5658, ptr %t5660, ptr %t5663, ptr %t5665, i32 1, i32 0)
  br label %bb562
bb562:
  %t5666 = load i32, ptr %t56
  %t5667 = icmp slt i32 %t5666, 0
  br i1 %t5667, label %L10270, label %arith_if_zero126
arith_if_zero126:
  %t5668 = icmp eq i32 %t5666, 0
  br i1 %t5668, label %L281, label %L20270
L10270:
  %t5669 = load i32, ptr %t53
  %t5670 = add i32 %t5669, 1
  store i32 %t5670, ptr %t53
  br label %bb564
bb564:
  %t5671 = load i32, ptr %t52
  %t5672 = load i32, ptr %t64
  %t5673 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t5674 = alloca i32, i32 1
  %t5675 = getelementptr i32, ptr %t5674, i32 0
  store i32 %t5672, ptr %t5675
  %t5676 = alloca ptr, i32 1
  %t5677 = getelementptr ptr, ptr %t5676, i32 0
  store ptr %t5675, ptr %t5677
  %t5678 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5671, ptr %t5673, ptr %t5676, ptr %t5678, i32 1, i32 0)
  br label %bb565
bb565:
  br label %L281
L20270:
  %t5679 = load i32, ptr %t54
  %t5680 = add i32 %t5679, 1
  store i32 %t5680, ptr %t54
  br label %bb567
bb567:
  %t5681 = load i32, ptr %t52
  %t5682 = load i32, ptr %t64
  %t5683 = load i32, ptr %t66
  %t5684 = load i32, ptr %t65
  %t5685 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t5686 = alloca i32, i32 3
  %t5687 = getelementptr i32, ptr %t5686, i32 0
  store i32 %t5682, ptr %t5687
  %t5688 = getelementptr i32, ptr %t5686, i32 1
  store i32 %t5683, ptr %t5688
  %t5689 = getelementptr i32, ptr %t5686, i32 2
  store i32 %t5684, ptr %t5689
  %t5690 = alloca ptr, i32 3
  %t5691 = getelementptr ptr, ptr %t5690, i32 0
  store ptr %t5687, ptr %t5691
  %t5692 = getelementptr ptr, ptr %t5690, i32 1
  store ptr %t5688, ptr %t5692
  %t5693 = getelementptr ptr, ptr %t5690, i32 2
  store ptr %t5689, ptr %t5693
  %t5694 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5681, ptr %t5685, ptr %t5690, ptr %t5694, i32 3, i32 0)
  br label %L281
L281:
  br label %bb569
bb569:
  store i32 28, ptr %t64
  %t5695 = load i32, ptr %t56
  %t5696 = icmp slt i32 %t5695, 0
  br i1 %t5696, label %L30280, label %arith_if_zero127
arith_if_zero127:
  %t5697 = icmp eq i32 %t5695, 0
  br i1 %t5697, label %L280, label %L30280
L280:
  br label %bb572
bb572:
  %t5698 = sext i32 1 to i64
  %t5699 = sub i64 %t5698, 1
  %t5700 = mul i64 %t5699, 1
  %t5701 = add i64 0, %t5700
  %t5702 = sext i32 2 to i64
  %t5703 = sub i64 %t5702, 1
  %t5704 = sext i32 2 to i64
  %t5705 = mul i64 1, %t5704
  %t5706 = mul i64 %t5703, %t5705
  %t5707 = add i64 %t5701, %t5706
  %t5708 = sext i32 1 to i64
  %t5709 = sub i64 %t5708, 1
  %t5710 = sext i32 2 to i64
  %t5711 = mul i64 1, %t5710
  %t5712 = sext i32 2 to i64
  %t5713 = mul i64 %t5711, %t5712
  %t5714 = mul i64 %t5709, %t5713
  %t5715 = add i64 %t5707, %t5714
  %t5716 = getelementptr float, ptr %t34, i64 %t5715
  store float 0.0, ptr %t5716
  %t5717 = sext i32 1 to i64
  %t5718 = sub i64 %t5717, 1
  %t5719 = mul i64 %t5718, 1
  %t5720 = add i64 0, %t5719
  %t5721 = sext i32 2 to i64
  %t5722 = sub i64 %t5721, 1
  %t5723 = sext i32 2 to i64
  %t5724 = mul i64 1, %t5723
  %t5725 = mul i64 %t5722, %t5724
  %t5726 = add i64 %t5720, %t5725
  %t5727 = sext i32 2 to i64
  %t5728 = sub i64 %t5727, 1
  %t5729 = sext i32 2 to i64
  %t5730 = mul i64 1, %t5729
  %t5731 = sext i32 2 to i64
  %t5732 = mul i64 %t5730, %t5731
  %t5733 = mul i64 %t5728, %t5732
  %t5734 = add i64 %t5726, %t5733
  %t5735 = getelementptr float, ptr %t34, i64 %t5734
  store float 0.0, ptr %t5735
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t5736 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t5736, i32 1110, i32 7)
  %t5737 = load i32, ptr %t57
  %t5738 = add i32 4, 4
  %t5739 = add i32 %t5738, 4
  %t5740 = add i32 %t5739, 4
  %t5741 = add i32 %t5740, 4
  %t5742 = add i32 %t5741, 4
  %t5743 = add i32 4, 4
  %t5744 = add i32 %t5743, 4
  %t5745 = add i32 %t5744, 4
  %t5746 = add i32 %t5745, 4
  %t5747 = add i32 %t5746, 4
  %t5748 = add i32 %t5747, 4
  %t5749 = add i32 %t5748, 4
  %t5750 = add i32 %t5742, %t5749
  %t5751 = call ptr @col6forge_direct_read_stream_begin(i32 %t5737, i32 11, i32 %t5750)
  %t5752 = sext i32 1 to i64
  %t5753 = sub i64 %t5752, 1
  %t5754 = mul i64 %t5753, 1
  %t5755 = add i64 0, %t5754
  %t5756 = sext i32 1 to i64
  %t5757 = sub i64 %t5756, 1
  %t5758 = sext i32 2 to i64
  %t5759 = mul i64 1, %t5758
  %t5760 = mul i64 %t5757, %t5759
  %t5761 = add i64 %t5755, %t5760
  %t5762 = sext i32 1 to i64
  %t5763 = sub i64 %t5762, 1
  %t5764 = sext i32 2 to i64
  %t5765 = mul i64 1, %t5764
  %t5766 = sext i32 2 to i64
  %t5767 = mul i64 %t5765, %t5766
  %t5768 = mul i64 %t5763, %t5767
  %t5769 = add i64 %t5761, %t5768
  %t5770 = getelementptr float, ptr %t34, i64 %t5769
  %t5771 = sext i32 2 to i64
  %t5772 = sub i64 %t5771, 1
  %t5773 = mul i64 %t5772, 1
  %t5774 = add i64 0, %t5773
  %t5775 = sext i32 1 to i64
  %t5776 = sub i64 %t5775, 1
  %t5777 = sext i32 2 to i64
  %t5778 = mul i64 1, %t5777
  %t5779 = mul i64 %t5776, %t5778
  %t5780 = add i64 %t5774, %t5779
  %t5781 = sext i32 1 to i64
  %t5782 = sub i64 %t5781, 1
  %t5783 = sext i32 2 to i64
  %t5784 = mul i64 1, %t5783
  %t5785 = sext i32 2 to i64
  %t5786 = mul i64 %t5784, %t5785
  %t5787 = mul i64 %t5782, %t5786
  %t5788 = add i64 %t5780, %t5787
  %t5789 = getelementptr float, ptr %t34, i64 %t5788
  %t5790 = sext i32 1 to i64
  %t5791 = sub i64 %t5790, 1
  %t5792 = mul i64 %t5791, 1
  %t5793 = add i64 0, %t5792
  %t5794 = sext i32 2 to i64
  %t5795 = sub i64 %t5794, 1
  %t5796 = sext i32 2 to i64
  %t5797 = mul i64 1, %t5796
  %t5798 = mul i64 %t5795, %t5797
  %t5799 = add i64 %t5793, %t5798
  %t5800 = sext i32 1 to i64
  %t5801 = sub i64 %t5800, 1
  %t5802 = sext i32 2 to i64
  %t5803 = mul i64 1, %t5802
  %t5804 = sext i32 2 to i64
  %t5805 = mul i64 %t5803, %t5804
  %t5806 = mul i64 %t5801, %t5805
  %t5807 = add i64 %t5799, %t5806
  %t5808 = getelementptr float, ptr %t34, i64 %t5807
  %t5809 = sext i32 2 to i64
  %t5810 = sub i64 %t5809, 1
  %t5811 = mul i64 %t5810, 1
  %t5812 = add i64 0, %t5811
  %t5813 = sext i32 2 to i64
  %t5814 = sub i64 %t5813, 1
  %t5815 = sext i32 2 to i64
  %t5816 = mul i64 1, %t5815
  %t5817 = mul i64 %t5814, %t5816
  %t5818 = add i64 %t5812, %t5817
  %t5819 = sext i32 1 to i64
  %t5820 = sub i64 %t5819, 1
  %t5821 = sext i32 2 to i64
  %t5822 = mul i64 1, %t5821
  %t5823 = sext i32 2 to i64
  %t5824 = mul i64 %t5822, %t5823
  %t5825 = mul i64 %t5820, %t5824
  %t5826 = add i64 %t5818, %t5825
  %t5827 = getelementptr float, ptr %t34, i64 %t5826
  %t5828 = sext i32 1 to i64
  %t5829 = sub i64 %t5828, 1
  %t5830 = mul i64 %t5829, 1
  %t5831 = add i64 0, %t5830
  %t5832 = sext i32 1 to i64
  %t5833 = sub i64 %t5832, 1
  %t5834 = sext i32 2 to i64
  %t5835 = mul i64 1, %t5834
  %t5836 = mul i64 %t5833, %t5835
  %t5837 = add i64 %t5831, %t5836
  %t5838 = sext i32 2 to i64
  %t5839 = sub i64 %t5838, 1
  %t5840 = sext i32 2 to i64
  %t5841 = mul i64 1, %t5840
  %t5842 = sext i32 2 to i64
  %t5843 = mul i64 %t5841, %t5842
  %t5844 = mul i64 %t5839, %t5843
  %t5845 = add i64 %t5837, %t5844
  %t5846 = getelementptr float, ptr %t34, i64 %t5845
  %t5847 = sext i32 2 to i64
  %t5848 = sub i64 %t5847, 1
  %t5849 = mul i64 %t5848, 1
  %t5850 = add i64 0, %t5849
  %t5851 = sext i32 1 to i64
  %t5852 = sub i64 %t5851, 1
  %t5853 = sext i32 2 to i64
  %t5854 = mul i64 1, %t5853
  %t5855 = mul i64 %t5852, %t5854
  %t5856 = add i64 %t5850, %t5855
  %t5857 = sext i32 2 to i64
  %t5858 = sub i64 %t5857, 1
  %t5859 = sext i32 2 to i64
  %t5860 = mul i64 1, %t5859
  %t5861 = sext i32 2 to i64
  %t5862 = mul i64 %t5860, %t5861
  %t5863 = mul i64 %t5858, %t5862
  %t5864 = add i64 %t5856, %t5863
  %t5865 = getelementptr float, ptr %t34, i64 %t5864
  %t5866 = sext i32 1 to i64
  %t5867 = sub i64 %t5866, 1
  %t5868 = mul i64 %t5867, 1
  %t5869 = add i64 0, %t5868
  %t5870 = sext i32 2 to i64
  %t5871 = sub i64 %t5870, 1
  %t5872 = sext i32 2 to i64
  %t5873 = mul i64 1, %t5872
  %t5874 = mul i64 %t5871, %t5873
  %t5875 = add i64 %t5869, %t5874
  %t5876 = sext i32 2 to i64
  %t5877 = sub i64 %t5876, 1
  %t5878 = sext i32 2 to i64
  %t5879 = mul i64 1, %t5878
  %t5880 = sext i32 2 to i64
  %t5881 = mul i64 %t5879, %t5880
  %t5882 = mul i64 %t5877, %t5881
  %t5883 = add i64 %t5875, %t5882
  %t5884 = getelementptr float, ptr %t34, i64 %t5883
  %t5885 = sext i32 2 to i64
  %t5886 = sub i64 %t5885, 1
  %t5887 = mul i64 %t5886, 1
  %t5888 = add i64 0, %t5887
  %t5889 = sext i32 2 to i64
  %t5890 = sub i64 %t5889, 1
  %t5891 = sext i32 2 to i64
  %t5892 = mul i64 1, %t5891
  %t5893 = mul i64 %t5890, %t5892
  %t5894 = add i64 %t5888, %t5893
  %t5895 = sext i32 2 to i64
  %t5896 = sub i64 %t5895, 1
  %t5897 = sext i32 2 to i64
  %t5898 = mul i64 1, %t5897
  %t5899 = sext i32 2 to i64
  %t5900 = mul i64 %t5898, %t5899
  %t5901 = mul i64 %t5896, %t5900
  %t5902 = add i64 %t5894, %t5901
  %t5903 = getelementptr float, ptr %t34, i64 %t5902
  %t5904 = alloca ptr, i32 14
  %t5905 = getelementptr ptr, ptr %t5904, i32 0
  store ptr %t58, ptr %t5905
  %t5906 = getelementptr ptr, ptr %t5904, i32 1
  store ptr %t59, ptr %t5906
  %t5907 = getelementptr ptr, ptr %t5904, i32 2
  store ptr %t60, ptr %t5907
  %t5908 = getelementptr ptr, ptr %t5904, i32 3
  store ptr %t61, ptr %t5908
  %t5909 = getelementptr ptr, ptr %t5904, i32 4
  store ptr %t62, ptr %t5909
  %t5910 = getelementptr ptr, ptr %t5904, i32 5
  store ptr %t63, ptr %t5910
  %t5911 = getelementptr ptr, ptr %t5904, i32 6
  store ptr %t5770, ptr %t5911
  %t5912 = getelementptr ptr, ptr %t5904, i32 7
  store ptr %t5789, ptr %t5912
  %t5913 = getelementptr ptr, ptr %t5904, i32 8
  store ptr %t5808, ptr %t5913
  %t5914 = getelementptr ptr, ptr %t5904, i32 9
  store ptr %t5827, ptr %t5914
  %t5915 = getelementptr ptr, ptr %t5904, i32 10
  store ptr %t5846, ptr %t5915
  %t5916 = getelementptr ptr, ptr %t5904, i32 11
  store ptr %t5865, ptr %t5916
  %t5917 = getelementptr ptr, ptr %t5904, i32 12
  store ptr %t5884, ptr %t5917
  %t5918 = getelementptr ptr, ptr %t5904, i32 13
  store ptr %t5903, ptr %t5918
  %t5919 = getelementptr [15 x i8], ptr @str16, i32 0, i32 0
  %t5920 = alloca i32, i32 14
  %t5921 = getelementptr i32, ptr %t5920, i32 0
  store i32 0, ptr %t5921
  %t5922 = getelementptr i32, ptr %t5920, i32 1
  store i32 0, ptr %t5922
  %t5923 = getelementptr i32, ptr %t5920, i32 2
  store i32 0, ptr %t5923
  %t5924 = getelementptr i32, ptr %t5920, i32 3
  store i32 0, ptr %t5924
  %t5925 = getelementptr i32, ptr %t5920, i32 4
  store i32 0, ptr %t5925
  %t5926 = getelementptr i32, ptr %t5920, i32 5
  store i32 0, ptr %t5926
  %t5927 = getelementptr i32, ptr %t5920, i32 6
  store i32 0, ptr %t5927
  %t5928 = getelementptr i32, ptr %t5920, i32 7
  store i32 0, ptr %t5928
  %t5929 = getelementptr i32, ptr %t5920, i32 8
  store i32 0, ptr %t5929
  %t5930 = getelementptr i32, ptr %t5920, i32 9
  store i32 0, ptr %t5930
  %t5931 = getelementptr i32, ptr %t5920, i32 10
  store i32 0, ptr %t5931
  %t5932 = getelementptr i32, ptr %t5920, i32 11
  store i32 0, ptr %t5932
  %t5933 = getelementptr i32, ptr %t5920, i32 12
  store i32 0, ptr %t5933
  %t5934 = getelementptr i32, ptr %t5920, i32 13
  store i32 0, ptr %t5934
  call i32 @col6forge_read_direct_stream_typed(ptr %t5751, ptr %t5904, ptr %t5919, ptr %t5920, i32 14)
  call i32 @col6forge_direct_read_stream_finish(ptr %t5751)
  call void @col6forge_clear_runtime_source_context()
  br label %bb577
bb577:
  %t5935 = load i32, ptr %t62
  %t5936 = icmp eq i32 %t5935, 11
  br i1 %t5936, label %if_then128, label %bb578
if_then128:
  %t5937 = load i32, ptr %t66
  %t5938 = mul i32 %t5937, 2
  store i32 %t5938, ptr %t66
  br label %bb578
bb578:
  %t5939 = sext i32 1 to i64
  %t5940 = sub i64 %t5939, 1
  %t5941 = mul i64 %t5940, 1
  %t5942 = add i64 0, %t5941
  %t5943 = sext i32 2 to i64
  %t5944 = sub i64 %t5943, 1
  %t5945 = sext i32 2 to i64
  %t5946 = mul i64 1, %t5945
  %t5947 = mul i64 %t5944, %t5946
  %t5948 = add i64 %t5942, %t5947
  %t5949 = sext i32 1 to i64
  %t5950 = sub i64 %t5949, 1
  %t5951 = sext i32 2 to i64
  %t5952 = mul i64 1, %t5951
  %t5953 = sext i32 2 to i64
  %t5954 = mul i64 %t5952, %t5953
  %t5955 = mul i64 %t5950, %t5954
  %t5956 = add i64 %t5948, %t5955
  %t5957 = getelementptr float, ptr %t34, i64 %t5956
  %t5958 = load float, ptr %t5957
  %t5959 = fcmp oeq float %t5958, 7.769999980926514e0
  br i1 %t5959, label %if_then129, label %bb579
if_then129:
  %t5960 = load i32, ptr %t66
  %t5961 = mul i32 %t5960, 3
  store i32 %t5961, ptr %t66
  br label %bb579
bb579:
  %t5962 = sext i32 1 to i64
  %t5963 = sub i64 %t5962, 1
  %t5964 = mul i64 %t5963, 1
  %t5965 = add i64 0, %t5964
  %t5966 = sext i32 2 to i64
  %t5967 = sub i64 %t5966, 1
  %t5968 = sext i32 2 to i64
  %t5969 = mul i64 1, %t5968
  %t5970 = mul i64 %t5967, %t5969
  %t5971 = add i64 %t5965, %t5970
  %t5972 = sext i32 2 to i64
  %t5973 = sub i64 %t5972, 1
  %t5974 = sext i32 2 to i64
  %t5975 = mul i64 1, %t5974
  %t5976 = sext i32 2 to i64
  %t5977 = mul i64 %t5975, %t5976
  %t5978 = mul i64 %t5973, %t5977
  %t5979 = add i64 %t5971, %t5978
  %t5980 = getelementptr float, ptr %t34, i64 %t5979
  %t5981 = load float, ptr %t5980
  %t5982 = fsub float 0.0, 3.2767e4
  %t5983 = fcmp oeq float %t5981, %t5982
  br i1 %t5983, label %if_then130, label %L40280
if_then130:
  %t5984 = load i32, ptr %t66
  %t5985 = mul i32 %t5984, 5
  store i32 %t5985, ptr %t66
  br label %L40280
L40280:
  %t5986 = load i32, ptr %t66
  %t5987 = sub i32 %t5986, 30
  %t5988 = icmp slt i32 %t5987, 0
  br i1 %t5988, label %L20280, label %arith_if_zero131
arith_if_zero131:
  %t5989 = icmp eq i32 %t5987, 0
  br i1 %t5989, label %L10280, label %L20280
L30280:
  %t5990 = load i32, ptr %t55
  %t5991 = add i32 %t5990, 1
  store i32 %t5991, ptr %t55
  br label %bb582
bb582:
  %t5992 = load i32, ptr %t52
  %t5993 = load i32, ptr %t64
  %t5994 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t5995 = alloca i32, i32 1
  %t5996 = getelementptr i32, ptr %t5995, i32 0
  store i32 %t5993, ptr %t5996
  %t5997 = alloca ptr, i32 1
  %t5998 = getelementptr ptr, ptr %t5997, i32 0
  store ptr %t5996, ptr %t5998
  %t5999 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t5992, ptr %t5994, ptr %t5997, ptr %t5999, i32 1, i32 0)
  br label %bb583
bb583:
  %t6000 = load i32, ptr %t56
  %t6001 = icmp slt i32 %t6000, 0
  br i1 %t6001, label %L10280, label %arith_if_zero132
arith_if_zero132:
  %t6002 = icmp eq i32 %t6000, 0
  br i1 %t6002, label %L291, label %L20280
L10280:
  %t6003 = load i32, ptr %t53
  %t6004 = add i32 %t6003, 1
  store i32 %t6004, ptr %t53
  br label %bb585
bb585:
  %t6005 = load i32, ptr %t52
  %t6006 = load i32, ptr %t64
  %t6007 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t6008 = alloca i32, i32 1
  %t6009 = getelementptr i32, ptr %t6008, i32 0
  store i32 %t6006, ptr %t6009
  %t6010 = alloca ptr, i32 1
  %t6011 = getelementptr ptr, ptr %t6010, i32 0
  store ptr %t6009, ptr %t6011
  %t6012 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6005, ptr %t6007, ptr %t6010, ptr %t6012, i32 1, i32 0)
  br label %bb586
bb586:
  br label %L291
L20280:
  %t6013 = load i32, ptr %t54
  %t6014 = add i32 %t6013, 1
  store i32 %t6014, ptr %t54
  br label %bb588
bb588:
  %t6015 = load i32, ptr %t52
  %t6016 = load i32, ptr %t64
  %t6017 = load i32, ptr %t66
  %t6018 = load i32, ptr %t65
  %t6019 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t6020 = alloca i32, i32 3
  %t6021 = getelementptr i32, ptr %t6020, i32 0
  store i32 %t6016, ptr %t6021
  %t6022 = getelementptr i32, ptr %t6020, i32 1
  store i32 %t6017, ptr %t6022
  %t6023 = getelementptr i32, ptr %t6020, i32 2
  store i32 %t6018, ptr %t6023
  %t6024 = alloca ptr, i32 3
  %t6025 = getelementptr ptr, ptr %t6024, i32 0
  store ptr %t6021, ptr %t6025
  %t6026 = getelementptr ptr, ptr %t6024, i32 1
  store ptr %t6022, ptr %t6026
  %t6027 = getelementptr ptr, ptr %t6024, i32 2
  store ptr %t6023, ptr %t6027
  %t6028 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6015, ptr %t6019, ptr %t6024, ptr %t6028, i32 3, i32 0)
  br label %L291
L291:
  br label %bb590
bb590:
  store i32 29, ptr %t64
  %t6029 = load i32, ptr %t56
  %t6030 = icmp slt i32 %t6029, 0
  br i1 %t6030, label %L30290, label %arith_if_zero133
arith_if_zero133:
  %t6031 = icmp eq i32 %t6029, 0
  br i1 %t6031, label %L290, label %L30290
L290:
  br label %bb593
bb593:
  %t6032 = sext i32 1 to i64
  %t6033 = sub i64 %t6032, 1
  %t6034 = mul i64 %t6033, 1
  %t6035 = add i64 0, %t6034
  %t6036 = sext i32 2 to i64
  %t6037 = sub i64 %t6036, 1
  %t6038 = sext i32 2 to i64
  %t6039 = mul i64 1, %t6038
  %t6040 = mul i64 %t6037, %t6039
  %t6041 = add i64 %t6035, %t6040
  %t6042 = sext i32 1 to i64
  %t6043 = sub i64 %t6042, 1
  %t6044 = sext i32 2 to i64
  %t6045 = mul i64 1, %t6044
  %t6046 = sext i32 2 to i64
  %t6047 = mul i64 %t6045, %t6046
  %t6048 = mul i64 %t6043, %t6047
  %t6049 = add i64 %t6041, %t6048
  %t6050 = getelementptr i32, ptr %t9, i64 %t6049
  %t6051 = zext i1 1 to i32
  store i32 %t6051, ptr %t6050
  %t6052 = sext i32 2 to i64
  %t6053 = sub i64 %t6052, 1
  %t6054 = mul i64 %t6053, 1
  %t6055 = add i64 0, %t6054
  %t6056 = sext i32 1 to i64
  %t6057 = sub i64 %t6056, 1
  %t6058 = sext i32 2 to i64
  %t6059 = mul i64 1, %t6058
  %t6060 = mul i64 %t6057, %t6059
  %t6061 = add i64 %t6055, %t6060
  %t6062 = sext i32 1 to i64
  %t6063 = sub i64 %t6062, 1
  %t6064 = sext i32 2 to i64
  %t6065 = mul i64 1, %t6064
  %t6066 = sext i32 2 to i64
  %t6067 = mul i64 %t6065, %t6066
  %t6068 = mul i64 %t6063, %t6067
  %t6069 = add i64 %t6061, %t6068
  %t6070 = getelementptr i32, ptr %t9, i64 %t6069
  %t6071 = zext i1 0 to i32
  store i32 %t6071, ptr %t6070
  store i32 30, ptr %t65
  store i32 1, ptr %t66
  %t6072 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6072, i32 1154, i32 7)
  %t6073 = load i32, ptr %t57
  %t6074 = add i32 4, 4
  %t6075 = add i32 %t6074, 4
  %t6076 = add i32 %t6075, 4
  %t6077 = add i32 %t6076, 4
  %t6078 = add i32 %t6077, 4
  %t6079 = add i32 4, 4
  %t6080 = add i32 %t6079, 4
  %t6081 = add i32 %t6080, 4
  %t6082 = add i32 %t6081, 4
  %t6083 = add i32 %t6082, 4
  %t6084 = add i32 %t6083, 4
  %t6085 = add i32 %t6084, 4
  %t6086 = add i32 %t6078, %t6085
  %t6087 = call ptr @col6forge_direct_read_stream_begin(i32 %t6073, i32 12, i32 %t6086)
  %t6088 = sext i32 1 to i64
  %t6089 = sub i64 %t6088, 1
  %t6090 = mul i64 %t6089, 1
  %t6091 = add i64 0, %t6090
  %t6092 = sext i32 1 to i64
  %t6093 = sub i64 %t6092, 1
  %t6094 = sext i32 2 to i64
  %t6095 = mul i64 1, %t6094
  %t6096 = mul i64 %t6093, %t6095
  %t6097 = add i64 %t6091, %t6096
  %t6098 = sext i32 1 to i64
  %t6099 = sub i64 %t6098, 1
  %t6100 = sext i32 2 to i64
  %t6101 = mul i64 1, %t6100
  %t6102 = sext i32 2 to i64
  %t6103 = mul i64 %t6101, %t6102
  %t6104 = mul i64 %t6099, %t6103
  %t6105 = add i64 %t6097, %t6104
  %t6106 = getelementptr i32, ptr %t9, i64 %t6105
  %t6107 = sext i32 1 to i64
  %t6108 = sub i64 %t6107, 1
  %t6109 = mul i64 %t6108, 1
  %t6110 = add i64 0, %t6109
  %t6111 = sext i32 1 to i64
  %t6112 = sub i64 %t6111, 1
  %t6113 = sext i32 2 to i64
  %t6114 = mul i64 1, %t6113
  %t6115 = mul i64 %t6112, %t6114
  %t6116 = add i64 %t6110, %t6115
  %t6117 = sext i32 2 to i64
  %t6118 = sub i64 %t6117, 1
  %t6119 = sext i32 2 to i64
  %t6120 = mul i64 1, %t6119
  %t6121 = sext i32 2 to i64
  %t6122 = mul i64 %t6120, %t6121
  %t6123 = mul i64 %t6118, %t6122
  %t6124 = add i64 %t6116, %t6123
  %t6125 = getelementptr i32, ptr %t9, i64 %t6124
  %t6126 = sext i32 1 to i64
  %t6127 = sub i64 %t6126, 1
  %t6128 = mul i64 %t6127, 1
  %t6129 = add i64 0, %t6128
  %t6130 = sext i32 2 to i64
  %t6131 = sub i64 %t6130, 1
  %t6132 = sext i32 2 to i64
  %t6133 = mul i64 1, %t6132
  %t6134 = mul i64 %t6131, %t6133
  %t6135 = add i64 %t6129, %t6134
  %t6136 = sext i32 1 to i64
  %t6137 = sub i64 %t6136, 1
  %t6138 = sext i32 2 to i64
  %t6139 = mul i64 1, %t6138
  %t6140 = sext i32 2 to i64
  %t6141 = mul i64 %t6139, %t6140
  %t6142 = mul i64 %t6137, %t6141
  %t6143 = add i64 %t6135, %t6142
  %t6144 = getelementptr i32, ptr %t9, i64 %t6143
  %t6145 = sext i32 1 to i64
  %t6146 = sub i64 %t6145, 1
  %t6147 = mul i64 %t6146, 1
  %t6148 = add i64 0, %t6147
  %t6149 = sext i32 2 to i64
  %t6150 = sub i64 %t6149, 1
  %t6151 = sext i32 2 to i64
  %t6152 = mul i64 1, %t6151
  %t6153 = mul i64 %t6150, %t6152
  %t6154 = add i64 %t6148, %t6153
  %t6155 = sext i32 2 to i64
  %t6156 = sub i64 %t6155, 1
  %t6157 = sext i32 2 to i64
  %t6158 = mul i64 1, %t6157
  %t6159 = sext i32 2 to i64
  %t6160 = mul i64 %t6158, %t6159
  %t6161 = mul i64 %t6156, %t6160
  %t6162 = add i64 %t6154, %t6161
  %t6163 = getelementptr i32, ptr %t9, i64 %t6162
  %t6164 = sext i32 2 to i64
  %t6165 = sub i64 %t6164, 1
  %t6166 = mul i64 %t6165, 1
  %t6167 = add i64 0, %t6166
  %t6168 = sext i32 1 to i64
  %t6169 = sub i64 %t6168, 1
  %t6170 = sext i32 2 to i64
  %t6171 = mul i64 1, %t6170
  %t6172 = mul i64 %t6169, %t6171
  %t6173 = add i64 %t6167, %t6172
  %t6174 = sext i32 1 to i64
  %t6175 = sub i64 %t6174, 1
  %t6176 = sext i32 2 to i64
  %t6177 = mul i64 1, %t6176
  %t6178 = sext i32 2 to i64
  %t6179 = mul i64 %t6177, %t6178
  %t6180 = mul i64 %t6175, %t6179
  %t6181 = add i64 %t6173, %t6180
  %t6182 = getelementptr i32, ptr %t9, i64 %t6181
  %t6183 = sext i32 2 to i64
  %t6184 = sub i64 %t6183, 1
  %t6185 = mul i64 %t6184, 1
  %t6186 = add i64 0, %t6185
  %t6187 = sext i32 1 to i64
  %t6188 = sub i64 %t6187, 1
  %t6189 = sext i32 2 to i64
  %t6190 = mul i64 1, %t6189
  %t6191 = mul i64 %t6188, %t6190
  %t6192 = add i64 %t6186, %t6191
  %t6193 = sext i32 2 to i64
  %t6194 = sub i64 %t6193, 1
  %t6195 = sext i32 2 to i64
  %t6196 = mul i64 1, %t6195
  %t6197 = sext i32 2 to i64
  %t6198 = mul i64 %t6196, %t6197
  %t6199 = mul i64 %t6194, %t6198
  %t6200 = add i64 %t6192, %t6199
  %t6201 = getelementptr i32, ptr %t9, i64 %t6200
  %t6202 = sext i32 2 to i64
  %t6203 = sub i64 %t6202, 1
  %t6204 = mul i64 %t6203, 1
  %t6205 = add i64 0, %t6204
  %t6206 = sext i32 2 to i64
  %t6207 = sub i64 %t6206, 1
  %t6208 = sext i32 2 to i64
  %t6209 = mul i64 1, %t6208
  %t6210 = mul i64 %t6207, %t6209
  %t6211 = add i64 %t6205, %t6210
  %t6212 = sext i32 1 to i64
  %t6213 = sub i64 %t6212, 1
  %t6214 = sext i32 2 to i64
  %t6215 = mul i64 1, %t6214
  %t6216 = sext i32 2 to i64
  %t6217 = mul i64 %t6215, %t6216
  %t6218 = mul i64 %t6213, %t6217
  %t6219 = add i64 %t6211, %t6218
  %t6220 = getelementptr i32, ptr %t9, i64 %t6219
  %t6221 = sext i32 2 to i64
  %t6222 = sub i64 %t6221, 1
  %t6223 = mul i64 %t6222, 1
  %t6224 = add i64 0, %t6223
  %t6225 = sext i32 2 to i64
  %t6226 = sub i64 %t6225, 1
  %t6227 = sext i32 2 to i64
  %t6228 = mul i64 1, %t6227
  %t6229 = mul i64 %t6226, %t6228
  %t6230 = add i64 %t6224, %t6229
  %t6231 = sext i32 2 to i64
  %t6232 = sub i64 %t6231, 1
  %t6233 = sext i32 2 to i64
  %t6234 = mul i64 1, %t6233
  %t6235 = sext i32 2 to i64
  %t6236 = mul i64 %t6234, %t6235
  %t6237 = mul i64 %t6232, %t6236
  %t6238 = add i64 %t6230, %t6237
  %t6239 = getelementptr i32, ptr %t9, i64 %t6238
  %t6240 = alloca ptr, i32 14
  %t6241 = getelementptr ptr, ptr %t6240, i32 0
  store ptr %t58, ptr %t6241
  %t6242 = getelementptr ptr, ptr %t6240, i32 1
  store ptr %t59, ptr %t6242
  %t6243 = getelementptr ptr, ptr %t6240, i32 2
  store ptr %t60, ptr %t6243
  %t6244 = getelementptr ptr, ptr %t6240, i32 3
  store ptr %t61, ptr %t6244
  %t6245 = getelementptr ptr, ptr %t6240, i32 4
  store ptr %t62, ptr %t6245
  %t6246 = getelementptr ptr, ptr %t6240, i32 5
  store ptr %t63, ptr %t6246
  %t6247 = getelementptr ptr, ptr %t6240, i32 6
  store ptr %t6106, ptr %t6247
  %t6248 = getelementptr ptr, ptr %t6240, i32 7
  store ptr %t6125, ptr %t6248
  %t6249 = getelementptr ptr, ptr %t6240, i32 8
  store ptr %t6144, ptr %t6249
  %t6250 = getelementptr ptr, ptr %t6240, i32 9
  store ptr %t6163, ptr %t6250
  %t6251 = getelementptr ptr, ptr %t6240, i32 10
  store ptr %t6182, ptr %t6251
  %t6252 = getelementptr ptr, ptr %t6240, i32 11
  store ptr %t6201, ptr %t6252
  %t6253 = getelementptr ptr, ptr %t6240, i32 12
  store ptr %t6220, ptr %t6253
  %t6254 = getelementptr ptr, ptr %t6240, i32 13
  store ptr %t6239, ptr %t6254
  %t6255 = getelementptr [15 x i8], ptr @str17, i32 0, i32 0
  %t6256 = alloca i32, i32 14
  %t6257 = getelementptr i32, ptr %t6256, i32 0
  store i32 0, ptr %t6257
  %t6258 = getelementptr i32, ptr %t6256, i32 1
  store i32 0, ptr %t6258
  %t6259 = getelementptr i32, ptr %t6256, i32 2
  store i32 0, ptr %t6259
  %t6260 = getelementptr i32, ptr %t6256, i32 3
  store i32 0, ptr %t6260
  %t6261 = getelementptr i32, ptr %t6256, i32 4
  store i32 0, ptr %t6261
  %t6262 = getelementptr i32, ptr %t6256, i32 5
  store i32 0, ptr %t6262
  %t6263 = getelementptr i32, ptr %t6256, i32 6
  store i32 0, ptr %t6263
  %t6264 = getelementptr i32, ptr %t6256, i32 7
  store i32 0, ptr %t6264
  %t6265 = getelementptr i32, ptr %t6256, i32 8
  store i32 0, ptr %t6265
  %t6266 = getelementptr i32, ptr %t6256, i32 9
  store i32 0, ptr %t6266
  %t6267 = getelementptr i32, ptr %t6256, i32 10
  store i32 0, ptr %t6267
  %t6268 = getelementptr i32, ptr %t6256, i32 11
  store i32 0, ptr %t6268
  %t6269 = getelementptr i32, ptr %t6256, i32 12
  store i32 0, ptr %t6269
  %t6270 = getelementptr i32, ptr %t6256, i32 13
  store i32 0, ptr %t6270
  call i32 @col6forge_read_direct_stream_typed(ptr %t6087, ptr %t6240, ptr %t6255, ptr %t6256, i32 14)
  call i32 @col6forge_direct_read_stream_finish(ptr %t6087)
  call void @col6forge_clear_runtime_source_context()
  br label %bb598
bb598:
  %t6271 = load i32, ptr %t62
  %t6272 = icmp eq i32 %t6271, 12
  br i1 %t6272, label %if_then134, label %bb599
if_then134:
  %t6273 = load i32, ptr %t66
  %t6274 = mul i32 %t6273, 2
  store i32 %t6274, ptr %t66
  br label %bb599
bb599:
  %t6275 = sext i32 1 to i64
  %t6276 = sub i64 %t6275, 1
  %t6277 = mul i64 %t6276, 1
  %t6278 = add i64 0, %t6277
  %t6279 = sext i32 2 to i64
  %t6280 = sub i64 %t6279, 1
  %t6281 = sext i32 2 to i64
  %t6282 = mul i64 1, %t6281
  %t6283 = mul i64 %t6280, %t6282
  %t6284 = add i64 %t6278, %t6283
  %t6285 = sext i32 1 to i64
  %t6286 = sub i64 %t6285, 1
  %t6287 = sext i32 2 to i64
  %t6288 = mul i64 1, %t6287
  %t6289 = sext i32 2 to i64
  %t6290 = mul i64 %t6288, %t6289
  %t6291 = mul i64 %t6286, %t6290
  %t6292 = add i64 %t6284, %t6291
  %t6293 = getelementptr i32, ptr %t9, i64 %t6292
  %t6294 = load i32, ptr %t6293
  %t6295 = trunc i32 %t6294 to i1
  %t6296 = xor i1 %t6295, true
  br i1 %t6296, label %if_then135, label %bb600
if_then135:
  %t6297 = load i32, ptr %t66
  %t6298 = mul i32 %t6297, 3
  store i32 %t6298, ptr %t66
  br label %bb600
bb600:
  %t6299 = sext i32 2 to i64
  %t6300 = sub i64 %t6299, 1
  %t6301 = mul i64 %t6300, 1
  %t6302 = add i64 0, %t6301
  %t6303 = sext i32 1 to i64
  %t6304 = sub i64 %t6303, 1
  %t6305 = sext i32 2 to i64
  %t6306 = mul i64 1, %t6305
  %t6307 = mul i64 %t6304, %t6306
  %t6308 = add i64 %t6302, %t6307
  %t6309 = sext i32 1 to i64
  %t6310 = sub i64 %t6309, 1
  %t6311 = sext i32 2 to i64
  %t6312 = mul i64 1, %t6311
  %t6313 = sext i32 2 to i64
  %t6314 = mul i64 %t6312, %t6313
  %t6315 = mul i64 %t6310, %t6314
  %t6316 = add i64 %t6308, %t6315
  %t6317 = getelementptr i32, ptr %t9, i64 %t6316
  %t6318 = load i32, ptr %t6317
  %t6319 = trunc i32 %t6318 to i1
  br i1 %t6319, label %if_then136, label %L40290
if_then136:
  %t6320 = load i32, ptr %t66
  %t6321 = mul i32 %t6320, 5
  store i32 %t6321, ptr %t66
  br label %L40290
L40290:
  %t6322 = load i32, ptr %t66
  %t6323 = sub i32 %t6322, 30
  %t6324 = icmp slt i32 %t6323, 0
  br i1 %t6324, label %L20290, label %arith_if_zero137
arith_if_zero137:
  %t6325 = icmp eq i32 %t6323, 0
  br i1 %t6325, label %L10290, label %L20290
L30290:
  %t6326 = load i32, ptr %t55
  %t6327 = add i32 %t6326, 1
  store i32 %t6327, ptr %t55
  br label %bb603
bb603:
  %t6328 = load i32, ptr %t52
  %t6329 = load i32, ptr %t64
  %t6330 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t6331 = alloca i32, i32 1
  %t6332 = getelementptr i32, ptr %t6331, i32 0
  store i32 %t6329, ptr %t6332
  %t6333 = alloca ptr, i32 1
  %t6334 = getelementptr ptr, ptr %t6333, i32 0
  store ptr %t6332, ptr %t6334
  %t6335 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6328, ptr %t6330, ptr %t6333, ptr %t6335, i32 1, i32 0)
  br label %bb604
bb604:
  %t6336 = load i32, ptr %t56
  %t6337 = icmp slt i32 %t6336, 0
  br i1 %t6337, label %L10290, label %arith_if_zero138
arith_if_zero138:
  %t6338 = icmp eq i32 %t6336, 0
  br i1 %t6338, label %L301, label %L20290
L10290:
  %t6339 = load i32, ptr %t53
  %t6340 = add i32 %t6339, 1
  store i32 %t6340, ptr %t53
  br label %bb606
bb606:
  %t6341 = load i32, ptr %t52
  %t6342 = load i32, ptr %t64
  %t6343 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t6344 = alloca i32, i32 1
  %t6345 = getelementptr i32, ptr %t6344, i32 0
  store i32 %t6342, ptr %t6345
  %t6346 = alloca ptr, i32 1
  %t6347 = getelementptr ptr, ptr %t6346, i32 0
  store ptr %t6345, ptr %t6347
  %t6348 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6341, ptr %t6343, ptr %t6346, ptr %t6348, i32 1, i32 0)
  br label %bb607
bb607:
  br label %L301
L20290:
  %t6349 = load i32, ptr %t54
  %t6350 = add i32 %t6349, 1
  store i32 %t6350, ptr %t54
  br label %bb609
bb609:
  %t6351 = load i32, ptr %t52
  %t6352 = load i32, ptr %t64
  %t6353 = load i32, ptr %t66
  %t6354 = load i32, ptr %t65
  %t6355 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t6356 = alloca i32, i32 3
  %t6357 = getelementptr i32, ptr %t6356, i32 0
  store i32 %t6352, ptr %t6357
  %t6358 = getelementptr i32, ptr %t6356, i32 1
  store i32 %t6353, ptr %t6358
  %t6359 = getelementptr i32, ptr %t6356, i32 2
  store i32 %t6354, ptr %t6359
  %t6360 = alloca ptr, i32 3
  %t6361 = getelementptr ptr, ptr %t6360, i32 0
  store ptr %t6357, ptr %t6361
  %t6362 = getelementptr ptr, ptr %t6360, i32 1
  store ptr %t6358, ptr %t6362
  %t6363 = getelementptr ptr, ptr %t6360, i32 2
  store ptr %t6359, ptr %t6363
  %t6364 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6351, ptr %t6355, ptr %t6360, ptr %t6364, i32 3, i32 0)
  br label %L301
L301:
  br label %bb611
bb611:
  store i32 30, ptr %t64
  %t6365 = load i32, ptr %t56
  %t6366 = icmp slt i32 %t6365, 0
  br i1 %t6366, label %L30300, label %arith_if_zero139
arith_if_zero139:
  %t6367 = icmp eq i32 %t6365, 0
  br i1 %t6367, label %L300, label %L30300
L300:
  br label %bb614
bb614:
  store i32 13, ptr %t62
  store i32 13, ptr %t65
  %t6368 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6368, i32 1189, i32 7)
  %t6369 = load i32, ptr %t57
  call i32 @col6forge_read_direct_typed(i32 %t6369, i32 13, ptr null, ptr null, ptr null, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb617
bb617:
  %t6370 = load i32, ptr %t62
  store i32 %t6370, ptr %t66
  br label %L40300
L40300:
  %t6371 = load i32, ptr %t66
  %t6372 = sub i32 %t6371, 13
  %t6373 = icmp slt i32 %t6372, 0
  br i1 %t6373, label %L20300, label %arith_if_zero140
arith_if_zero140:
  %t6374 = icmp eq i32 %t6372, 0
  br i1 %t6374, label %L10300, label %L20300
L30300:
  %t6375 = load i32, ptr %t55
  %t6376 = add i32 %t6375, 1
  store i32 %t6376, ptr %t55
  br label %bb620
bb620:
  %t6377 = load i32, ptr %t52
  %t6378 = load i32, ptr %t64
  %t6379 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t6380 = alloca i32, i32 1
  %t6381 = getelementptr i32, ptr %t6380, i32 0
  store i32 %t6378, ptr %t6381
  %t6382 = alloca ptr, i32 1
  %t6383 = getelementptr ptr, ptr %t6382, i32 0
  store ptr %t6381, ptr %t6383
  %t6384 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6377, ptr %t6379, ptr %t6382, ptr %t6384, i32 1, i32 0)
  br label %bb621
bb621:
  %t6385 = load i32, ptr %t56
  %t6386 = icmp slt i32 %t6385, 0
  br i1 %t6386, label %L10300, label %arith_if_zero141
arith_if_zero141:
  %t6387 = icmp eq i32 %t6385, 0
  br i1 %t6387, label %L311, label %L20300
L10300:
  %t6388 = load i32, ptr %t53
  %t6389 = add i32 %t6388, 1
  store i32 %t6389, ptr %t53
  br label %bb623
bb623:
  %t6390 = load i32, ptr %t52
  %t6391 = load i32, ptr %t64
  %t6392 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t6393 = alloca i32, i32 1
  %t6394 = getelementptr i32, ptr %t6393, i32 0
  store i32 %t6391, ptr %t6394
  %t6395 = alloca ptr, i32 1
  %t6396 = getelementptr ptr, ptr %t6395, i32 0
  store ptr %t6394, ptr %t6396
  %t6397 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6390, ptr %t6392, ptr %t6395, ptr %t6397, i32 1, i32 0)
  br label %bb624
bb624:
  br label %L311
L20300:
  %t6398 = load i32, ptr %t54
  %t6399 = add i32 %t6398, 1
  store i32 %t6399, ptr %t54
  br label %bb626
bb626:
  %t6400 = load i32, ptr %t52
  %t6401 = load i32, ptr %t64
  %t6402 = load i32, ptr %t66
  %t6403 = load i32, ptr %t65
  %t6404 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t6405 = alloca i32, i32 3
  %t6406 = getelementptr i32, ptr %t6405, i32 0
  store i32 %t6401, ptr %t6406
  %t6407 = getelementptr i32, ptr %t6405, i32 1
  store i32 %t6402, ptr %t6407
  %t6408 = getelementptr i32, ptr %t6405, i32 2
  store i32 %t6403, ptr %t6408
  %t6409 = alloca ptr, i32 3
  %t6410 = getelementptr ptr, ptr %t6409, i32 0
  store ptr %t6406, ptr %t6410
  %t6411 = getelementptr ptr, ptr %t6409, i32 1
  store ptr %t6407, ptr %t6411
  %t6412 = getelementptr ptr, ptr %t6409, i32 2
  store ptr %t6408, ptr %t6412
  %t6413 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6400, ptr %t6404, ptr %t6409, ptr %t6413, i32 3, i32 0)
  br label %L311
L311:
  br label %bb628
bb628:
  store i32 31, ptr %t64
  %t6414 = load i32, ptr %t56
  %t6415 = icmp slt i32 %t6414, 0
  br i1 %t6415, label %L30310, label %arith_if_zero142
arith_if_zero142:
  %t6416 = icmp eq i32 %t6414, 0
  br i1 %t6416, label %L310, label %L30310
L310:
  br label %bb631
bb631:
  store i32 0, ptr %t73
  store i32 0, ptr %t71
  store i32 0, ptr %t74
  store i32 0, ptr %t65
  store i32 1, ptr %t66
  %t6417 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6417, i32 1220, i32 7)
  %t6418 = load i32, ptr %t57
  %t6419 = alloca ptr, i32 9
  %t6420 = getelementptr ptr, ptr %t6419, i32 0
  store ptr %t58, ptr %t6420
  %t6421 = getelementptr ptr, ptr %t6419, i32 1
  store ptr %t59, ptr %t6421
  %t6422 = getelementptr ptr, ptr %t6419, i32 2
  store ptr %t60, ptr %t6422
  %t6423 = getelementptr ptr, ptr %t6419, i32 3
  store ptr %t61, ptr %t6423
  %t6424 = getelementptr ptr, ptr %t6419, i32 4
  store ptr %t62, ptr %t6424
  %t6425 = getelementptr ptr, ptr %t6419, i32 5
  store ptr %t63, ptr %t6425
  %t6426 = getelementptr ptr, ptr %t6419, i32 6
  store ptr %t73, ptr %t6426
  %t6427 = getelementptr ptr, ptr %t6419, i32 7
  store ptr %t71, ptr %t6427
  %t6428 = getelementptr ptr, ptr %t6419, i32 8
  store ptr %t74, ptr %t6428
  %t6429 = getelementptr [10 x i8], ptr @str21, i32 0, i32 0
  %t6430 = alloca i32, i32 9
  %t6431 = getelementptr i32, ptr %t6430, i32 0
  store i32 0, ptr %t6431
  %t6432 = getelementptr i32, ptr %t6430, i32 1
  store i32 0, ptr %t6432
  %t6433 = getelementptr i32, ptr %t6430, i32 2
  store i32 0, ptr %t6433
  %t6434 = getelementptr i32, ptr %t6430, i32 3
  store i32 0, ptr %t6434
  %t6435 = getelementptr i32, ptr %t6430, i32 4
  store i32 0, ptr %t6435
  %t6436 = getelementptr i32, ptr %t6430, i32 5
  store i32 0, ptr %t6436
  %t6437 = getelementptr i32, ptr %t6430, i32 6
  store i32 0, ptr %t6437
  %t6438 = getelementptr i32, ptr %t6430, i32 7
  store i32 0, ptr %t6438
  %t6439 = getelementptr i32, ptr %t6430, i32 8
  store i32 0, ptr %t6439
  call i32 @col6forge_read_direct_typed(i32 %t6418, i32 01, ptr %t6419, ptr %t6429, ptr %t6430, i32 9)
  call void @col6forge_clear_runtime_source_context()
  br label %bb637
bb637:
  %t6440 = load i32, ptr %t62
  %t6441 = icmp eq i32 %t6440, 01
  br i1 %t6441, label %if_then143, label %bb638
if_then143:
  %t6442 = load i32, ptr %t66
  %t6443 = mul i32 %t6442, 2
  store i32 %t6443, ptr %t66
  br label %bb638
bb638:
  %t6444 = load i32, ptr %t73
  %t6445 = icmp eq i32 %t6444, 11
  br i1 %t6445, label %if_then144, label %bb639
if_then144:
  %t6446 = load i32, ptr %t66
  %t6447 = mul i32 %t6446, 3
  store i32 %t6447, ptr %t66
  br label %bb639
bb639:
  %t6448 = load i32, ptr %t71
  %t6449 = sub i32 0, 11
  %t6450 = icmp eq i32 %t6448, %t6449
  br i1 %t6450, label %if_then145, label %L40310
if_then145:
  %t6451 = load i32, ptr %t66
  %t6452 = mul i32 %t6451, 5
  store i32 %t6452, ptr %t66
  br label %L40310
L40310:
  %t6453 = load i32, ptr %t66
  %t6454 = sub i32 %t6453, 30
  %t6455 = icmp slt i32 %t6454, 0
  br i1 %t6455, label %L20310, label %arith_if_zero146
arith_if_zero146:
  %t6456 = icmp eq i32 %t6454, 0
  br i1 %t6456, label %L10310, label %L20310
L30310:
  %t6457 = load i32, ptr %t55
  %t6458 = add i32 %t6457, 1
  store i32 %t6458, ptr %t55
  br label %bb642
bb642:
  %t6459 = load i32, ptr %t52
  %t6460 = load i32, ptr %t64
  %t6461 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t6462 = alloca i32, i32 1
  %t6463 = getelementptr i32, ptr %t6462, i32 0
  store i32 %t6460, ptr %t6463
  %t6464 = alloca ptr, i32 1
  %t6465 = getelementptr ptr, ptr %t6464, i32 0
  store ptr %t6463, ptr %t6465
  %t6466 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6459, ptr %t6461, ptr %t6464, ptr %t6466, i32 1, i32 0)
  br label %bb643
bb643:
  %t6467 = load i32, ptr %t56
  %t6468 = icmp slt i32 %t6467, 0
  br i1 %t6468, label %L10310, label %arith_if_zero147
arith_if_zero147:
  %t6469 = icmp eq i32 %t6467, 0
  br i1 %t6469, label %L321, label %L20310
L10310:
  %t6470 = load i32, ptr %t53
  %t6471 = add i32 %t6470, 1
  store i32 %t6471, ptr %t53
  br label %bb645
bb645:
  %t6472 = load i32, ptr %t52
  %t6473 = load i32, ptr %t64
  %t6474 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t6475 = alloca i32, i32 1
  %t6476 = getelementptr i32, ptr %t6475, i32 0
  store i32 %t6473, ptr %t6476
  %t6477 = alloca ptr, i32 1
  %t6478 = getelementptr ptr, ptr %t6477, i32 0
  store ptr %t6476, ptr %t6478
  %t6479 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6472, ptr %t6474, ptr %t6477, ptr %t6479, i32 1, i32 0)
  br label %bb646
bb646:
  br label %L321
L20310:
  %t6480 = load i32, ptr %t54
  %t6481 = add i32 %t6480, 1
  store i32 %t6481, ptr %t54
  br label %bb648
bb648:
  %t6482 = load i32, ptr %t52
  %t6483 = load i32, ptr %t64
  %t6484 = load i32, ptr %t66
  %t6485 = load i32, ptr %t65
  %t6486 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t6487 = alloca i32, i32 3
  %t6488 = getelementptr i32, ptr %t6487, i32 0
  store i32 %t6483, ptr %t6488
  %t6489 = getelementptr i32, ptr %t6487, i32 1
  store i32 %t6484, ptr %t6489
  %t6490 = getelementptr i32, ptr %t6487, i32 2
  store i32 %t6485, ptr %t6490
  %t6491 = alloca ptr, i32 3
  %t6492 = getelementptr ptr, ptr %t6491, i32 0
  store ptr %t6488, ptr %t6492
  %t6493 = getelementptr ptr, ptr %t6491, i32 1
  store ptr %t6489, ptr %t6493
  %t6494 = getelementptr ptr, ptr %t6491, i32 2
  store ptr %t6490, ptr %t6494
  %t6495 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6482, ptr %t6486, ptr %t6491, ptr %t6495, i32 3, i32 0)
  br label %L321
L321:
  br label %bb650
bb650:
  store i32 32, ptr %t64
  %t6496 = load i32, ptr %t56
  %t6497 = icmp slt i32 %t6496, 0
  br i1 %t6497, label %L30320, label %arith_if_zero148
arith_if_zero148:
  %t6498 = icmp eq i32 %t6496, 0
  br i1 %t6498, label %L320, label %L30320
L320:
  br label %bb653
bb653:
  store i32 13, ptr %t87
  store i32 0, ptr %t62
  store i32 13, ptr %t70
  store i32 0, ptr %t66
  br label %do_prelude149
do_prelude149:
  store i32 1, ptr %t69
  %t6499 = icmp sle i32 1, 100
  %t6500 = icmp ne i32 1, 0
  br i1 %t6500, label %do_trip_range152, label %do_trip_zero_step153
do_trip_zero_step153:
  %t6501 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6501, i32 1260, i32 7)
  %t6502 = getelementptr [6 x i8], ptr @str20, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t6502)
  call void @llvm.trap()
  unreachable
do_trip_range152:
  br i1 %t6499, label %do_trip_calc150, label %do_trip_empty151
do_trip_calc150:
  %t6503 = sub i32 100, 1
  %t6504 = add i32 %t6503, 1
  %t6505 = sdiv i32 %t6504, 1
  %t6506 = sext i32 %t6505 to i64
  br label %do_trip_done154
do_trip_empty151:
  br label %do_trip_done154
do_trip_done154:
  %t6507 = phi i64 [ %t6506, %do_trip_calc150 ], [ 0, %do_trip_empty151 ]
  br label %do_test155
do_test155:
  %t6508 = phi i64 [ 0, %do_trip_done154 ], [ %t6509, %do_inc156 ]
  %t6510 = icmp slt i64 %t6508, %t6507
  br i1 %t6510, label %bb658, label %bb663
bb658:
  %t6511 = load i32, ptr %t70
  %t6512 = add i32 %t6511, 2
  store i32 %t6512, ptr %t70
  %t6513 = load i32, ptr %t87
  %t6514 = add i32 %t6513, 2
  store i32 %t6514, ptr %t87
  %t6515 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6515, i32 1263, i32 7)
  %t6516 = load i32, ptr %t57
  %t6517 = load i32, ptr %t70
  %t6518 = alloca ptr, i32 14
  %t6519 = getelementptr ptr, ptr %t6518, i32 0
  store ptr %t58, ptr %t6519
  %t6520 = getelementptr ptr, ptr %t6518, i32 1
  store ptr %t59, ptr %t6520
  %t6521 = getelementptr ptr, ptr %t6518, i32 2
  store ptr %t60, ptr %t6521
  %t6522 = getelementptr ptr, ptr %t6518, i32 3
  store ptr %t61, ptr %t6522
  %t6523 = getelementptr ptr, ptr %t6518, i32 4
  store ptr %t62, ptr %t6523
  %t6524 = getelementptr ptr, ptr %t6518, i32 5
  store ptr %t63, ptr %t6524
  %t6525 = getelementptr ptr, ptr %t6518, i32 6
  store ptr %t73, ptr %t6525
  %t6526 = getelementptr ptr, ptr %t6518, i32 7
  store ptr %t71, ptr %t6526
  %t6527 = getelementptr ptr, ptr %t6518, i32 8
  store ptr %t74, ptr %t6527
  %t6528 = getelementptr ptr, ptr %t6518, i32 9
  store ptr %t75, ptr %t6528
  %t6529 = getelementptr ptr, ptr %t6518, i32 10
  store ptr %t76, ptr %t6529
  %t6530 = getelementptr ptr, ptr %t6518, i32 11
  store ptr %t77, ptr %t6530
  %t6531 = getelementptr ptr, ptr %t6518, i32 12
  store ptr %t78, ptr %t6531
  %t6532 = getelementptr ptr, ptr %t6518, i32 13
  store ptr %t72, ptr %t6532
  %t6533 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t6534 = alloca i32, i32 14
  %t6535 = getelementptr i32, ptr %t6534, i32 0
  store i32 0, ptr %t6535
  %t6536 = getelementptr i32, ptr %t6534, i32 1
  store i32 0, ptr %t6536
  %t6537 = getelementptr i32, ptr %t6534, i32 2
  store i32 0, ptr %t6537
  %t6538 = getelementptr i32, ptr %t6534, i32 3
  store i32 0, ptr %t6538
  %t6539 = getelementptr i32, ptr %t6534, i32 4
  store i32 0, ptr %t6539
  %t6540 = getelementptr i32, ptr %t6534, i32 5
  store i32 0, ptr %t6540
  %t6541 = getelementptr i32, ptr %t6534, i32 6
  store i32 0, ptr %t6541
  %t6542 = getelementptr i32, ptr %t6534, i32 7
  store i32 0, ptr %t6542
  %t6543 = getelementptr i32, ptr %t6534, i32 8
  store i32 0, ptr %t6543
  %t6544 = getelementptr i32, ptr %t6534, i32 9
  store i32 0, ptr %t6544
  %t6545 = getelementptr i32, ptr %t6534, i32 10
  store i32 0, ptr %t6545
  %t6546 = getelementptr i32, ptr %t6534, i32 11
  store i32 0, ptr %t6546
  %t6547 = getelementptr i32, ptr %t6534, i32 12
  store i32 0, ptr %t6547
  %t6548 = getelementptr i32, ptr %t6534, i32 13
  store i32 0, ptr %t6548
  call i32 @col6forge_read_direct_typed(i32 %t6516, i32 %t6517, ptr %t6518, ptr %t6533, ptr %t6534, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb661
bb661:
  %t6549 = load i32, ptr %t62
  %t6550 = load i32, ptr %t87
  %t6551 = icmp eq i32 %t6549, %t6550
  br i1 %t6551, label %if_then157, label %L4134
if_then157:
  %t6552 = load i32, ptr %t66
  %t6553 = add i32 %t6552, 1
  store i32 %t6553, ptr %t66
  br label %L4134
L4134:
  br label %do_inc156
do_inc156:
  %t6554 = load i32, ptr %t69
  %t6555 = add i32 %t6554, 1
  store i32 %t6555, ptr %t69
  %t6509 = add i64 %t6508, 1
  br label %do_test155
bb663:
  store i32 100, ptr %t65
  br label %L40320
L40320:
  %t6556 = load i32, ptr %t66
  %t6557 = sub i32 %t6556, 100
  %t6558 = icmp slt i32 %t6557, 0
  br i1 %t6558, label %L20320, label %arith_if_zero158
arith_if_zero158:
  %t6559 = icmp eq i32 %t6557, 0
  br i1 %t6559, label %L10320, label %L20320
L30320:
  %t6560 = load i32, ptr %t55
  %t6561 = add i32 %t6560, 1
  store i32 %t6561, ptr %t55
  br label %bb666
bb666:
  %t6562 = load i32, ptr %t52
  %t6563 = load i32, ptr %t64
  %t6564 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t6565 = alloca i32, i32 1
  %t6566 = getelementptr i32, ptr %t6565, i32 0
  store i32 %t6563, ptr %t6566
  %t6567 = alloca ptr, i32 1
  %t6568 = getelementptr ptr, ptr %t6567, i32 0
  store ptr %t6566, ptr %t6568
  %t6569 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6562, ptr %t6564, ptr %t6567, ptr %t6569, i32 1, i32 0)
  br label %bb667
bb667:
  %t6570 = load i32, ptr %t56
  %t6571 = icmp slt i32 %t6570, 0
  br i1 %t6571, label %L10320, label %arith_if_zero159
arith_if_zero159:
  %t6572 = icmp eq i32 %t6570, 0
  br i1 %t6572, label %L331, label %L20320
L10320:
  %t6573 = load i32, ptr %t53
  %t6574 = add i32 %t6573, 1
  store i32 %t6574, ptr %t53
  br label %bb669
bb669:
  %t6575 = load i32, ptr %t52
  %t6576 = load i32, ptr %t64
  %t6577 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t6578 = alloca i32, i32 1
  %t6579 = getelementptr i32, ptr %t6578, i32 0
  store i32 %t6576, ptr %t6579
  %t6580 = alloca ptr, i32 1
  %t6581 = getelementptr ptr, ptr %t6580, i32 0
  store ptr %t6579, ptr %t6581
  %t6582 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6575, ptr %t6577, ptr %t6580, ptr %t6582, i32 1, i32 0)
  br label %bb670
bb670:
  br label %L331
L20320:
  %t6583 = load i32, ptr %t54
  %t6584 = add i32 %t6583, 1
  store i32 %t6584, ptr %t54
  br label %bb672
bb672:
  %t6585 = load i32, ptr %t52
  %t6586 = load i32, ptr %t64
  %t6587 = load i32, ptr %t66
  %t6588 = load i32, ptr %t65
  %t6589 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t6590 = alloca i32, i32 3
  %t6591 = getelementptr i32, ptr %t6590, i32 0
  store i32 %t6586, ptr %t6591
  %t6592 = getelementptr i32, ptr %t6590, i32 1
  store i32 %t6587, ptr %t6592
  %t6593 = getelementptr i32, ptr %t6590, i32 2
  store i32 %t6588, ptr %t6593
  %t6594 = alloca ptr, i32 3
  %t6595 = getelementptr ptr, ptr %t6594, i32 0
  store ptr %t6591, ptr %t6595
  %t6596 = getelementptr ptr, ptr %t6594, i32 1
  store ptr %t6592, ptr %t6596
  %t6597 = getelementptr ptr, ptr %t6594, i32 2
  store ptr %t6593, ptr %t6597
  %t6598 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6585, ptr %t6589, ptr %t6594, ptr %t6598, i32 3, i32 0)
  br label %L331
L331:
  br label %bb674
bb674:
  store i32 33, ptr %t64
  %t6599 = load i32, ptr %t56
  %t6600 = icmp slt i32 %t6599, 0
  br i1 %t6600, label %L30330, label %arith_if_zero160
arith_if_zero160:
  %t6601 = icmp eq i32 %t6599, 0
  br i1 %t6601, label %L330, label %L30330
L330:
  br label %bb677
bb677:
  store i32 216, ptr %t87
  store i32 0, ptr %t62
  store i32 0, ptr %t66
  store i32 216, ptr %t70
  br label %do_prelude161
do_prelude161:
  store i32 1, ptr %t69
  %t6602 = icmp sle i32 1, 100
  %t6603 = icmp ne i32 1, 0
  br i1 %t6603, label %do_trip_range164, label %do_trip_zero_step165
do_trip_zero_step165:
  %t6604 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6604, i32 1294, i32 7)
  %t6605 = getelementptr [6 x i8], ptr @str20, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t6605)
  call void @llvm.trap()
  unreachable
do_trip_range164:
  br i1 %t6602, label %do_trip_calc162, label %do_trip_empty163
do_trip_calc162:
  %t6606 = sub i32 100, 1
  %t6607 = add i32 %t6606, 1
  %t6608 = sdiv i32 %t6607, 1
  %t6609 = sext i32 %t6608 to i64
  br label %do_trip_done166
do_trip_empty163:
  br label %do_trip_done166
do_trip_done166:
  %t6610 = phi i64 [ %t6609, %do_trip_calc162 ], [ 0, %do_trip_empty163 ]
  br label %do_test167
do_test167:
  %t6611 = phi i64 [ 0, %do_trip_done166 ], [ %t6612, %do_inc168 ]
  %t6613 = icmp slt i64 %t6611, %t6610
  br i1 %t6613, label %bb682, label %bb687
bb682:
  %t6614 = load i32, ptr %t70
  %t6615 = sub i32 %t6614, 2
  store i32 %t6615, ptr %t70
  %t6616 = load i32, ptr %t87
  %t6617 = sub i32 %t6616, 2
  store i32 %t6617, ptr %t87
  %t6618 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6618, i32 1297, i32 7)
  %t6619 = load i32, ptr %t57
  %t6620 = load i32, ptr %t70
  %t6621 = alloca ptr, i32 14
  %t6622 = getelementptr ptr, ptr %t6621, i32 0
  store ptr %t58, ptr %t6622
  %t6623 = getelementptr ptr, ptr %t6621, i32 1
  store ptr %t59, ptr %t6623
  %t6624 = getelementptr ptr, ptr %t6621, i32 2
  store ptr %t60, ptr %t6624
  %t6625 = getelementptr ptr, ptr %t6621, i32 3
  store ptr %t61, ptr %t6625
  %t6626 = getelementptr ptr, ptr %t6621, i32 4
  store ptr %t62, ptr %t6626
  %t6627 = getelementptr ptr, ptr %t6621, i32 5
  store ptr %t63, ptr %t6627
  %t6628 = getelementptr ptr, ptr %t6621, i32 6
  store ptr %t73, ptr %t6628
  %t6629 = getelementptr ptr, ptr %t6621, i32 7
  store ptr %t71, ptr %t6629
  %t6630 = getelementptr ptr, ptr %t6621, i32 8
  store ptr %t74, ptr %t6630
  %t6631 = getelementptr ptr, ptr %t6621, i32 9
  store ptr %t75, ptr %t6631
  %t6632 = getelementptr ptr, ptr %t6621, i32 10
  store ptr %t76, ptr %t6632
  %t6633 = getelementptr ptr, ptr %t6621, i32 11
  store ptr %t77, ptr %t6633
  %t6634 = getelementptr ptr, ptr %t6621, i32 12
  store ptr %t78, ptr %t6634
  %t6635 = getelementptr ptr, ptr %t6621, i32 13
  store ptr %t72, ptr %t6635
  %t6636 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t6637 = alloca i32, i32 14
  %t6638 = getelementptr i32, ptr %t6637, i32 0
  store i32 0, ptr %t6638
  %t6639 = getelementptr i32, ptr %t6637, i32 1
  store i32 0, ptr %t6639
  %t6640 = getelementptr i32, ptr %t6637, i32 2
  store i32 0, ptr %t6640
  %t6641 = getelementptr i32, ptr %t6637, i32 3
  store i32 0, ptr %t6641
  %t6642 = getelementptr i32, ptr %t6637, i32 4
  store i32 0, ptr %t6642
  %t6643 = getelementptr i32, ptr %t6637, i32 5
  store i32 0, ptr %t6643
  %t6644 = getelementptr i32, ptr %t6637, i32 6
  store i32 0, ptr %t6644
  %t6645 = getelementptr i32, ptr %t6637, i32 7
  store i32 0, ptr %t6645
  %t6646 = getelementptr i32, ptr %t6637, i32 8
  store i32 0, ptr %t6646
  %t6647 = getelementptr i32, ptr %t6637, i32 9
  store i32 0, ptr %t6647
  %t6648 = getelementptr i32, ptr %t6637, i32 10
  store i32 0, ptr %t6648
  %t6649 = getelementptr i32, ptr %t6637, i32 11
  store i32 0, ptr %t6649
  %t6650 = getelementptr i32, ptr %t6637, i32 12
  store i32 0, ptr %t6650
  %t6651 = getelementptr i32, ptr %t6637, i32 13
  store i32 0, ptr %t6651
  call i32 @col6forge_read_direct_typed(i32 %t6619, i32 %t6620, ptr %t6621, ptr %t6636, ptr %t6637, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb685
bb685:
  %t6652 = load i32, ptr %t62
  %t6653 = load i32, ptr %t87
  %t6654 = icmp eq i32 %t6652, %t6653
  br i1 %t6654, label %if_then169, label %L4135
if_then169:
  %t6655 = load i32, ptr %t66
  %t6656 = add i32 %t6655, 1
  store i32 %t6656, ptr %t66
  br label %L4135
L4135:
  br label %do_inc168
do_inc168:
  %t6657 = load i32, ptr %t69
  %t6658 = add i32 %t6657, 1
  store i32 %t6658, ptr %t69
  %t6612 = add i64 %t6611, 1
  br label %do_test167
bb687:
  store i32 100, ptr %t65
  br label %L40330
L40330:
  %t6659 = load i32, ptr %t66
  %t6660 = sub i32 %t6659, 100
  %t6661 = icmp slt i32 %t6660, 0
  br i1 %t6661, label %L20330, label %arith_if_zero170
arith_if_zero170:
  %t6662 = icmp eq i32 %t6660, 0
  br i1 %t6662, label %L10330, label %L20330
L30330:
  %t6663 = load i32, ptr %t55
  %t6664 = add i32 %t6663, 1
  store i32 %t6664, ptr %t55
  br label %bb690
bb690:
  %t6665 = load i32, ptr %t52
  %t6666 = load i32, ptr %t64
  %t6667 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t6668 = alloca i32, i32 1
  %t6669 = getelementptr i32, ptr %t6668, i32 0
  store i32 %t6666, ptr %t6669
  %t6670 = alloca ptr, i32 1
  %t6671 = getelementptr ptr, ptr %t6670, i32 0
  store ptr %t6669, ptr %t6671
  %t6672 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6665, ptr %t6667, ptr %t6670, ptr %t6672, i32 1, i32 0)
  br label %bb691
bb691:
  %t6673 = load i32, ptr %t56
  %t6674 = icmp slt i32 %t6673, 0
  br i1 %t6674, label %L10330, label %arith_if_zero171
arith_if_zero171:
  %t6675 = icmp eq i32 %t6673, 0
  br i1 %t6675, label %L341, label %L20330
L10330:
  %t6676 = load i32, ptr %t53
  %t6677 = add i32 %t6676, 1
  store i32 %t6677, ptr %t53
  br label %bb693
bb693:
  %t6678 = load i32, ptr %t52
  %t6679 = load i32, ptr %t64
  %t6680 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t6681 = alloca i32, i32 1
  %t6682 = getelementptr i32, ptr %t6681, i32 0
  store i32 %t6679, ptr %t6682
  %t6683 = alloca ptr, i32 1
  %t6684 = getelementptr ptr, ptr %t6683, i32 0
  store ptr %t6682, ptr %t6684
  %t6685 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6678, ptr %t6680, ptr %t6683, ptr %t6685, i32 1, i32 0)
  br label %bb694
bb694:
  br label %L341
L20330:
  %t6686 = load i32, ptr %t54
  %t6687 = add i32 %t6686, 1
  store i32 %t6687, ptr %t54
  br label %bb696
bb696:
  %t6688 = load i32, ptr %t52
  %t6689 = load i32, ptr %t64
  %t6690 = load i32, ptr %t66
  %t6691 = load i32, ptr %t65
  %t6692 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t6693 = alloca i32, i32 3
  %t6694 = getelementptr i32, ptr %t6693, i32 0
  store i32 %t6689, ptr %t6694
  %t6695 = getelementptr i32, ptr %t6693, i32 1
  store i32 %t6690, ptr %t6695
  %t6696 = getelementptr i32, ptr %t6693, i32 2
  store i32 %t6691, ptr %t6696
  %t6697 = alloca ptr, i32 3
  %t6698 = getelementptr ptr, ptr %t6697, i32 0
  store ptr %t6694, ptr %t6698
  %t6699 = getelementptr ptr, ptr %t6697, i32 1
  store ptr %t6695, ptr %t6699
  %t6700 = getelementptr ptr, ptr %t6697, i32 2
  store ptr %t6696, ptr %t6700
  %t6701 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6688, ptr %t6692, ptr %t6697, ptr %t6701, i32 3, i32 0)
  br label %L341
L341:
  br label %bb698
bb698:
  store i32 34, ptr %t64
  %t6702 = load i32, ptr %t56
  %t6703 = icmp slt i32 %t6702, 0
  br i1 %t6703, label %L30340, label %arith_if_zero172
arith_if_zero172:
  %t6704 = icmp eq i32 %t6702, 0
  br i1 %t6704, label %L340, label %L30340
L340:
  br label %bb701
bb701:
  store i32 01, ptr %t62
  %t6705 = load i32, ptr %t57
  %t6706 = call i32 @col6forge_stream_rec_guard(i32 %t6705)
  %t6707 = load i32, ptr %t57
  %t6708 = load i32, ptr %t58
  %t6709 = load i32, ptr %t59
  %t6710 = load i32, ptr %t60
  %t6711 = load i32, ptr %t61
  %t6712 = load i32, ptr %t62
  %t6713 = load i32, ptr %t63
  %t6714 = load i32, ptr %t37
  %t6715 = load i32, ptr %t38
  %t6716 = load i32, ptr %t35
  %t6717 = load i32, ptr %t36
  %t6718 = load i32, ptr %t41
  %t6719 = load i32, ptr %t42
  %t6720 = load i32, ptr %t39
  %t6721 = load i32, ptr %t40
  %t6722 = alloca ptr, i32 14
  %t6723 = getelementptr ptr, ptr %t6722, i32 0
  store ptr %t58, ptr %t6723
  %t6724 = getelementptr ptr, ptr %t6722, i32 1
  store ptr %t59, ptr %t6724
  %t6725 = getelementptr ptr, ptr %t6722, i32 2
  store ptr %t60, ptr %t6725
  %t6726 = getelementptr ptr, ptr %t6722, i32 3
  store ptr %t61, ptr %t6726
  %t6727 = getelementptr ptr, ptr %t6722, i32 4
  store ptr %t62, ptr %t6727
  %t6728 = getelementptr ptr, ptr %t6722, i32 5
  store ptr %t63, ptr %t6728
  %t6729 = getelementptr ptr, ptr %t6722, i32 6
  store ptr %t37, ptr %t6729
  %t6730 = getelementptr ptr, ptr %t6722, i32 7
  store ptr %t38, ptr %t6730
  %t6731 = getelementptr ptr, ptr %t6722, i32 8
  store ptr %t35, ptr %t6731
  %t6732 = getelementptr ptr, ptr %t6722, i32 9
  store ptr %t36, ptr %t6732
  %t6733 = getelementptr ptr, ptr %t6722, i32 10
  store ptr %t41, ptr %t6733
  %t6734 = getelementptr ptr, ptr %t6722, i32 11
  store ptr %t42, ptr %t6734
  %t6735 = getelementptr ptr, ptr %t6722, i32 12
  store ptr %t39, ptr %t6735
  %t6736 = getelementptr ptr, ptr %t6722, i32 13
  store ptr %t40, ptr %t6736
  %t6737 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t6738 = alloca i32, i32 14
  %t6739 = getelementptr i32, ptr %t6738, i32 0
  store i32 0, ptr %t6739
  %t6740 = getelementptr i32, ptr %t6738, i32 1
  store i32 0, ptr %t6740
  %t6741 = getelementptr i32, ptr %t6738, i32 2
  store i32 0, ptr %t6741
  %t6742 = getelementptr i32, ptr %t6738, i32 3
  store i32 0, ptr %t6742
  %t6743 = getelementptr i32, ptr %t6738, i32 4
  store i32 0, ptr %t6743
  %t6744 = getelementptr i32, ptr %t6738, i32 5
  store i32 0, ptr %t6744
  %t6745 = getelementptr i32, ptr %t6738, i32 6
  store i32 0, ptr %t6745
  %t6746 = getelementptr i32, ptr %t6738, i32 7
  store i32 0, ptr %t6746
  %t6747 = getelementptr i32, ptr %t6738, i32 8
  store i32 0, ptr %t6747
  %t6748 = getelementptr i32, ptr %t6738, i32 9
  store i32 0, ptr %t6748
  %t6749 = getelementptr i32, ptr %t6738, i32 10
  store i32 0, ptr %t6749
  %t6750 = getelementptr i32, ptr %t6738, i32 11
  store i32 0, ptr %t6750
  %t6751 = getelementptr i32, ptr %t6738, i32 12
  store i32 0, ptr %t6751
  %t6752 = getelementptr i32, ptr %t6738, i32 13
  store i32 0, ptr %t6752
  call void @col6forge_write_direct_typed(i32 %t6707, i32 01, ptr %t6722, ptr %t6737, ptr %t6738, i32 14)
  br label %bb703
bb703:
  %t6753 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t6753, i32 1330, i32 7)
  %t6754 = load i32, ptr %t57
  %t6755 = alloca ptr, i32 14
  %t6756 = getelementptr ptr, ptr %t6755, i32 0
  store ptr %t58, ptr %t6756
  %t6757 = getelementptr ptr, ptr %t6755, i32 1
  store ptr %t59, ptr %t6757
  %t6758 = getelementptr ptr, ptr %t6755, i32 2
  store ptr %t60, ptr %t6758
  %t6759 = getelementptr ptr, ptr %t6755, i32 3
  store ptr %t61, ptr %t6759
  %t6760 = getelementptr ptr, ptr %t6755, i32 4
  store ptr %t62, ptr %t6760
  %t6761 = getelementptr ptr, ptr %t6755, i32 5
  store ptr %t63, ptr %t6761
  %t6762 = getelementptr ptr, ptr %t6755, i32 6
  store ptr %t88, ptr %t6762
  %t6763 = getelementptr ptr, ptr %t6755, i32 7
  store ptr %t89, ptr %t6763
  %t6764 = getelementptr ptr, ptr %t6755, i32 8
  store ptr %t90, ptr %t6764
  %t6765 = getelementptr ptr, ptr %t6755, i32 9
  store ptr %t91, ptr %t6765
  %t6766 = getelementptr ptr, ptr %t6755, i32 10
  store ptr %t92, ptr %t6766
  %t6767 = getelementptr ptr, ptr %t6755, i32 11
  store ptr %t93, ptr %t6767
  %t6768 = getelementptr ptr, ptr %t6755, i32 12
  store ptr %t94, ptr %t6768
  %t6769 = getelementptr ptr, ptr %t6755, i32 13
  store ptr %t95, ptr %t6769
  %t6770 = getelementptr [15 x i8], ptr @str15, i32 0, i32 0
  %t6771 = alloca i32, i32 14
  %t6772 = getelementptr i32, ptr %t6771, i32 0
  store i32 0, ptr %t6772
  %t6773 = getelementptr i32, ptr %t6771, i32 1
  store i32 0, ptr %t6773
  %t6774 = getelementptr i32, ptr %t6771, i32 2
  store i32 0, ptr %t6774
  %t6775 = getelementptr i32, ptr %t6771, i32 3
  store i32 0, ptr %t6775
  %t6776 = getelementptr i32, ptr %t6771, i32 4
  store i32 0, ptr %t6776
  %t6777 = getelementptr i32, ptr %t6771, i32 5
  store i32 0, ptr %t6777
  %t6778 = getelementptr i32, ptr %t6771, i32 6
  store i32 0, ptr %t6778
  %t6779 = getelementptr i32, ptr %t6771, i32 7
  store i32 0, ptr %t6779
  %t6780 = getelementptr i32, ptr %t6771, i32 8
  store i32 0, ptr %t6780
  %t6781 = getelementptr i32, ptr %t6771, i32 9
  store i32 0, ptr %t6781
  %t6782 = getelementptr i32, ptr %t6771, i32 10
  store i32 0, ptr %t6782
  %t6783 = getelementptr i32, ptr %t6771, i32 11
  store i32 0, ptr %t6783
  %t6784 = getelementptr i32, ptr %t6771, i32 12
  store i32 0, ptr %t6784
  %t6785 = getelementptr i32, ptr %t6771, i32 13
  store i32 0, ptr %t6785
  call i32 @col6forge_read_direct_typed(i32 %t6754, i32 01, ptr %t6755, ptr %t6770, ptr %t6771, i32 14)
  call void @col6forge_clear_runtime_source_context()
  br label %bb704
bb704:
  store i32 210, ptr %t65
  store i32 1, ptr %t66
  %t6786 = load i32, ptr %t62
  %t6787 = icmp eq i32 %t6786, 01
  br i1 %t6787, label %if_then173, label %bb707
if_then173:
  %t6788 = load i32, ptr %t66
  %t6789 = mul i32 %t6788, 2
  store i32 %t6789, ptr %t66
  br label %bb707
bb707:
  %t6790 = load i32, ptr %t88
  %t6791 = icmp eq i32 %t6790, 777
  br i1 %t6791, label %if_then174, label %bb708
if_then174:
  %t6792 = load i32, ptr %t66
  %t6793 = mul i32 %t6792, 3
  store i32 %t6793, ptr %t66
  br label %bb708
bb708:
  %t6794 = load i32, ptr %t89
  %t6795 = sub i32 0, 777
  %t6796 = icmp eq i32 %t6794, %t6795
  br i1 %t6796, label %if_then175, label %bb709
if_then175:
  %t6797 = load i32, ptr %t66
  %t6798 = mul i32 %t6797, 5
  store i32 %t6798, ptr %t66
  br label %bb709
bb709:
  %t6799 = load i32, ptr %t93
  %t6800 = icmp eq i32 %t6799, 32767
  br i1 %t6800, label %if_then176, label %L40340
if_then176:
  %t6801 = load i32, ptr %t66
  %t6802 = mul i32 %t6801, 7
  store i32 %t6802, ptr %t66
  br label %L40340
L40340:
  %t6803 = load i32, ptr %t66
  %t6804 = sub i32 %t6803, 210
  %t6805 = icmp slt i32 %t6804, 0
  br i1 %t6805, label %L20340, label %arith_if_zero177
arith_if_zero177:
  %t6806 = icmp eq i32 %t6804, 0
  br i1 %t6806, label %L10340, label %L20340
L30340:
  %t6807 = load i32, ptr %t55
  %t6808 = add i32 %t6807, 1
  store i32 %t6808, ptr %t55
  br label %bb712
bb712:
  %t6809 = load i32, ptr %t52
  %t6810 = load i32, ptr %t64
  %t6811 = getelementptr [23 x i8], ptr @str10, i32 0, i32 0
  %t6812 = alloca i32, i32 1
  %t6813 = getelementptr i32, ptr %t6812, i32 0
  store i32 %t6810, ptr %t6813
  %t6814 = alloca ptr, i32 1
  %t6815 = getelementptr ptr, ptr %t6814, i32 0
  store ptr %t6813, ptr %t6815
  %t6816 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6809, ptr %t6811, ptr %t6814, ptr %t6816, i32 1, i32 0)
  br label %bb713
bb713:
  %t6817 = load i32, ptr %t56
  %t6818 = icmp slt i32 %t6817, 0
  br i1 %t6818, label %L10340, label %arith_if_zero178
arith_if_zero178:
  %t6819 = icmp eq i32 %t6817, 0
  br i1 %t6819, label %L351, label %L20340
L10340:
  %t6820 = load i32, ptr %t53
  %t6821 = add i32 %t6820, 1
  store i32 %t6821, ptr %t53
  br label %bb715
bb715:
  %t6822 = load i32, ptr %t52
  %t6823 = load i32, ptr %t64
  %t6824 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t6825 = alloca i32, i32 1
  %t6826 = getelementptr i32, ptr %t6825, i32 0
  store i32 %t6823, ptr %t6826
  %t6827 = alloca ptr, i32 1
  %t6828 = getelementptr ptr, ptr %t6827, i32 0
  store ptr %t6826, ptr %t6828
  %t6829 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6822, ptr %t6824, ptr %t6827, ptr %t6829, i32 1, i32 0)
  br label %bb716
bb716:
  br label %L351
L20340:
  %t6830 = load i32, ptr %t54
  %t6831 = add i32 %t6830, 1
  store i32 %t6831, ptr %t54
  br label %bb718
bb718:
  %t6832 = load i32, ptr %t52
  %t6833 = load i32, ptr %t64
  %t6834 = load i32, ptr %t66
  %t6835 = load i32, ptr %t65
  %t6836 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t6837 = alloca i32, i32 3
  %t6838 = getelementptr i32, ptr %t6837, i32 0
  store i32 %t6833, ptr %t6838
  %t6839 = getelementptr i32, ptr %t6837, i32 1
  store i32 %t6834, ptr %t6839
  %t6840 = getelementptr i32, ptr %t6837, i32 2
  store i32 %t6835, ptr %t6840
  %t6841 = alloca ptr, i32 3
  %t6842 = getelementptr ptr, ptr %t6841, i32 0
  store ptr %t6838, ptr %t6842
  %t6843 = getelementptr ptr, ptr %t6841, i32 1
  store ptr %t6839, ptr %t6843
  %t6844 = getelementptr ptr, ptr %t6841, i32 2
  store ptr %t6840, ptr %t6844
  %t6845 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6832, ptr %t6836, ptr %t6841, ptr %t6845, i32 3, i32 0)
  br label %L351
L351:
  br label %bb720
bb720:
  %t6846 = load i32, ptr %t52
  %t6847 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6846, ptr %t6847, ptr null, ptr null, i32 0, i32 0)
  br label %bb721
bb721:
  %t6848 = load i32, ptr %t52
  %t6849 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6848, ptr %t6849, ptr null, ptr null, i32 0, i32 0)
  br label %bb722
bb722:
  %t6850 = load i32, ptr %t52
  %t6851 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6850, ptr %t6851, ptr null, ptr null, i32 0, i32 0)
  br label %bb723
bb723:
  %t6852 = load i32, ptr %t52
  %t6853 = getelementptr [43 x i8], ptr @str22, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6852, ptr %t6853, ptr null, ptr null, i32 0, i32 0)
  br label %bb724
bb724:
  %t6854 = load i32, ptr %t52
  %t6855 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6854, ptr %t6855, ptr null, ptr null, i32 0, i32 0)
  br label %bb725
bb725:
  %t6856 = load i32, ptr %t52
  %t6857 = load i32, ptr %t54
  %t6858 = getelementptr [38 x i8], ptr @str23, i32 0, i32 0
  %t6859 = alloca i32, i32 1
  %t6860 = getelementptr i32, ptr %t6859, i32 0
  store i32 %t6857, ptr %t6860
  %t6861 = alloca ptr, i32 1
  %t6862 = getelementptr ptr, ptr %t6861, i32 0
  store ptr %t6860, ptr %t6862
  %t6863 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6856, ptr %t6858, ptr %t6861, ptr %t6863, i32 1, i32 0)
  br label %bb726
bb726:
  %t6864 = load i32, ptr %t52
  %t6865 = load i32, ptr %t53
  %t6866 = getelementptr [38 x i8], ptr @str24, i32 0, i32 0
  %t6867 = alloca i32, i32 1
  %t6868 = getelementptr i32, ptr %t6867, i32 0
  store i32 %t6865, ptr %t6868
  %t6869 = alloca ptr, i32 1
  %t6870 = getelementptr ptr, ptr %t6869, i32 0
  store ptr %t6868, ptr %t6870
  %t6871 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6864, ptr %t6866, ptr %t6869, ptr %t6871, i32 1, i32 0)
  br label %bb727
bb727:
  %t6872 = load i32, ptr %t52
  %t6873 = load i32, ptr %t55
  %t6874 = getelementptr [39 x i8], ptr @str25, i32 0, i32 0
  %t6875 = alloca i32, i32 1
  %t6876 = getelementptr i32, ptr %t6875, i32 0
  store i32 %t6873, ptr %t6876
  %t6877 = alloca ptr, i32 1
  %t6878 = getelementptr ptr, ptr %t6877, i32 0
  store ptr %t6876, ptr %t6878
  %t6879 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t6872, ptr %t6874, ptr %t6877, ptr %t6879, i32 1, i32 0)
  br label %bb728
bb728:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
L90001:
  br label %L90000
L90000:
  br label %L80000
L80000:
  br label %L80002
L80002:
  br label %L80010
L80010:
  br label %L80012
L80012:
  br label %L80018
L80018:
  br label %L90002
L90002:
  br label %L90004
L90004:
  br label %L90006
L90006:
  br label %L90008
L90008:
  br label %L90010
L90010:
  br label %L90012
L90012:
  br label %L90014
L90014:
  br label %L90016
L90016:
  br label %L90020
L90020:
  br label %L90022
L90022:
  br label %L90024
L90024:
  br label %exit
exit:
  ret void
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str2 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@str3 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str4 = private unnamed_addr constant [49 x i8] c"         FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@str5 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@str6 = private unnamed_addr constant [32 x i8] c"                         FM413\0A\00", align 1
@str7 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@str8 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@str9 = private unnamed_addr constant [7 x i8] c"DIRECT\00", align 1
@str10 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@str11 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str12 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str13 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str14 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str15 = private unnamed_addr constant [15 x i8] c"iiiiiiiiiiiiii\00", align 1
@str16 = private unnamed_addr constant [15 x i8] c"iiiiiiffffffff\00", align 1
@str17 = private unnamed_addr constant [15 x i8] c"iiiiiillllllll\00", align 1
@str18 = private unnamed_addr constant [7 x i8] c"iiiiii\00", align 1
@str19 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM413.f\00", align 1
@str20 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str21 = private unnamed_addr constant [10 x i8] c"iiiiiiiii\00", align 1
@str22 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM413\0A\00", align 1
@str23 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@str24 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@str25 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm413_()
  ret i32 0
}
declare i32 @col6forge_direct_read_stream_finish(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare i32 @col6forge_direct_write_stream_finish(ptr)
declare void @llvm.trap()
declare i32 @col6forge_read_direct_typed(i32, i32, ptr, ptr, ptr, i32)
declare ptr @col6forge_direct_read_stream_begin(i32, i32, i32)
declare i32 @col6forge_read_direct_stream_n(ptr, i32, i32, i32, i32, ptr)
declare i32 @col6forge_open_ex(i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, i32, i32)
declare i32 @col6forge_stream_rec_guard(i32)
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare i32 @col6forge_read_direct_stream_typed(ptr, ptr, ptr, ptr, i32)
declare ptr @col6forge_direct_write_stream_begin(i32, i32, i32)
declare void @col6forge_write_direct_typed(i32, i32, ptr, ptr, ptr, i32)
declare void @col6forge_clear_runtime_source_context()
declare void @col6forge_report_runtime_check_failure(ptr)
declare i32 @col6forge_write_direct_stream_n(ptr, i32, i32, i32, i32, ptr)
declare i32 @col6forge_write_direct_stream_typed(ptr, ptr, ptr, ptr, i32)
