; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM509.f"
@__BLNK__ = common global [12 x i8] zeroinitializer, align 4
@fmt_fm509_90001 = private unnamed_addr constant [64 x i8] c"                                                         FM509\0A\00", align 1
@fmt_fm509_90000 = private unnamed_addr constant [73 x i8] c"                                                   END OF PROGRAM FM509\0A\00", align 1
@fmt_fm509_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm509_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm509_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm509_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm509_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm509_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm509_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm509_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm509_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm509_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm509_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm509_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm509_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm509_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm509_80031 = private unnamed_addr constant [89 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %17.10E\0A                 CORRECT=  %17.10E\0A\00", align 1
@fmt_fm509_80033 = private unnamed_addr constant [50 x i8] c"                 COMPUTED= %17.10E          %31s\0A\00", align 1
@fmt_fm509_80035 = private unnamed_addr constant [50 x i8] c"                 CORRECT=  %17.10E          %31s\0A\00", align 1
@fmt_fm509_80037 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm509_80039 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm509_80041 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm509_80043 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm509_80045 = private unnamed_addr constant [107 x i8] c"   %3d     FAIL  \0A                 COMPUTED= (%12.5f, %12.5f)\0A                 CORRECT=  (%12.5f, %12.5f)\0A\00", align 1
@fmt_fm509_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm509_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm509_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm509_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm509_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm509_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm509_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm509_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm509_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm509_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm509_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm509_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm509_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm509_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm509_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm509_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm509_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm509_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm509_() {
entry:
  %t0 = alloca i8, i32 13
  %t1 = alloca i8, i32 17
  %t2 = alloca i8, i32 17
  %t3 = alloca i8, i32 5
  %t4 = alloca i8, i32 20
  %t5 = alloca i8, i32 20
  %t6 = alloca i8, i32 10
  %t7 = alloca i8, i32 13
  %t8 = alloca i8, i32 31
  %t9 = alloca i8, i32 13
  %t10 = alloca i32, i32 4
  %t11 = alloca i8, i32 12
  %t12 = alloca i8, i32 12
  %t13 = alloca i8, i32 30
  %t14 = alloca i8, i32 60
  %t15 = alloca i32
  %t16 = alloca i32
  %t17 = alloca i32
  %t18 = alloca i32
  %t19 = alloca i32
  %t20 = alloca i32
  %t21 = alloca i32
  %t22 = alloca i32
  %t23 = alloca i32
  %t24 = alloca i32
  %t25 = alloca i32
  %t26 = alloca i32
  %t27 = alloca i32
  %t28 = alloca i32
  %t29 = alloca float
  %t30 = alloca float
  %t31 = alloca float
  %t32 = getelementptr i8, ptr @__BLNK__, i32 0
  %t33 = getelementptr i8, ptr @__BLNK__, i32 4
  %t34 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t35 = sext i32 1 to i64
  %t36 = sub i64 %t35, 1
  %t37 = mul i64 %t36, 1
  %t38 = add i64 0, %t37
  %t39 = sext i32 1 to i64
  %t40 = sub i64 %t39, 1
  %t41 = sext i32 2 to i64
  %t42 = mul i64 1, %t41
  %t43 = mul i64 %t40, %t42
  %t44 = add i64 %t38, %t43
  %t45 = getelementptr i32, ptr %t10, i64 %t44
  store i32 1, ptr %t45
  %t46 = sext i32 2 to i64
  %t47 = sub i64 %t46, 1
  %t48 = mul i64 %t47, 1
  %t49 = add i64 0, %t48
  %t50 = sext i32 1 to i64
  %t51 = sub i64 %t50, 1
  %t52 = sext i32 2 to i64
  %t53 = mul i64 1, %t52
  %t54 = mul i64 %t51, %t53
  %t55 = add i64 %t49, %t54
  %t56 = getelementptr i32, ptr %t10, i64 %t55
  store i32 3, ptr %t56
  %t57 = sext i32 1 to i64
  %t58 = sub i64 %t57, 1
  %t59 = mul i64 %t58, 1
  %t60 = add i64 0, %t59
  %t61 = sext i32 2 to i64
  %t62 = sub i64 %t61, 1
  %t63 = sext i32 2 to i64
  %t64 = mul i64 1, %t63
  %t65 = mul i64 %t62, %t64
  %t66 = add i64 %t60, %t65
  %t67 = getelementptr i32, ptr %t10, i64 %t66
  store i32 5, ptr %t67
  %t68 = sext i32 2 to i64
  %t69 = sub i64 %t68, 1
  %t70 = mul i64 %t69, 1
  %t71 = add i64 0, %t70
  %t72 = sext i32 2 to i64
  %t73 = sub i64 %t72, 1
  %t74 = sext i32 2 to i64
  %t75 = mul i64 1, %t74
  %t76 = mul i64 %t73, %t75
  %t77 = add i64 %t71, %t76
  %t78 = getelementptr i32, ptr %t10, i64 %t77
  store i32 7, ptr %t78
  %t79 = alloca i8, i32 30
  %t80 = getelementptr i8, ptr %t79, i32 0
  store i8 82, ptr %t80
  %t81 = getelementptr i8, ptr %t79, i32 1
  store i8 69, ptr %t81
  %t82 = getelementptr i8, ptr %t79, i32 2
  store i8 68, ptr %t82
  %t83 = getelementptr i8, ptr %t79, i32 3
  store i8 79, ptr %t83
  %t84 = getelementptr i8, ptr %t79, i32 4
  store i8 82, ptr %t84
  %t85 = getelementptr i8, ptr %t79, i32 5
  store i8 65, ptr %t85
  %t86 = getelementptr i8, ptr %t79, i32 6
  store i8 78, ptr %t86
  %t87 = getelementptr i8, ptr %t79, i32 7
  store i8 71, ptr %t87
  %t88 = getelementptr i8, ptr %t79, i32 8
  store i8 69, ptr %t88
  %t89 = getelementptr i8, ptr %t79, i32 9
  store i8 89, ptr %t89
  %t90 = getelementptr i8, ptr %t79, i32 10
  store i8 69, ptr %t90
  %t91 = getelementptr i8, ptr %t79, i32 11
  store i8 76, ptr %t91
  %t92 = getelementptr i8, ptr %t79, i32 12
  store i8 76, ptr %t92
  %t93 = getelementptr i8, ptr %t79, i32 13
  store i8 79, ptr %t93
  %t94 = getelementptr i8, ptr %t79, i32 14
  store i8 87, ptr %t94
  %t95 = getelementptr i8, ptr %t79, i32 15
  store i8 71, ptr %t95
  %t96 = getelementptr i8, ptr %t79, i32 16
  store i8 82, ptr %t96
  %t97 = getelementptr i8, ptr %t79, i32 17
  store i8 69, ptr %t97
  %t98 = getelementptr i8, ptr %t79, i32 18
  store i8 69, ptr %t98
  %t99 = getelementptr i8, ptr %t79, i32 19
  store i8 78, ptr %t99
  %t100 = getelementptr i8, ptr %t79, i32 20
  store i8 66, ptr %t100
  %t101 = getelementptr i8, ptr %t79, i32 21
  store i8 76, ptr %t101
  %t102 = getelementptr i8, ptr %t79, i32 22
  store i8 85, ptr %t102
  %t103 = getelementptr i8, ptr %t79, i32 23
  store i8 69, ptr %t103
  %t104 = getelementptr i8, ptr %t79, i32 24
  store i8 86, ptr %t104
  %t105 = getelementptr i8, ptr %t79, i32 25
  store i8 73, ptr %t105
  %t106 = getelementptr i8, ptr %t79, i32 26
  store i8 79, ptr %t106
  %t107 = getelementptr i8, ptr %t79, i32 27
  store i8 76, ptr %t107
  %t108 = getelementptr i8, ptr %t79, i32 28
  store i8 69, ptr %t108
  %t109 = getelementptr i8, ptr %t79, i32 29
  store i8 84, ptr %t109
  %t110 = alloca i32
  store i32 0, ptr %t110
  br label %str_loop_cond0
str_loop_cond0:
  %t111 = load i32, ptr %t110
  %t112 = icmp slt i32 %t111, 30
  br i1 %t112, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t113 = icmp slt i32 %t111, 30
  br i1 %t113, label %str_copy2, label %str_pad3
str_copy2:
  %t114 = getelementptr i8, ptr %t79, i32 %t111
  %t115 = load i8, ptr %t114
  %t116 = getelementptr i8, ptr %t13, i32 %t111
  store i8 %t115, ptr %t116
  br label %str_loop_inc4
str_pad3:
  %t117 = getelementptr i8, ptr %t13, i32 %t111
  store i8 32, ptr %t117
  br label %str_loop_inc4
str_loop_inc4:
  %t118 = add i32 %t111, 1
  store i32 %t118, ptr %t110
  br label %str_loop_cond0
str_loop_end5:
  %t119 = sext i32 1 to i64
  %t120 = sub i64 %t119, 1
  %t121 = mul i64 %t120, 1
  %t122 = add i64 0, %t121
  %t123 = mul i64 %t122, 10
  %t124 = getelementptr i8, ptr %t14, i64 %t123
  %t125 = alloca i8, i32 10
  %t126 = getelementptr i8, ptr %t125, i32 0
  store i8 70, ptr %t126
  %t127 = getelementptr i8, ptr %t125, i32 1
  store i8 73, ptr %t127
  %t128 = getelementptr i8, ptr %t125, i32 2
  store i8 82, ptr %t128
  %t129 = getelementptr i8, ptr %t125, i32 3
  store i8 83, ptr %t129
  %t130 = getelementptr i8, ptr %t125, i32 4
  store i8 84, ptr %t130
  %t131 = getelementptr i8, ptr %t125, i32 5
  store i8 45, ptr %t131
  %t132 = getelementptr i8, ptr %t125, i32 6
  store i8 65, ptr %t132
  %t133 = getelementptr i8, ptr %t125, i32 7
  store i8 73, ptr %t133
  %t134 = getelementptr i8, ptr %t125, i32 8
  store i8 68, ptr %t134
  %t135 = getelementptr i8, ptr %t125, i32 9
  store i8 58, ptr %t135
  %t136 = alloca i32
  store i32 0, ptr %t136
  br label %str_loop_cond6
str_loop_cond6:
  %t137 = load i32, ptr %t136
  %t138 = icmp slt i32 %t137, 10
  br i1 %t138, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t139 = icmp slt i32 %t137, 10
  br i1 %t139, label %str_copy8, label %str_pad9
str_copy8:
  %t140 = getelementptr i8, ptr %t125, i32 %t137
  %t141 = load i8, ptr %t140
  %t142 = getelementptr i8, ptr %t124, i32 %t137
  store i8 %t141, ptr %t142
  br label %str_loop_inc10
str_pad9:
  %t143 = getelementptr i8, ptr %t124, i32 %t137
  store i8 32, ptr %t143
  br label %str_loop_inc10
str_loop_inc10:
  %t144 = add i32 %t137, 1
  store i32 %t144, ptr %t136
  br label %str_loop_cond6
str_loop_end11:
  %t145 = sext i32 2 to i64
  %t146 = sub i64 %t145, 1
  %t147 = mul i64 %t146, 1
  %t148 = add i64 0, %t147
  %t149 = mul i64 %t148, 10
  %t150 = getelementptr i8, ptr %t14, i64 %t149
  %t151 = alloca i8, i32 10
  %t152 = getelementptr i8, ptr %t151, i32 0
  store i8 83, ptr %t152
  %t153 = getelementptr i8, ptr %t151, i32 1
  store i8 69, ptr %t153
  %t154 = getelementptr i8, ptr %t151, i32 2
  store i8 67, ptr %t154
  %t155 = getelementptr i8, ptr %t151, i32 3
  store i8 79, ptr %t155
  %t156 = getelementptr i8, ptr %t151, i32 4
  store i8 78, ptr %t156
  %t157 = getelementptr i8, ptr %t151, i32 5
  store i8 68, ptr %t157
  %t158 = getelementptr i8, ptr %t151, i32 6
  store i8 82, ptr %t158
  %t159 = getelementptr i8, ptr %t151, i32 7
  store i8 65, ptr %t159
  %t160 = getelementptr i8, ptr %t151, i32 8
  store i8 84, ptr %t160
  %t161 = getelementptr i8, ptr %t151, i32 9
  store i8 69, ptr %t161
  %t162 = alloca i32
  store i32 0, ptr %t162
  br label %str_loop_cond12
str_loop_cond12:
  %t163 = load i32, ptr %t162
  %t164 = icmp slt i32 %t163, 10
  br i1 %t164, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t165 = icmp slt i32 %t163, 10
  br i1 %t165, label %str_copy14, label %str_pad15
str_copy14:
  %t166 = getelementptr i8, ptr %t151, i32 %t163
  %t167 = load i8, ptr %t166
  %t168 = getelementptr i8, ptr %t150, i32 %t163
  store i8 %t167, ptr %t168
  br label %str_loop_inc16
str_pad15:
  %t169 = getelementptr i8, ptr %t150, i32 %t163
  store i8 32, ptr %t169
  br label %str_loop_inc16
str_loop_inc16:
  %t170 = add i32 %t163, 1
  store i32 %t170, ptr %t162
  br label %str_loop_cond12
str_loop_end17:
  %t171 = sext i32 3 to i64
  %t172 = sub i64 %t171, 1
  %t173 = mul i64 %t172, 1
  %t174 = add i64 0, %t173
  %t175 = mul i64 %t174, 10
  %t176 = getelementptr i8, ptr %t14, i64 %t175
  %t177 = alloca i8, i32 10
  %t178 = getelementptr i8, ptr %t177, i32 0
  store i8 84, ptr %t178
  %t179 = getelementptr i8, ptr %t177, i32 1
  store i8 72, ptr %t179
  %t180 = getelementptr i8, ptr %t177, i32 2
  store i8 73, ptr %t180
  %t181 = getelementptr i8, ptr %t177, i32 3
  store i8 82, ptr %t181
  %t182 = getelementptr i8, ptr %t177, i32 4
  store i8 68, ptr %t182
  %t183 = getelementptr i8, ptr %t177, i32 5
  store i8 45, ptr %t183
  %t184 = getelementptr i8, ptr %t177, i32 6
  store i8 84, ptr %t184
  %t185 = getelementptr i8, ptr %t177, i32 7
  store i8 69, ptr %t185
  %t186 = getelementptr i8, ptr %t177, i32 8
  store i8 82, ptr %t186
  %t187 = getelementptr i8, ptr %t177, i32 9
  store i8 77, ptr %t187
  %t188 = alloca i32
  store i32 0, ptr %t188
  br label %str_loop_cond18
str_loop_cond18:
  %t189 = load i32, ptr %t188
  %t190 = icmp slt i32 %t189, 10
  br i1 %t190, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t191 = icmp slt i32 %t189, 10
  br i1 %t191, label %str_copy20, label %str_pad21
str_copy20:
  %t192 = getelementptr i8, ptr %t177, i32 %t189
  %t193 = load i8, ptr %t192
  %t194 = getelementptr i8, ptr %t176, i32 %t189
  store i8 %t193, ptr %t194
  br label %str_loop_inc22
str_pad21:
  %t195 = getelementptr i8, ptr %t176, i32 %t189
  store i8 32, ptr %t195
  br label %str_loop_inc22
str_loop_inc22:
  %t196 = add i32 %t189, 1
  store i32 %t196, ptr %t188
  br label %str_loop_cond18
str_loop_end23:
  %t197 = sext i32 4 to i64
  %t198 = sub i64 %t197, 1
  %t199 = mul i64 %t198, 1
  %t200 = add i64 0, %t199
  %t201 = mul i64 %t200, 10
  %t202 = getelementptr i8, ptr %t14, i64 %t201
  %t203 = alloca i8, i32 10
  %t204 = getelementptr i8, ptr %t203, i32 0
  store i8 70, ptr %t204
  %t205 = getelementptr i8, ptr %t203, i32 1
  store i8 79, ptr %t205
  %t206 = getelementptr i8, ptr %t203, i32 2
  store i8 85, ptr %t206
  %t207 = getelementptr i8, ptr %t203, i32 3
  store i8 82, ptr %t207
  %t208 = getelementptr i8, ptr %t203, i32 4
  store i8 84, ptr %t208
  %t209 = getelementptr i8, ptr %t203, i32 5
  store i8 72, ptr %t209
  %t210 = getelementptr i8, ptr %t203, i32 6
  store i8 45, ptr %t210
  %t211 = getelementptr i8, ptr %t203, i32 7
  store i8 68, ptr %t211
  %t212 = getelementptr i8, ptr %t203, i32 8
  store i8 65, ptr %t212
  %t213 = getelementptr i8, ptr %t203, i32 9
  store i8 89, ptr %t213
  %t214 = alloca i32
  store i32 0, ptr %t214
  br label %str_loop_cond24
str_loop_cond24:
  %t215 = load i32, ptr %t214
  %t216 = icmp slt i32 %t215, 10
  br i1 %t216, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t217 = icmp slt i32 %t215, 10
  br i1 %t217, label %str_copy26, label %str_pad27
str_copy26:
  %t218 = getelementptr i8, ptr %t203, i32 %t215
  %t219 = load i8, ptr %t218
  %t220 = getelementptr i8, ptr %t202, i32 %t215
  store i8 %t219, ptr %t220
  br label %str_loop_inc28
str_pad27:
  %t221 = getelementptr i8, ptr %t202, i32 %t215
  store i8 32, ptr %t221
  br label %str_loop_inc28
str_loop_inc28:
  %t222 = add i32 %t215, 1
  store i32 %t222, ptr %t214
  br label %str_loop_cond24
str_loop_end29:
  %t223 = sext i32 5 to i64
  %t224 = sub i64 %t223, 1
  %t225 = mul i64 %t224, 1
  %t226 = add i64 0, %t225
  %t227 = mul i64 %t226, 10
  %t228 = getelementptr i8, ptr %t14, i64 %t227
  %t229 = alloca i8, i32 10
  %t230 = getelementptr i8, ptr %t229, i32 0
  store i8 70, ptr %t230
  %t231 = getelementptr i8, ptr %t229, i32 1
  store i8 73, ptr %t231
  %t232 = getelementptr i8, ptr %t229, i32 2
  store i8 70, ptr %t232
  %t233 = getelementptr i8, ptr %t229, i32 3
  store i8 84, ptr %t233
  %t234 = getelementptr i8, ptr %t229, i32 4
  store i8 72, ptr %t234
  %t235 = getelementptr i8, ptr %t229, i32 5
  store i8 82, ptr %t235
  %t236 = getelementptr i8, ptr %t229, i32 6
  store i8 79, ptr %t236
  %t237 = getelementptr i8, ptr %t229, i32 7
  store i8 85, ptr %t237
  %t238 = getelementptr i8, ptr %t229, i32 8
  store i8 78, ptr %t238
  %t239 = getelementptr i8, ptr %t229, i32 9
  store i8 68, ptr %t239
  %t240 = alloca i32
  store i32 0, ptr %t240
  br label %str_loop_cond30
str_loop_cond30:
  %t241 = load i32, ptr %t240
  %t242 = icmp slt i32 %t241, 10
  br i1 %t242, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t243 = icmp slt i32 %t241, 10
  br i1 %t243, label %str_copy32, label %str_pad33
str_copy32:
  %t244 = getelementptr i8, ptr %t229, i32 %t241
  %t245 = load i8, ptr %t244
  %t246 = getelementptr i8, ptr %t228, i32 %t241
  store i8 %t245, ptr %t246
  br label %str_loop_inc34
str_pad33:
  %t247 = getelementptr i8, ptr %t228, i32 %t241
  store i8 32, ptr %t247
  br label %str_loop_inc34
str_loop_inc34:
  %t248 = add i32 %t241, 1
  store i32 %t248, ptr %t240
  br label %str_loop_cond30
str_loop_end35:
  %t249 = sext i32 6 to i64
  %t250 = sub i64 %t249, 1
  %t251 = mul i64 %t250, 1
  %t252 = add i64 0, %t251
  %t253 = mul i64 %t252, 10
  %t254 = getelementptr i8, ptr %t14, i64 %t253
  %t255 = alloca i8, i32 10
  %t256 = getelementptr i8, ptr %t255, i32 0
  store i8 83, ptr %t256
  %t257 = getelementptr i8, ptr %t255, i32 1
  store i8 73, ptr %t257
  %t258 = getelementptr i8, ptr %t255, i32 2
  store i8 88, ptr %t258
  %t259 = getelementptr i8, ptr %t255, i32 3
  store i8 84, ptr %t259
  %t260 = getelementptr i8, ptr %t255, i32 4
  store i8 72, ptr %t260
  %t261 = getelementptr i8, ptr %t255, i32 5
  store i8 77, ptr %t261
  %t262 = getelementptr i8, ptr %t255, i32 6
  store i8 79, ptr %t262
  %t263 = getelementptr i8, ptr %t255, i32 7
  store i8 78, ptr %t263
  %t264 = getelementptr i8, ptr %t255, i32 8
  store i8 84, ptr %t264
  %t265 = getelementptr i8, ptr %t255, i32 9
  store i8 72, ptr %t265
  %t266 = alloca i32
  store i32 0, ptr %t266
  br label %str_loop_cond36
str_loop_cond36:
  %t267 = load i32, ptr %t266
  %t268 = icmp slt i32 %t267, 10
  br i1 %t268, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t269 = icmp slt i32 %t267, 10
  br i1 %t269, label %str_copy38, label %str_pad39
str_copy38:
  %t270 = getelementptr i8, ptr %t255, i32 %t267
  %t271 = load i8, ptr %t270
  %t272 = getelementptr i8, ptr %t254, i32 %t267
  store i8 %t271, ptr %t272
  br label %str_loop_inc40
str_pad39:
  %t273 = getelementptr i8, ptr %t254, i32 %t267
  store i8 32, ptr %t273
  br label %str_loop_inc40
str_loop_inc40:
  %t274 = add i32 %t267, 1
  store i32 %t274, ptr %t266
  br label %str_loop_cond36
str_loop_end41:
  %t275 = alloca i8, i32 13
  %t276 = getelementptr i8, ptr %t275, i32 0
  store i8 86, ptr %t276
  %t277 = getelementptr i8, ptr %t275, i32 1
  store i8 69, ptr %t277
  %t278 = getelementptr i8, ptr %t275, i32 2
  store i8 82, ptr %t278
  %t279 = getelementptr i8, ptr %t275, i32 3
  store i8 83, ptr %t279
  %t280 = getelementptr i8, ptr %t275, i32 4
  store i8 73, ptr %t280
  %t281 = getelementptr i8, ptr %t275, i32 5
  store i8 79, ptr %t281
  %t282 = getelementptr i8, ptr %t275, i32 6
  store i8 78, ptr %t282
  %t283 = getelementptr i8, ptr %t275, i32 7
  store i8 32, ptr %t283
  %t284 = getelementptr i8, ptr %t275, i32 8
  store i8 50, ptr %t284
  %t285 = getelementptr i8, ptr %t275, i32 9
  store i8 46, ptr %t285
  %t286 = getelementptr i8, ptr %t275, i32 10
  store i8 49, ptr %t286
  %t287 = getelementptr i8, ptr %t275, i32 11
  store i8 32, ptr %t287
  %t288 = getelementptr i8, ptr %t275, i32 12
  store i8 32, ptr %t288
  %t289 = alloca i32
  store i32 0, ptr %t289
  br label %str_loop_cond42
str_loop_cond42:
  %t290 = load i32, ptr %t289
  %t291 = icmp slt i32 %t290, 13
  br i1 %t291, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t292 = icmp slt i32 %t290, 13
  br i1 %t292, label %str_copy44, label %str_pad45
str_copy44:
  %t293 = getelementptr i8, ptr %t275, i32 %t290
  %t294 = load i8, ptr %t293
  %t295 = getelementptr i8, ptr %t0, i32 %t290
  store i8 %t294, ptr %t295
  br label %str_loop_inc46
str_pad45:
  %t296 = getelementptr i8, ptr %t0, i32 %t290
  store i8 32, ptr %t296
  br label %str_loop_inc46
str_loop_inc46:
  %t297 = add i32 %t290, 1
  store i32 %t297, ptr %t289
  br label %str_loop_cond42
str_loop_end47:
  %t298 = alloca i8, i32 17
  %t299 = getelementptr i8, ptr %t298, i32 0
  store i8 57, ptr %t299
  %t300 = getelementptr i8, ptr %t298, i32 1
  store i8 51, ptr %t300
  %t301 = getelementptr i8, ptr %t298, i32 2
  store i8 47, ptr %t301
  %t302 = getelementptr i8, ptr %t298, i32 3
  store i8 49, ptr %t302
  %t303 = getelementptr i8, ptr %t298, i32 4
  store i8 48, ptr %t303
  %t304 = getelementptr i8, ptr %t298, i32 5
  store i8 47, ptr %t304
  %t305 = getelementptr i8, ptr %t298, i32 6
  store i8 50, ptr %t305
  %t306 = getelementptr i8, ptr %t298, i32 7
  store i8 49, ptr %t306
  %t307 = getelementptr i8, ptr %t298, i32 8
  store i8 42, ptr %t307
  %t308 = getelementptr i8, ptr %t298, i32 9
  store i8 50, ptr %t308
  %t309 = getelementptr i8, ptr %t298, i32 10
  store i8 49, ptr %t309
  %t310 = getelementptr i8, ptr %t298, i32 11
  store i8 46, ptr %t310
  %t311 = getelementptr i8, ptr %t298, i32 12
  store i8 48, ptr %t311
  %t312 = getelementptr i8, ptr %t298, i32 13
  store i8 50, ptr %t312
  %t313 = getelementptr i8, ptr %t298, i32 14
  store i8 46, ptr %t313
  %t314 = getelementptr i8, ptr %t298, i32 15
  store i8 48, ptr %t314
  %t315 = getelementptr i8, ptr %t298, i32 16
  store i8 48, ptr %t315
  %t316 = alloca i32
  store i32 0, ptr %t316
  br label %str_loop_cond48
str_loop_cond48:
  %t317 = load i32, ptr %t316
  %t318 = icmp slt i32 %t317, 17
  br i1 %t318, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t319 = icmp slt i32 %t317, 17
  br i1 %t319, label %str_copy50, label %str_pad51
str_copy50:
  %t320 = getelementptr i8, ptr %t298, i32 %t317
  %t321 = load i8, ptr %t320
  %t322 = getelementptr i8, ptr %t1, i32 %t317
  store i8 %t321, ptr %t322
  br label %str_loop_inc52
str_pad51:
  %t323 = getelementptr i8, ptr %t1, i32 %t317
  store i8 32, ptr %t323
  br label %str_loop_inc52
str_loop_inc52:
  %t324 = add i32 %t317, 1
  store i32 %t324, ptr %t316
  br label %str_loop_cond48
str_loop_end53:
  %t325 = alloca i8, i32 13
  %t326 = getelementptr i8, ptr %t325, i32 0
  store i8 42, ptr %t326
  %t327 = getelementptr i8, ptr %t325, i32 1
  store i8 78, ptr %t327
  %t328 = getelementptr i8, ptr %t325, i32 2
  store i8 79, ptr %t328
  %t329 = getelementptr i8, ptr %t325, i32 3
  store i8 32, ptr %t329
  %t330 = getelementptr i8, ptr %t325, i32 4
  store i8 68, ptr %t330
  %t331 = getelementptr i8, ptr %t325, i32 5
  store i8 65, ptr %t331
  %t332 = getelementptr i8, ptr %t325, i32 6
  store i8 84, ptr %t332
  %t333 = getelementptr i8, ptr %t325, i32 7
  store i8 69, ptr %t333
  %t334 = getelementptr i8, ptr %t325, i32 8
  store i8 42, ptr %t334
  %t335 = getelementptr i8, ptr %t325, i32 9
  store i8 84, ptr %t335
  %t336 = getelementptr i8, ptr %t325, i32 10
  store i8 73, ptr %t336
  %t337 = getelementptr i8, ptr %t325, i32 11
  store i8 77, ptr %t337
  %t338 = getelementptr i8, ptr %t325, i32 12
  store i8 69, ptr %t338
  %t339 = alloca i32
  store i32 0, ptr %t339
  br label %str_loop_cond54
str_loop_cond54:
  %t340 = load i32, ptr %t339
  %t341 = icmp slt i32 %t340, 17
  br i1 %t341, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t342 = icmp slt i32 %t340, 13
  br i1 %t342, label %str_copy56, label %str_pad57
str_copy56:
  %t343 = getelementptr i8, ptr %t325, i32 %t340
  %t344 = load i8, ptr %t343
  %t345 = getelementptr i8, ptr %t2, i32 %t340
  store i8 %t344, ptr %t345
  br label %str_loop_inc58
str_pad57:
  %t346 = getelementptr i8, ptr %t2, i32 %t340
  store i8 32, ptr %t346
  br label %str_loop_inc58
str_loop_inc58:
  %t347 = add i32 %t340, 1
  store i32 %t347, ptr %t339
  br label %str_loop_cond54
str_loop_end59:
  %t348 = alloca i8, i32 16
  %t349 = getelementptr i8, ptr %t348, i32 0
  store i8 42, ptr %t349
  %t350 = getelementptr i8, ptr %t348, i32 1
  store i8 78, ptr %t350
  %t351 = getelementptr i8, ptr %t348, i32 2
  store i8 79, ptr %t351
  %t352 = getelementptr i8, ptr %t348, i32 3
  store i8 78, ptr %t352
  %t353 = getelementptr i8, ptr %t348, i32 4
  store i8 69, ptr %t353
  %t354 = getelementptr i8, ptr %t348, i32 5
  store i8 32, ptr %t354
  %t355 = getelementptr i8, ptr %t348, i32 6
  store i8 83, ptr %t355
  %t356 = getelementptr i8, ptr %t348, i32 7
  store i8 80, ptr %t356
  %t357 = getelementptr i8, ptr %t348, i32 8
  store i8 69, ptr %t357
  %t358 = getelementptr i8, ptr %t348, i32 9
  store i8 67, ptr %t358
  %t359 = getelementptr i8, ptr %t348, i32 10
  store i8 73, ptr %t359
  %t360 = getelementptr i8, ptr %t348, i32 11
  store i8 70, ptr %t360
  %t361 = getelementptr i8, ptr %t348, i32 12
  store i8 73, ptr %t361
  %t362 = getelementptr i8, ptr %t348, i32 13
  store i8 69, ptr %t362
  %t363 = getelementptr i8, ptr %t348, i32 14
  store i8 68, ptr %t363
  %t364 = getelementptr i8, ptr %t348, i32 15
  store i8 42, ptr %t364
  %t365 = alloca i32
  store i32 0, ptr %t365
  br label %str_loop_cond60
str_loop_cond60:
  %t366 = load i32, ptr %t365
  %t367 = icmp slt i32 %t366, 20
  br i1 %t367, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t368 = icmp slt i32 %t366, 16
  br i1 %t368, label %str_copy62, label %str_pad63
str_copy62:
  %t369 = getelementptr i8, ptr %t348, i32 %t366
  %t370 = load i8, ptr %t369
  %t371 = getelementptr i8, ptr %t4, i32 %t366
  store i8 %t370, ptr %t371
  br label %str_loop_inc64
str_pad63:
  %t372 = getelementptr i8, ptr %t4, i32 %t366
  store i8 32, ptr %t372
  br label %str_loop_inc64
str_loop_inc64:
  %t373 = add i32 %t366, 1
  store i32 %t373, ptr %t365
  br label %str_loop_cond60
str_loop_end65:
  %t374 = alloca i8, i32 17
  %t375 = getelementptr i8, ptr %t374, i32 0
  store i8 42, ptr %t375
  %t376 = getelementptr i8, ptr %t374, i32 1
  store i8 78, ptr %t376
  %t377 = getelementptr i8, ptr %t374, i32 2
  store i8 79, ptr %t377
  %t378 = getelementptr i8, ptr %t374, i32 3
  store i8 32, ptr %t378
  %t379 = getelementptr i8, ptr %t374, i32 4
  store i8 67, ptr %t379
  %t380 = getelementptr i8, ptr %t374, i32 5
  store i8 79, ptr %t380
  %t381 = getelementptr i8, ptr %t374, i32 6
  store i8 77, ptr %t381
  %t382 = getelementptr i8, ptr %t374, i32 7
  store i8 80, ptr %t382
  %t383 = getelementptr i8, ptr %t374, i32 8
  store i8 65, ptr %t383
  %t384 = getelementptr i8, ptr %t374, i32 9
  store i8 78, ptr %t384
  %t385 = getelementptr i8, ptr %t374, i32 10
  store i8 89, ptr %t385
  %t386 = getelementptr i8, ptr %t374, i32 11
  store i8 32, ptr %t386
  %t387 = getelementptr i8, ptr %t374, i32 12
  store i8 78, ptr %t387
  %t388 = getelementptr i8, ptr %t374, i32 13
  store i8 65, ptr %t388
  %t389 = getelementptr i8, ptr %t374, i32 14
  store i8 77, ptr %t389
  %t390 = getelementptr i8, ptr %t374, i32 15
  store i8 69, ptr %t390
  %t391 = getelementptr i8, ptr %t374, i32 16
  store i8 42, ptr %t391
  %t392 = alloca i32
  store i32 0, ptr %t392
  br label %str_loop_cond66
str_loop_cond66:
  %t393 = load i32, ptr %t392
  %t394 = icmp slt i32 %t393, 20
  br i1 %t394, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t395 = icmp slt i32 %t393, 17
  br i1 %t395, label %str_copy68, label %str_pad69
str_copy68:
  %t396 = getelementptr i8, ptr %t374, i32 %t393
  %t397 = load i8, ptr %t396
  %t398 = getelementptr i8, ptr %t5, i32 %t393
  store i8 %t397, ptr %t398
  br label %str_loop_inc70
str_pad69:
  %t399 = getelementptr i8, ptr %t5, i32 %t393
  store i8 32, ptr %t399
  br label %str_loop_inc70
str_loop_inc70:
  %t400 = add i32 %t393, 1
  store i32 %t400, ptr %t392
  br label %str_loop_cond66
str_loop_end71:
  %t401 = alloca i8, i32 9
  %t402 = getelementptr i8, ptr %t401, i32 0
  store i8 42, ptr %t402
  %t403 = getelementptr i8, ptr %t401, i32 1
  store i8 78, ptr %t403
  %t404 = getelementptr i8, ptr %t401, i32 2
  store i8 79, ptr %t404
  %t405 = getelementptr i8, ptr %t401, i32 3
  store i8 32, ptr %t405
  %t406 = getelementptr i8, ptr %t401, i32 4
  store i8 84, ptr %t406
  %t407 = getelementptr i8, ptr %t401, i32 5
  store i8 65, ptr %t407
  %t408 = getelementptr i8, ptr %t401, i32 6
  store i8 80, ptr %t408
  %t409 = getelementptr i8, ptr %t401, i32 7
  store i8 69, ptr %t409
  %t410 = getelementptr i8, ptr %t401, i32 8
  store i8 42, ptr %t410
  %t411 = alloca i32
  store i32 0, ptr %t411
  br label %str_loop_cond72
str_loop_cond72:
  %t412 = load i32, ptr %t411
  %t413 = icmp slt i32 %t412, 10
  br i1 %t413, label %str_loop_body73, label %str_loop_end77
str_loop_body73:
  %t414 = icmp slt i32 %t412, 9
  br i1 %t414, label %str_copy74, label %str_pad75
str_copy74:
  %t415 = getelementptr i8, ptr %t401, i32 %t412
  %t416 = load i8, ptr %t415
  %t417 = getelementptr i8, ptr %t6, i32 %t412
  store i8 %t416, ptr %t417
  br label %str_loop_inc76
str_pad75:
  %t418 = getelementptr i8, ptr %t6, i32 %t412
  store i8 32, ptr %t418
  br label %str_loop_inc76
str_loop_inc76:
  %t419 = add i32 %t412, 1
  store i32 %t419, ptr %t411
  br label %str_loop_cond72
str_loop_end77:
  %t420 = alloca i8, i32 12
  %t421 = getelementptr i8, ptr %t420, i32 0
  store i8 42, ptr %t421
  %t422 = getelementptr i8, ptr %t420, i32 1
  store i8 78, ptr %t422
  %t423 = getelementptr i8, ptr %t420, i32 2
  store i8 79, ptr %t423
  %t424 = getelementptr i8, ptr %t420, i32 3
  store i8 32, ptr %t424
  %t425 = getelementptr i8, ptr %t420, i32 4
  store i8 80, ptr %t425
  %t426 = getelementptr i8, ptr %t420, i32 5
  store i8 82, ptr %t426
  %t427 = getelementptr i8, ptr %t420, i32 6
  store i8 79, ptr %t427
  %t428 = getelementptr i8, ptr %t420, i32 7
  store i8 74, ptr %t428
  %t429 = getelementptr i8, ptr %t420, i32 8
  store i8 69, ptr %t429
  %t430 = getelementptr i8, ptr %t420, i32 9
  store i8 67, ptr %t430
  %t431 = getelementptr i8, ptr %t420, i32 10
  store i8 84, ptr %t431
  %t432 = getelementptr i8, ptr %t420, i32 11
  store i8 42, ptr %t432
  %t433 = alloca i32
  store i32 0, ptr %t433
  br label %str_loop_cond78
str_loop_cond78:
  %t434 = load i32, ptr %t433
  %t435 = icmp slt i32 %t434, 13
  br i1 %t435, label %str_loop_body79, label %str_loop_end83
str_loop_body79:
  %t436 = icmp slt i32 %t434, 12
  br i1 %t436, label %str_copy80, label %str_pad81
str_copy80:
  %t437 = getelementptr i8, ptr %t420, i32 %t434
  %t438 = load i8, ptr %t437
  %t439 = getelementptr i8, ptr %t7, i32 %t434
  store i8 %t438, ptr %t439
  br label %str_loop_inc82
str_pad81:
  %t440 = getelementptr i8, ptr %t7, i32 %t434
  store i8 32, ptr %t440
  br label %str_loop_inc82
str_loop_inc82:
  %t441 = add i32 %t434, 1
  store i32 %t441, ptr %t433
  br label %str_loop_cond78
str_loop_end83:
  %t442 = alloca i8, i32 13
  %t443 = getelementptr i8, ptr %t442, i32 0
  store i8 42, ptr %t443
  %t444 = getelementptr i8, ptr %t442, i32 1
  store i8 78, ptr %t444
  %t445 = getelementptr i8, ptr %t442, i32 2
  store i8 79, ptr %t445
  %t446 = getelementptr i8, ptr %t442, i32 3
  store i8 32, ptr %t446
  %t447 = getelementptr i8, ptr %t442, i32 4
  store i8 84, ptr %t447
  %t448 = getelementptr i8, ptr %t442, i32 5
  store i8 65, ptr %t448
  %t449 = getelementptr i8, ptr %t442, i32 6
  store i8 80, ptr %t449
  %t450 = getelementptr i8, ptr %t442, i32 7
  store i8 69, ptr %t450
  %t451 = getelementptr i8, ptr %t442, i32 8
  store i8 32, ptr %t451
  %t452 = getelementptr i8, ptr %t442, i32 9
  store i8 68, ptr %t452
  %t453 = getelementptr i8, ptr %t442, i32 10
  store i8 65, ptr %t453
  %t454 = getelementptr i8, ptr %t442, i32 11
  store i8 84, ptr %t454
  %t455 = getelementptr i8, ptr %t442, i32 12
  store i8 69, ptr %t455
  %t456 = alloca i32
  store i32 0, ptr %t456
  br label %str_loop_cond84
str_loop_cond84:
  %t457 = load i32, ptr %t456
  %t458 = icmp slt i32 %t457, 13
  br i1 %t458, label %str_loop_body85, label %str_loop_end89
str_loop_body85:
  %t459 = icmp slt i32 %t457, 13
  br i1 %t459, label %str_copy86, label %str_pad87
str_copy86:
  %t460 = getelementptr i8, ptr %t442, i32 %t457
  %t461 = load i8, ptr %t460
  %t462 = getelementptr i8, ptr %t9, i32 %t457
  store i8 %t461, ptr %t462
  br label %str_loop_inc88
str_pad87:
  %t463 = getelementptr i8, ptr %t9, i32 %t457
  store i8 32, ptr %t463
  br label %str_loop_inc88
str_loop_inc88:
  %t464 = add i32 %t457, 1
  store i32 %t464, ptr %t456
  br label %str_loop_cond84
str_loop_end89:
  %t465 = alloca i8, i32 5
  %t466 = getelementptr i8, ptr %t465, i32 0
  store i8 88, ptr %t466
  %t467 = getelementptr i8, ptr %t465, i32 1
  store i8 88, ptr %t467
  %t468 = getelementptr i8, ptr %t465, i32 2
  store i8 88, ptr %t468
  %t469 = getelementptr i8, ptr %t465, i32 3
  store i8 88, ptr %t469
  %t470 = getelementptr i8, ptr %t465, i32 4
  store i8 88, ptr %t470
  %t471 = alloca i32
  store i32 0, ptr %t471
  br label %str_loop_cond90
str_loop_cond90:
  %t472 = load i32, ptr %t471
  %t473 = icmp slt i32 %t472, 5
  br i1 %t473, label %str_loop_body91, label %str_loop_end95
str_loop_body91:
  %t474 = icmp slt i32 %t472, 5
  br i1 %t474, label %str_copy92, label %str_pad93
str_copy92:
  %t475 = getelementptr i8, ptr %t465, i32 %t472
  %t476 = load i8, ptr %t475
  %t477 = getelementptr i8, ptr %t3, i32 %t472
  store i8 %t476, ptr %t477
  br label %str_loop_inc94
str_pad93:
  %t478 = getelementptr i8, ptr %t3, i32 %t472
  store i8 32, ptr %t478
  br label %str_loop_inc94
str_loop_inc94:
  %t479 = add i32 %t472, 1
  store i32 %t479, ptr %t471
  br label %str_loop_cond90
str_loop_end95:
  %t480 = alloca i8, i32 31
  %t481 = getelementptr i8, ptr %t480, i32 0
  store i8 32, ptr %t481
  %t482 = getelementptr i8, ptr %t480, i32 1
  store i8 32, ptr %t482
  %t483 = getelementptr i8, ptr %t480, i32 2
  store i8 32, ptr %t483
  %t484 = getelementptr i8, ptr %t480, i32 3
  store i8 32, ptr %t484
  %t485 = getelementptr i8, ptr %t480, i32 4
  store i8 32, ptr %t485
  %t486 = getelementptr i8, ptr %t480, i32 5
  store i8 32, ptr %t486
  %t487 = getelementptr i8, ptr %t480, i32 6
  store i8 32, ptr %t487
  %t488 = getelementptr i8, ptr %t480, i32 7
  store i8 32, ptr %t488
  %t489 = getelementptr i8, ptr %t480, i32 8
  store i8 32, ptr %t489
  %t490 = getelementptr i8, ptr %t480, i32 9
  store i8 32, ptr %t490
  %t491 = getelementptr i8, ptr %t480, i32 10
  store i8 32, ptr %t491
  %t492 = getelementptr i8, ptr %t480, i32 11
  store i8 32, ptr %t492
  %t493 = getelementptr i8, ptr %t480, i32 12
  store i8 32, ptr %t493
  %t494 = getelementptr i8, ptr %t480, i32 13
  store i8 32, ptr %t494
  %t495 = getelementptr i8, ptr %t480, i32 14
  store i8 32, ptr %t495
  %t496 = getelementptr i8, ptr %t480, i32 15
  store i8 32, ptr %t496
  %t497 = getelementptr i8, ptr %t480, i32 16
  store i8 32, ptr %t497
  %t498 = getelementptr i8, ptr %t480, i32 17
  store i8 32, ptr %t498
  %t499 = getelementptr i8, ptr %t480, i32 18
  store i8 32, ptr %t499
  %t500 = getelementptr i8, ptr %t480, i32 19
  store i8 32, ptr %t500
  %t501 = getelementptr i8, ptr %t480, i32 20
  store i8 32, ptr %t501
  %t502 = getelementptr i8, ptr %t480, i32 21
  store i8 32, ptr %t502
  %t503 = getelementptr i8, ptr %t480, i32 22
  store i8 32, ptr %t503
  %t504 = getelementptr i8, ptr %t480, i32 23
  store i8 32, ptr %t504
  %t505 = getelementptr i8, ptr %t480, i32 24
  store i8 32, ptr %t505
  %t506 = getelementptr i8, ptr %t480, i32 25
  store i8 32, ptr %t506
  %t507 = getelementptr i8, ptr %t480, i32 26
  store i8 32, ptr %t507
  %t508 = getelementptr i8, ptr %t480, i32 27
  store i8 32, ptr %t508
  %t509 = getelementptr i8, ptr %t480, i32 28
  store i8 32, ptr %t509
  %t510 = getelementptr i8, ptr %t480, i32 29
  store i8 32, ptr %t510
  %t511 = getelementptr i8, ptr %t480, i32 30
  store i8 32, ptr %t511
  %t512 = alloca i32
  store i32 0, ptr %t512
  br label %str_loop_cond96
str_loop_cond96:
  %t513 = load i32, ptr %t512
  %t514 = icmp slt i32 %t513, 31
  br i1 %t514, label %str_loop_body97, label %str_loop_end101
str_loop_body97:
  %t515 = icmp slt i32 %t513, 31
  br i1 %t515, label %str_copy98, label %str_pad99
str_copy98:
  %t516 = getelementptr i8, ptr %t480, i32 %t513
  %t517 = load i8, ptr %t516
  %t518 = getelementptr i8, ptr %t8, i32 %t513
  store i8 %t517, ptr %t518
  br label %str_loop_inc100
str_pad99:
  %t519 = getelementptr i8, ptr %t8, i32 %t513
  store i8 32, ptr %t519
  br label %str_loop_inc100
str_loop_inc100:
  %t520 = add i32 %t513, 1
  store i32 %t520, ptr %t512
  br label %str_loop_cond96
str_loop_end101:
  store i32 0, ptr %t15
  store i32 0, ptr %t16
  store i32 0, ptr %t17
  store i32 0, ptr %t18
  store i32 0, ptr %t19
  store i32 0, ptr %t20
  store i32 0, ptr %t21
  store i32 05, ptr %t22
  store i32 06, ptr %t23
  %t521 = alloca i8, i32 5
  %t522 = getelementptr i8, ptr %t521, i32 0
  store i8 70, ptr %t522
  %t523 = getelementptr i8, ptr %t521, i32 1
  store i8 77, ptr %t523
  %t524 = getelementptr i8, ptr %t521, i32 2
  store i8 53, ptr %t524
  %t525 = getelementptr i8, ptr %t521, i32 3
  store i8 48, ptr %t525
  %t526 = getelementptr i8, ptr %t521, i32 4
  store i8 57, ptr %t526
  %t527 = alloca i32
  store i32 0, ptr %t527
  br label %str_loop_cond102
str_loop_cond102:
  %t528 = load i32, ptr %t527
  %t529 = icmp slt i32 %t528, 5
  br i1 %t529, label %str_loop_body103, label %str_loop_end107
str_loop_body103:
  %t530 = icmp slt i32 %t528, 5
  br i1 %t530, label %str_copy104, label %str_pad105
str_copy104:
  %t531 = getelementptr i8, ptr %t521, i32 %t528
  %t532 = load i8, ptr %t531
  %t533 = getelementptr i8, ptr %t3, i32 %t528
  store i8 %t532, ptr %t533
  br label %str_loop_inc106
str_pad105:
  %t534 = getelementptr i8, ptr %t3, i32 %t528
  store i8 32, ptr %t534
  br label %str_loop_inc106
str_loop_inc106:
  %t535 = add i32 %t528, 1
  store i32 %t535, ptr %t527
  br label %str_loop_cond102
str_loop_end107:
  store i32 16, ptr %t19
  %t536 = load i32, ptr %t23
  %t537 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t536, ptr %t537, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t538 = load i32, ptr %t23
  %t539 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t538, ptr %t539, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t540 = load i32, ptr %t23
  %t541 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t540, ptr %t541, ptr null, ptr null, i32 0, i32 0)
  br label %bb21
bb21:
  %t542 = load i32, ptr %t23
  %t543 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t544 = alloca i32, i32 4
  %t545 = getelementptr i32, ptr %t544, i32 0
  store i32 13, ptr %t545
  %t546 = getelementptr i32, ptr %t544, i32 1
  store i32 13, ptr %t546
  %t547 = getelementptr i32, ptr %t544, i32 2
  store i32 17, ptr %t547
  %t548 = getelementptr i32, ptr %t544, i32 3
  store i32 17, ptr %t548
  %t549 = alloca ptr, i32 6
  %t550 = getelementptr ptr, ptr %t549, i32 0
  store ptr %t545, ptr %t550
  %t551 = getelementptr ptr, ptr %t549, i32 1
  store ptr %t546, ptr %t551
  %t552 = getelementptr ptr, ptr %t549, i32 2
  store ptr %t0, ptr %t552
  %t553 = getelementptr ptr, ptr %t549, i32 3
  store ptr %t547, ptr %t553
  %t554 = getelementptr ptr, ptr %t549, i32 4
  store ptr %t548, ptr %t554
  %t555 = getelementptr ptr, ptr %t549, i32 5
  store ptr %t1, ptr %t555
  %t556 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t542, ptr %t543, ptr %t549, ptr %t556, i32 6, i32 0)
  br label %bb22
bb22:
  %t557 = load i32, ptr %t23
  %t558 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t559 = alloca i32, i32 4
  %t560 = getelementptr i32, ptr %t559, i32 0
  store i32 5, ptr %t560
  %t561 = getelementptr i32, ptr %t559, i32 1
  store i32 5, ptr %t561
  %t562 = getelementptr i32, ptr %t559, i32 2
  store i32 5, ptr %t562
  %t563 = getelementptr i32, ptr %t559, i32 3
  store i32 5, ptr %t563
  %t564 = alloca ptr, i32 6
  %t565 = getelementptr ptr, ptr %t564, i32 0
  store ptr %t560, ptr %t565
  %t566 = getelementptr ptr, ptr %t564, i32 1
  store ptr %t561, ptr %t566
  %t567 = getelementptr ptr, ptr %t564, i32 2
  store ptr %t3, ptr %t567
  %t568 = getelementptr ptr, ptr %t564, i32 3
  store ptr %t562, ptr %t568
  %t569 = getelementptr ptr, ptr %t564, i32 4
  store ptr %t563, ptr %t569
  %t570 = getelementptr ptr, ptr %t564, i32 5
  store ptr %t3, ptr %t570
  %t571 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t557, ptr %t558, ptr %t564, ptr %t571, i32 6, i32 0)
  br label %bb23
bb23:
  %t572 = load i32, ptr %t23
  %t573 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t574 = alloca i32, i32 4
  %t575 = getelementptr i32, ptr %t574, i32 0
  store i32 17, ptr %t575
  %t576 = getelementptr i32, ptr %t574, i32 1
  store i32 17, ptr %t576
  %t577 = getelementptr i32, ptr %t574, i32 2
  store i32 20, ptr %t577
  %t578 = getelementptr i32, ptr %t574, i32 3
  store i32 20, ptr %t578
  %t579 = alloca ptr, i32 6
  %t580 = getelementptr ptr, ptr %t579, i32 0
  store ptr %t575, ptr %t580
  %t581 = getelementptr ptr, ptr %t579, i32 1
  store ptr %t576, ptr %t581
  %t582 = getelementptr ptr, ptr %t579, i32 2
  store ptr %t2, ptr %t582
  %t583 = getelementptr ptr, ptr %t579, i32 3
  store ptr %t577, ptr %t583
  %t584 = getelementptr ptr, ptr %t579, i32 4
  store ptr %t578, ptr %t584
  %t585 = getelementptr ptr, ptr %t579, i32 5
  store ptr %t4, ptr %t585
  %t586 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t572, ptr %t573, ptr %t579, ptr %t586, i32 6, i32 0)
  br label %bb24
bb24:
  %t587 = load i32, ptr %t23
  %t588 = getelementptr [3 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t587, ptr %t588, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t589 = load i32, ptr %t23
  %t590 = getelementptr [3 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t589, ptr %t590, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t591 = load i32, ptr %t23
  %t592 = getelementptr [58 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t591, ptr %t592, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t593 = load i32, ptr %t23
  %t594 = getelementptr [82 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t593, ptr %t594, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t595 = load i32, ptr %t23
  %t596 = load i32, ptr %t19
  %t597 = getelementptr [78 x i8], ptr @str10, i32 0, i32 0
  %t598 = alloca i32, i32 1
  %t599 = getelementptr i32, ptr %t598, i32 0
  store i32 %t596, ptr %t599
  %t600 = alloca ptr, i32 1
  %t601 = getelementptr ptr, ptr %t600, i32 0
  store ptr %t599, ptr %t601
  %t602 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t595, ptr %t597, ptr %t600, ptr %t602, i32 1, i32 0)
  br label %bb29
bb29:
  store i32 1, ptr %t24
  store i32 0, ptr %t25
  store i32 25, ptr %t26
  store i32 3, ptr %t27
  call void @sn510_(ptr %t27, ptr %t28)
  br label %bb34
bb34:
  call void @en851_(ptr %t28, ptr %t25)
  br label %L40010
L40010:
  %t603 = load i32, ptr %t25
  %t604 = sub i32 %t603, 25
  %t605 = icmp slt i32 %t604, 0
  br i1 %t605, label %L20010, label %arith_if_zero108
arith_if_zero108:
  %t606 = icmp eq i32 %t604, 0
  br i1 %t606, label %L10010, label %L20010
L10010:
  %t607 = load i32, ptr %t15
  %t608 = add i32 %t607, 1
  store i32 %t608, ptr %t15
  br label %bb37
bb37:
  %t609 = load i32, ptr %t23
  %t610 = load i32, ptr %t24
  %t611 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t612 = alloca i32, i32 1
  %t613 = getelementptr i32, ptr %t612, i32 0
  store i32 %t610, ptr %t613
  %t614 = alloca ptr, i32 1
  %t615 = getelementptr ptr, ptr %t614, i32 0
  store ptr %t613, ptr %t615
  %t616 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t609, ptr %t611, ptr %t614, ptr %t616, i32 1, i32 0)
  br label %bb38
bb38:
  br label %L11
L20010:
  %t617 = load i32, ptr %t16
  %t618 = add i32 %t617, 1
  store i32 %t618, ptr %t16
  br label %bb40
bb40:
  %t619 = load i32, ptr %t23
  %t620 = load i32, ptr %t24
  %t621 = load i32, ptr %t25
  %t622 = load i32, ptr %t26
  %t623 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t624 = alloca i32, i32 3
  %t625 = getelementptr i32, ptr %t624, i32 0
  store i32 %t620, ptr %t625
  %t626 = getelementptr i32, ptr %t624, i32 1
  store i32 %t621, ptr %t626
  %t627 = getelementptr i32, ptr %t624, i32 2
  store i32 %t622, ptr %t627
  %t628 = alloca ptr, i32 3
  %t629 = getelementptr ptr, ptr %t628, i32 0
  store ptr %t625, ptr %t629
  %t630 = getelementptr ptr, ptr %t628, i32 1
  store ptr %t626, ptr %t630
  %t631 = getelementptr ptr, ptr %t628, i32 2
  store ptr %t627, ptr %t631
  %t632 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t619, ptr %t623, ptr %t628, ptr %t632, i32 3, i32 0)
  br label %L11
L11:
  br label %bb42
bb42:
  store i32 2, ptr %t24
  store i32 0, ptr %t25
  store i32 137, ptr %t26
  store i32 37, ptr %t28
  call void @en852_(ptr %t28)
  br label %bb47
bb47:
  %t633 = load i32, ptr %t28
  store i32 %t633, ptr %t25
  br label %L40020
L40020:
  %t634 = load i32, ptr %t25
  %t635 = sub i32 %t634, 137
  %t636 = icmp slt i32 %t635, 0
  br i1 %t636, label %L20020, label %arith_if_zero109
arith_if_zero109:
  %t637 = icmp eq i32 %t635, 0
  br i1 %t637, label %L10020, label %L20020
L10020:
  %t638 = load i32, ptr %t15
  %t639 = add i32 %t638, 1
  store i32 %t639, ptr %t15
  br label %bb50
bb50:
  %t640 = load i32, ptr %t23
  %t641 = load i32, ptr %t24
  %t642 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t643 = alloca i32, i32 1
  %t644 = getelementptr i32, ptr %t643, i32 0
  store i32 %t641, ptr %t644
  %t645 = alloca ptr, i32 1
  %t646 = getelementptr ptr, ptr %t645, i32 0
  store ptr %t644, ptr %t646
  %t647 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t640, ptr %t642, ptr %t645, ptr %t647, i32 1, i32 0)
  br label %bb51
bb51:
  br label %L21
L20020:
  %t648 = load i32, ptr %t16
  %t649 = add i32 %t648, 1
  store i32 %t649, ptr %t16
  br label %bb53
bb53:
  %t650 = load i32, ptr %t23
  %t651 = load i32, ptr %t24
  %t652 = load i32, ptr %t25
  %t653 = load i32, ptr %t26
  %t654 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t655 = alloca i32, i32 3
  %t656 = getelementptr i32, ptr %t655, i32 0
  store i32 %t651, ptr %t656
  %t657 = getelementptr i32, ptr %t655, i32 1
  store i32 %t652, ptr %t657
  %t658 = getelementptr i32, ptr %t655, i32 2
  store i32 %t653, ptr %t658
  %t659 = alloca ptr, i32 3
  %t660 = getelementptr ptr, ptr %t659, i32 0
  store ptr %t656, ptr %t660
  %t661 = getelementptr ptr, ptr %t659, i32 1
  store ptr %t657, ptr %t661
  %t662 = getelementptr ptr, ptr %t659, i32 2
  store ptr %t658, ptr %t662
  %t663 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t650, ptr %t654, ptr %t659, ptr %t663, i32 3, i32 0)
  br label %L21
L21:
  br label %bb55
bb55:
  store i32 3, ptr %t24
  store i32 0, ptr %t25
  %t664 = sub i32 0, 51
  store i32 %t664, ptr %t26
  %t665 = sub i32 0, 9
  %t666 = alloca i32
  store i32 %t665, ptr %t666
  call void @en853_(ptr %t666, ptr %t25)
  br label %L40030
L40030:
  %t667 = load i32, ptr %t25
  %t668 = add i32 %t667, 51
  %t669 = icmp slt i32 %t668, 0
  br i1 %t669, label %L20030, label %arith_if_zero110
arith_if_zero110:
  %t670 = icmp eq i32 %t668, 0
  br i1 %t670, label %L10030, label %L20030
L10030:
  %t671 = load i32, ptr %t15
  %t672 = add i32 %t671, 1
  store i32 %t672, ptr %t15
  br label %bb61
bb61:
  %t673 = load i32, ptr %t23
  %t674 = load i32, ptr %t24
  %t675 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t676 = alloca i32, i32 1
  %t677 = getelementptr i32, ptr %t676, i32 0
  store i32 %t674, ptr %t677
  %t678 = alloca ptr, i32 1
  %t679 = getelementptr ptr, ptr %t678, i32 0
  store ptr %t677, ptr %t679
  %t680 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t673, ptr %t675, ptr %t678, ptr %t680, i32 1, i32 0)
  br label %bb62
bb62:
  br label %L31
L20030:
  %t681 = load i32, ptr %t16
  %t682 = add i32 %t681, 1
  store i32 %t682, ptr %t16
  br label %bb64
bb64:
  %t683 = load i32, ptr %t23
  %t684 = load i32, ptr %t24
  %t685 = load i32, ptr %t25
  %t686 = load i32, ptr %t26
  %t687 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t688 = alloca i32, i32 3
  %t689 = getelementptr i32, ptr %t688, i32 0
  store i32 %t684, ptr %t689
  %t690 = getelementptr i32, ptr %t688, i32 1
  store i32 %t685, ptr %t690
  %t691 = getelementptr i32, ptr %t688, i32 2
  store i32 %t686, ptr %t691
  %t692 = alloca ptr, i32 3
  %t693 = getelementptr ptr, ptr %t692, i32 0
  store ptr %t689, ptr %t693
  %t694 = getelementptr ptr, ptr %t692, i32 1
  store ptr %t690, ptr %t694
  %t695 = getelementptr ptr, ptr %t692, i32 2
  store ptr %t691, ptr %t695
  %t696 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t683, ptr %t687, ptr %t692, ptr %t696, i32 3, i32 0)
  br label %L31
L31:
  br label %bb66
bb66:
  store i32 4, ptr %t24
  store i32 0, ptr %t25
  %t697 = sub i32 0, 71
  store i32 %t697, ptr %t26
  %t698 = alloca i32
  store i32 275, ptr %t698
  %t699 = alloca i32
  store i32 147, ptr %t699
  call void @en854_(ptr %t698, ptr %t699, ptr %t25)
  br label %L40040
L40040:
  %t700 = load i32, ptr %t25
  %t701 = add i32 %t700, 71
  %t702 = icmp slt i32 %t701, 0
  br i1 %t702, label %L20040, label %arith_if_zero111
arith_if_zero111:
  %t703 = icmp eq i32 %t701, 0
  br i1 %t703, label %L10040, label %L20040
L10040:
  %t704 = load i32, ptr %t15
  %t705 = add i32 %t704, 1
  store i32 %t705, ptr %t15
  br label %bb72
bb72:
  %t706 = load i32, ptr %t23
  %t707 = load i32, ptr %t24
  %t708 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t709 = alloca i32, i32 1
  %t710 = getelementptr i32, ptr %t709, i32 0
  store i32 %t707, ptr %t710
  %t711 = alloca ptr, i32 1
  %t712 = getelementptr ptr, ptr %t711, i32 0
  store ptr %t710, ptr %t712
  %t713 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t706, ptr %t708, ptr %t711, ptr %t713, i32 1, i32 0)
  br label %bb73
bb73:
  br label %L41
L20040:
  %t714 = load i32, ptr %t16
  %t715 = add i32 %t714, 1
  store i32 %t715, ptr %t16
  br label %bb75
bb75:
  %t716 = load i32, ptr %t23
  %t717 = load i32, ptr %t24
  %t718 = load i32, ptr %t25
  %t719 = load i32, ptr %t26
  %t720 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t721 = alloca i32, i32 3
  %t722 = getelementptr i32, ptr %t721, i32 0
  store i32 %t717, ptr %t722
  %t723 = getelementptr i32, ptr %t721, i32 1
  store i32 %t718, ptr %t723
  %t724 = getelementptr i32, ptr %t721, i32 2
  store i32 %t719, ptr %t724
  %t725 = alloca ptr, i32 3
  %t726 = getelementptr ptr, ptr %t725, i32 0
  store ptr %t722, ptr %t726
  %t727 = getelementptr ptr, ptr %t725, i32 1
  store ptr %t723, ptr %t727
  %t728 = getelementptr ptr, ptr %t725, i32 2
  store ptr %t724, ptr %t728
  %t729 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t716, ptr %t720, ptr %t725, ptr %t729, i32 3, i32 0)
  br label %L41
L41:
  br label %bb77
bb77:
  store i32 5, ptr %t24
  store i32 0, ptr %t25
  store i32 567, ptr %t26
  %t730 = alloca i32
  store i32 12, ptr %t730
  %t731 = sub i32 0, 15
  %t732 = alloca i32
  store i32 %t731, ptr %t732
  %t733 = alloca i32
  store i32 63, ptr %t733
  call void @en855_(ptr %t730, ptr %t732, ptr %t733, ptr %t25)
  br label %L40050
L40050:
  %t734 = load i32, ptr %t25
  %t735 = sub i32 %t734, 567
  %t736 = icmp slt i32 %t735, 0
  br i1 %t736, label %L20050, label %arith_if_zero112
arith_if_zero112:
  %t737 = icmp eq i32 %t735, 0
  br i1 %t737, label %L10050, label %L20050
L10050:
  %t738 = load i32, ptr %t15
  %t739 = add i32 %t738, 1
  store i32 %t739, ptr %t15
  br label %bb83
bb83:
  %t740 = load i32, ptr %t23
  %t741 = load i32, ptr %t24
  %t742 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t743 = alloca i32, i32 1
  %t744 = getelementptr i32, ptr %t743, i32 0
  store i32 %t741, ptr %t744
  %t745 = alloca ptr, i32 1
  %t746 = getelementptr ptr, ptr %t745, i32 0
  store ptr %t744, ptr %t746
  %t747 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t740, ptr %t742, ptr %t745, ptr %t747, i32 1, i32 0)
  br label %bb84
bb84:
  br label %L51
L20050:
  %t748 = load i32, ptr %t16
  %t749 = add i32 %t748, 1
  store i32 %t749, ptr %t16
  br label %bb86
bb86:
  %t750 = load i32, ptr %t23
  %t751 = load i32, ptr %t24
  %t752 = load i32, ptr %t25
  %t753 = load i32, ptr %t26
  %t754 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t755 = alloca i32, i32 3
  %t756 = getelementptr i32, ptr %t755, i32 0
  store i32 %t751, ptr %t756
  %t757 = getelementptr i32, ptr %t755, i32 1
  store i32 %t752, ptr %t757
  %t758 = getelementptr i32, ptr %t755, i32 2
  store i32 %t753, ptr %t758
  %t759 = alloca ptr, i32 3
  %t760 = getelementptr ptr, ptr %t759, i32 0
  store ptr %t756, ptr %t760
  %t761 = getelementptr ptr, ptr %t759, i32 1
  store ptr %t757, ptr %t761
  %t762 = getelementptr ptr, ptr %t759, i32 2
  store ptr %t758, ptr %t762
  %t763 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t750, ptr %t754, ptr %t759, ptr %t763, i32 3, i32 0)
  br label %L51
L51:
  br label %bb88
bb88:
  store i32 6, ptr %t24
  store i32 0, ptr %t25
  store i32 16, ptr %t26
  store i32 2, ptr %t28
  %t764 = sext i32 2 to i64
  %t765 = sext i32 2 to i64
  %t766 = sext i32 2 to i64
  %t767 = mul i64 1, %t766
  %t768 = sext i32 2 to i64
  %t769 = mul i64 %t767, %t768
  call void @en856_(ptr %t28, ptr %t10, ptr %t25)
  br label %L40060
L40060:
  %t770 = load i32, ptr %t25
  %t771 = sub i32 %t770, 16
  %t772 = icmp slt i32 %t771, 0
  br i1 %t772, label %L20060, label %arith_if_zero113
arith_if_zero113:
  %t773 = icmp eq i32 %t771, 0
  br i1 %t773, label %L10060, label %L20060
L10060:
  %t774 = load i32, ptr %t15
  %t775 = add i32 %t774, 1
  store i32 %t775, ptr %t15
  br label %bb95
bb95:
  %t776 = load i32, ptr %t23
  %t777 = load i32, ptr %t24
  %t778 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t779 = alloca i32, i32 1
  %t780 = getelementptr i32, ptr %t779, i32 0
  store i32 %t777, ptr %t780
  %t781 = alloca ptr, i32 1
  %t782 = getelementptr ptr, ptr %t781, i32 0
  store ptr %t780, ptr %t782
  %t783 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t776, ptr %t778, ptr %t781, ptr %t783, i32 1, i32 0)
  br label %bb96
bb96:
  br label %L61
L20060:
  %t784 = load i32, ptr %t16
  %t785 = add i32 %t784, 1
  store i32 %t785, ptr %t16
  br label %bb98
bb98:
  %t786 = load i32, ptr %t23
  %t787 = load i32, ptr %t24
  %t788 = load i32, ptr %t25
  %t789 = load i32, ptr %t26
  %t790 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t791 = alloca i32, i32 3
  %t792 = getelementptr i32, ptr %t791, i32 0
  store i32 %t787, ptr %t792
  %t793 = getelementptr i32, ptr %t791, i32 1
  store i32 %t788, ptr %t793
  %t794 = getelementptr i32, ptr %t791, i32 2
  store i32 %t789, ptr %t794
  %t795 = alloca ptr, i32 3
  %t796 = getelementptr ptr, ptr %t795, i32 0
  store ptr %t792, ptr %t796
  %t797 = getelementptr ptr, ptr %t795, i32 1
  store ptr %t793, ptr %t797
  %t798 = getelementptr ptr, ptr %t795, i32 2
  store ptr %t794, ptr %t798
  %t799 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t786, ptr %t790, ptr %t795, ptr %t799, i32 3, i32 0)
  br label %L61
L61:
  br label %bb100
bb100:
  store i32 7, ptr %t24
  store float 0.0, ptr %t29
  store float 2.25e0, ptr %t30
  %t800 = alloca float
  store float 1.5e0, ptr %t800
  call void @en857_(ptr %t800, ptr %t29, ptr @rf513_)
  br label %bb104
bb104:
  %t801 = load float, ptr %t29
  %t802 = fsub float %t801, 2.249799966812134e0
  %t803 = fcmp olt float %t802, 0.0
  br i1 %t803, label %L20070, label %arith_if_zero114
arith_if_zero114:
  %t804 = fcmp oeq float %t802, 0.0
  br i1 %t804, label %L10070, label %L40070
L40070:
  %t805 = load float, ptr %t29
  %t806 = fsub float %t805, 2.250200033187866e0
  %t807 = fcmp olt float %t806, 0.0
  br i1 %t807, label %L10070, label %arith_if_zero115
arith_if_zero115:
  %t808 = fcmp oeq float %t806, 0.0
  br i1 %t808, label %L10070, label %L20070
L10070:
  %t809 = load i32, ptr %t15
  %t810 = add i32 %t809, 1
  store i32 %t810, ptr %t15
  br label %bb107
bb107:
  %t811 = load i32, ptr %t23
  %t812 = load i32, ptr %t24
  %t813 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t814 = alloca i32, i32 1
  %t815 = getelementptr i32, ptr %t814, i32 0
  store i32 %t812, ptr %t815
  %t816 = alloca ptr, i32 1
  %t817 = getelementptr ptr, ptr %t816, i32 0
  store ptr %t815, ptr %t817
  %t818 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t811, ptr %t813, ptr %t816, ptr %t818, i32 1, i32 0)
  br label %bb108
bb108:
  br label %L71
L20070:
  %t819 = load i32, ptr %t16
  %t820 = add i32 %t819, 1
  store i32 %t820, ptr %t16
  br label %bb110
bb110:
  %t821 = load i32, ptr %t23
  %t822 = load i32, ptr %t24
  %t823 = load float, ptr %t29
  %t824 = load float, ptr %t30
  %t825 = fpext float %t823 to double
  %t826 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t825)
  %t827 = fpext float %t824 to double
  %t828 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t827)
  %t829 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t830 = alloca i32, i32 1
  %t831 = getelementptr i32, ptr %t830, i32 0
  store i32 %t822, ptr %t831
  %t832 = alloca ptr, i32 3
  %t833 = getelementptr ptr, ptr %t832, i32 0
  store ptr %t831, ptr %t833
  %t834 = getelementptr ptr, ptr %t832, i32 1
  store ptr %t826, ptr %t834
  %t835 = getelementptr ptr, ptr %t832, i32 2
  store ptr %t828, ptr %t835
  %t836 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t821, ptr %t829, ptr %t832, ptr %t836, i32 3, i32 0)
  br label %L71
L71:
  br label %bb112
bb112:
  store i32 8, ptr %t24
  store i32 0, ptr %t25
  store i32 19, ptr %t26
  store i32 2, ptr %t28
  %t837 = call i32 @en858_(ptr %t28)
  %t838 = icmp eq i32 %t837, 1
  br i1 %t838, label %L82, label %altret116
altret116:
  %t839 = icmp eq i32 %t837, 2
  br i1 %t839, label %L83, label %L82
L82:
  store i32 5, ptr %t25
  br label %bb118
bb118:
  br label %L84
L83:
  store i32 19, ptr %t25
  br label %L84
L84:
  br label %L40080
L40080:
  %t840 = load i32, ptr %t25
  %t841 = sub i32 %t840, 19
  %t842 = icmp slt i32 %t841, 0
  br i1 %t842, label %L20080, label %arith_if_zero117
arith_if_zero117:
  %t843 = icmp eq i32 %t841, 0
  br i1 %t843, label %L10080, label %L20080
L10080:
  %t844 = load i32, ptr %t15
  %t845 = add i32 %t844, 1
  store i32 %t845, ptr %t15
  br label %bb123
bb123:
  %t846 = load i32, ptr %t23
  %t847 = load i32, ptr %t24
  %t848 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t849 = alloca i32, i32 1
  %t850 = getelementptr i32, ptr %t849, i32 0
  store i32 %t847, ptr %t850
  %t851 = alloca ptr, i32 1
  %t852 = getelementptr ptr, ptr %t851, i32 0
  store ptr %t850, ptr %t852
  %t853 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t846, ptr %t848, ptr %t851, ptr %t853, i32 1, i32 0)
  br label %bb124
bb124:
  br label %L81
L20080:
  %t854 = load i32, ptr %t16
  %t855 = add i32 %t854, 1
  store i32 %t855, ptr %t16
  br label %bb126
bb126:
  %t856 = load i32, ptr %t23
  %t857 = load i32, ptr %t24
  %t858 = load i32, ptr %t25
  %t859 = load i32, ptr %t26
  %t860 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t861 = alloca i32, i32 3
  %t862 = getelementptr i32, ptr %t861, i32 0
  store i32 %t857, ptr %t862
  %t863 = getelementptr i32, ptr %t861, i32 1
  store i32 %t858, ptr %t863
  %t864 = getelementptr i32, ptr %t861, i32 2
  store i32 %t859, ptr %t864
  %t865 = alloca ptr, i32 3
  %t866 = getelementptr ptr, ptr %t865, i32 0
  store ptr %t862, ptr %t866
  %t867 = getelementptr ptr, ptr %t865, i32 1
  store ptr %t863, ptr %t867
  %t868 = getelementptr ptr, ptr %t865, i32 2
  store ptr %t864, ptr %t868
  %t869 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t856, ptr %t860, ptr %t865, ptr %t869, i32 3, i32 0)
  br label %L81
L81:
  br label %bb128
bb128:
  store i32 9, ptr %t24
  store i32 0, ptr %t25
  store i32 88, ptr %t26
  store i32 65, ptr %t33
  store i32 23, ptr %t34
  call void @en859_()
  br label %bb134
bb134:
  %t870 = load i32, ptr %t32
  store i32 %t870, ptr %t25
  br label %L40090
L40090:
  %t871 = load i32, ptr %t25
  %t872 = sub i32 %t871, 88
  %t873 = icmp slt i32 %t872, 0
  br i1 %t873, label %L20090, label %arith_if_zero118
arith_if_zero118:
  %t874 = icmp eq i32 %t872, 0
  br i1 %t874, label %L10090, label %L20090
L10090:
  %t875 = load i32, ptr %t15
  %t876 = add i32 %t875, 1
  store i32 %t876, ptr %t15
  br label %bb137
bb137:
  %t877 = load i32, ptr %t23
  %t878 = load i32, ptr %t24
  %t879 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t880 = alloca i32, i32 1
  %t881 = getelementptr i32, ptr %t880, i32 0
  store i32 %t878, ptr %t881
  %t882 = alloca ptr, i32 1
  %t883 = getelementptr ptr, ptr %t882, i32 0
  store ptr %t881, ptr %t883
  %t884 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t877, ptr %t879, ptr %t882, ptr %t884, i32 1, i32 0)
  br label %bb138
bb138:
  br label %L91
L20090:
  %t885 = load i32, ptr %t16
  %t886 = add i32 %t885, 1
  store i32 %t886, ptr %t16
  br label %bb140
bb140:
  %t887 = load i32, ptr %t23
  %t888 = load i32, ptr %t24
  %t889 = load i32, ptr %t25
  %t890 = load i32, ptr %t26
  %t891 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t892 = alloca i32, i32 3
  %t893 = getelementptr i32, ptr %t892, i32 0
  store i32 %t888, ptr %t893
  %t894 = getelementptr i32, ptr %t892, i32 1
  store i32 %t889, ptr %t894
  %t895 = getelementptr i32, ptr %t892, i32 2
  store i32 %t890, ptr %t895
  %t896 = alloca ptr, i32 3
  %t897 = getelementptr ptr, ptr %t896, i32 0
  store ptr %t893, ptr %t897
  %t898 = getelementptr ptr, ptr %t896, i32 1
  store ptr %t894, ptr %t898
  %t899 = getelementptr ptr, ptr %t896, i32 2
  store ptr %t895, ptr %t899
  %t900 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t887, ptr %t891, ptr %t896, ptr %t900, i32 3, i32 0)
  br label %L91
L91:
  br label %bb142
bb142:
  store i32 10, ptr %t24
  store i32 0, ptr %t25
  %t901 = sub i32 0, 13
  store i32 %t901, ptr %t26
  store i32 4, ptr %t32
  %t902 = sub i32 0, 17
  store i32 %t902, ptr %t33
  call void @en860_()
  br label %bb148
bb148:
  %t903 = load i32, ptr %t34
  store i32 %t903, ptr %t25
  br label %L40100
L40100:
  %t904 = load i32, ptr %t25
  %t905 = add i32 %t904, 13
  %t906 = icmp slt i32 %t905, 0
  br i1 %t906, label %L20100, label %arith_if_zero119
arith_if_zero119:
  %t907 = icmp eq i32 %t905, 0
  br i1 %t907, label %L10100, label %L20100
L10100:
  %t908 = load i32, ptr %t15
  %t909 = add i32 %t908, 1
  store i32 %t909, ptr %t15
  br label %bb151
bb151:
  %t910 = load i32, ptr %t23
  %t911 = load i32, ptr %t24
  %t912 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t913 = alloca i32, i32 1
  %t914 = getelementptr i32, ptr %t913, i32 0
  store i32 %t911, ptr %t914
  %t915 = alloca ptr, i32 1
  %t916 = getelementptr ptr, ptr %t915, i32 0
  store ptr %t914, ptr %t916
  %t917 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t910, ptr %t912, ptr %t915, ptr %t917, i32 1, i32 0)
  br label %bb152
bb152:
  br label %L101
L20100:
  %t918 = load i32, ptr %t16
  %t919 = add i32 %t918, 1
  store i32 %t919, ptr %t16
  br label %bb154
bb154:
  %t920 = load i32, ptr %t23
  %t921 = load i32, ptr %t24
  %t922 = load i32, ptr %t25
  %t923 = load i32, ptr %t26
  %t924 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t925 = alloca i32, i32 3
  %t926 = getelementptr i32, ptr %t925, i32 0
  store i32 %t921, ptr %t926
  %t927 = getelementptr i32, ptr %t925, i32 1
  store i32 %t922, ptr %t927
  %t928 = getelementptr i32, ptr %t925, i32 2
  store i32 %t923, ptr %t928
  %t929 = alloca ptr, i32 3
  %t930 = getelementptr ptr, ptr %t929, i32 0
  store ptr %t926, ptr %t930
  %t931 = getelementptr ptr, ptr %t929, i32 1
  store ptr %t927, ptr %t931
  %t932 = getelementptr ptr, ptr %t929, i32 2
  store ptr %t928, ptr %t932
  %t933 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t920, ptr %t924, ptr %t929, ptr %t933, i32 3, i32 0)
  br label %L101
L101:
  br label %bb156
bb156:
  store i32 11, ptr %t24
  store float 0.0, ptr %t29
  store float 3.6750000435858965e-3, ptr %t30
  %t934 = alloca float
  store float 3.500000014901161e-2, ptr %t934
  %t935 = call float @rf513_(ptr %t934)
  store float %t935, ptr %t31
  %t936 = call float @ef852_(ptr %t31)
  store float %t936, ptr %t29
  %t937 = load float, ptr %t29
  %t938 = fsub float %t937, 3.674800042062998e-3
  %t939 = fcmp olt float %t938, 0.0
  br i1 %t939, label %L20110, label %arith_if_zero120
arith_if_zero120:
  %t940 = fcmp oeq float %t938, 0.0
  br i1 %t940, label %L10110, label %L40110
L40110:
  %t941 = load float, ptr %t29
  %t942 = fsub float %t941, 3.675200045108795e-3
  %t943 = fcmp olt float %t942, 0.0
  br i1 %t943, label %L10110, label %arith_if_zero121
arith_if_zero121:
  %t944 = fcmp oeq float %t942, 0.0
  br i1 %t944, label %L10110, label %L20110
L10110:
  %t945 = load i32, ptr %t15
  %t946 = add i32 %t945, 1
  store i32 %t946, ptr %t15
  br label %bb164
bb164:
  %t947 = load i32, ptr %t23
  %t948 = load i32, ptr %t24
  %t949 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t950 = alloca i32, i32 1
  %t951 = getelementptr i32, ptr %t950, i32 0
  store i32 %t948, ptr %t951
  %t952 = alloca ptr, i32 1
  %t953 = getelementptr ptr, ptr %t952, i32 0
  store ptr %t951, ptr %t953
  %t954 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t947, ptr %t949, ptr %t952, ptr %t954, i32 1, i32 0)
  br label %bb165
bb165:
  br label %L111
L20110:
  %t955 = load i32, ptr %t16
  %t956 = add i32 %t955, 1
  store i32 %t956, ptr %t16
  br label %bb167
bb167:
  %t957 = load i32, ptr %t23
  %t958 = load i32, ptr %t24
  %t959 = load float, ptr %t29
  %t960 = load float, ptr %t30
  %t961 = fpext float %t959 to double
  %t962 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t961)
  %t963 = fpext float %t960 to double
  %t964 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t963)
  %t965 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t966 = alloca i32, i32 1
  %t967 = getelementptr i32, ptr %t966, i32 0
  store i32 %t958, ptr %t967
  %t968 = alloca ptr, i32 3
  %t969 = getelementptr ptr, ptr %t968, i32 0
  store ptr %t967, ptr %t969
  %t970 = getelementptr ptr, ptr %t968, i32 1
  store ptr %t962, ptr %t970
  %t971 = getelementptr ptr, ptr %t968, i32 2
  store ptr %t964, ptr %t971
  %t972 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t957, ptr %t965, ptr %t968, ptr %t972, i32 3, i32 0)
  br label %L111
L111:
  br label %bb169
bb169:
  store i32 12, ptr %t24
  store i32 0, ptr %t25
  store i32 34, ptr %t26
  %t973 = alloca i32
  store i32 31, ptr %t973
  call void @sn510_(ptr %t973, ptr %t25)
  br label %L40120
L40120:
  %t974 = load i32, ptr %t25
  %t975 = sub i32 %t974, 34
  %t976 = icmp slt i32 %t975, 0
  br i1 %t976, label %L20120, label %arith_if_zero122
arith_if_zero122:
  %t977 = icmp eq i32 %t975, 0
  br i1 %t977, label %L10120, label %L20120
L10120:
  %t978 = load i32, ptr %t15
  %t979 = add i32 %t978, 1
  store i32 %t979, ptr %t15
  br label %bb175
bb175:
  %t980 = load i32, ptr %t23
  %t981 = load i32, ptr %t24
  %t982 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t983 = alloca i32, i32 1
  %t984 = getelementptr i32, ptr %t983, i32 0
  store i32 %t981, ptr %t984
  %t985 = alloca ptr, i32 1
  %t986 = getelementptr ptr, ptr %t985, i32 0
  store ptr %t984, ptr %t986
  %t987 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t980, ptr %t982, ptr %t985, ptr %t987, i32 1, i32 0)
  br label %bb176
bb176:
  br label %L121
L20120:
  %t988 = load i32, ptr %t16
  %t989 = add i32 %t988, 1
  store i32 %t989, ptr %t16
  br label %bb178
bb178:
  %t990 = load i32, ptr %t23
  %t991 = load i32, ptr %t24
  %t992 = load i32, ptr %t25
  %t993 = load i32, ptr %t26
  %t994 = getelementptr [79 x i8], ptr @str13, i32 0, i32 0
  %t995 = alloca i32, i32 3
  %t996 = getelementptr i32, ptr %t995, i32 0
  store i32 %t991, ptr %t996
  %t997 = getelementptr i32, ptr %t995, i32 1
  store i32 %t992, ptr %t997
  %t998 = getelementptr i32, ptr %t995, i32 2
  store i32 %t993, ptr %t998
  %t999 = alloca ptr, i32 3
  %t1000 = getelementptr ptr, ptr %t999, i32 0
  store ptr %t996, ptr %t1000
  %t1001 = getelementptr ptr, ptr %t999, i32 1
  store ptr %t997, ptr %t1001
  %t1002 = getelementptr ptr, ptr %t999, i32 2
  store ptr %t998, ptr %t1002
  %t1003 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t990, ptr %t994, ptr %t999, ptr %t1003, i32 3, i32 0)
  br label %L121
L121:
  br label %bb180
bb180:
  store i32 13, ptr %t24
  %t1004 = alloca i8
  %t1005 = getelementptr i8, ptr %t1004, i32 0
  store i8 32, ptr %t1005
  %t1006 = alloca i32
  store i32 0, ptr %t1006
  br label %str_loop_cond123
str_loop_cond123:
  %t1007 = load i32, ptr %t1006
  %t1008 = icmp slt i32 %t1007, 12
  br i1 %t1008, label %str_loop_body124, label %str_loop_end128
str_loop_body124:
  %t1009 = icmp slt i32 %t1007, 1
  br i1 %t1009, label %str_copy125, label %str_pad126
str_copy125:
  %t1010 = getelementptr i8, ptr %t1004, i32 %t1007
  %t1011 = load i8, ptr %t1010
  %t1012 = getelementptr i8, ptr %t11, i32 %t1007
  store i8 %t1011, ptr %t1012
  br label %str_loop_inc127
str_pad126:
  %t1013 = getelementptr i8, ptr %t11, i32 %t1007
  store i8 32, ptr %t1013
  br label %str_loop_inc127
str_loop_inc127:
  %t1014 = add i32 %t1007, 1
  store i32 %t1014, ptr %t1006
  br label %str_loop_cond123
str_loop_end128:
  %t1015 = alloca i8, i32 30
  %t1016 = getelementptr i8, ptr %t1015, i32 0
  store i8 67, ptr %t1016
  %t1017 = getelementptr i8, ptr %t1015, i32 1
  store i8 79, ptr %t1017
  %t1018 = getelementptr i8, ptr %t1015, i32 2
  store i8 76, ptr %t1018
  %t1019 = getelementptr i8, ptr %t1015, i32 3
  store i8 79, ptr %t1019
  %t1020 = getelementptr i8, ptr %t1015, i32 4
  store i8 82, ptr %t1020
  %t1021 = getelementptr i8, ptr %t1015, i32 5
  store i8 61, ptr %t1021
  %t1022 = getelementptr i8, ptr %t1015, i32 6
  store i8 89, ptr %t1022
  %t1023 = getelementptr i8, ptr %t1015, i32 7
  store i8 69, ptr %t1023
  %t1024 = getelementptr i8, ptr %t1015, i32 8
  store i8 76, ptr %t1024
  %t1025 = getelementptr i8, ptr %t1015, i32 9
  store i8 76, ptr %t1025
  %t1026 = getelementptr i8, ptr %t1015, i32 10
  store i8 79, ptr %t1026
  %t1027 = getelementptr i8, ptr %t1015, i32 11
  store i8 87, ptr %t1027
  %t1028 = getelementptr i8, ptr %t1015, i32 12
  store i8 32, ptr %t1028
  %t1029 = getelementptr i8, ptr %t1015, i32 13
  store i8 32, ptr %t1029
  %t1030 = getelementptr i8, ptr %t1015, i32 14
  store i8 32, ptr %t1030
  %t1031 = getelementptr i8, ptr %t1015, i32 15
  store i8 32, ptr %t1031
  %t1032 = getelementptr i8, ptr %t1015, i32 16
  store i8 32, ptr %t1032
  %t1033 = getelementptr i8, ptr %t1015, i32 17
  store i8 32, ptr %t1033
  %t1034 = getelementptr i8, ptr %t1015, i32 18
  store i8 32, ptr %t1034
  %t1035 = getelementptr i8, ptr %t1015, i32 19
  store i8 32, ptr %t1035
  %t1036 = getelementptr i8, ptr %t1015, i32 20
  store i8 32, ptr %t1036
  %t1037 = getelementptr i8, ptr %t1015, i32 21
  store i8 32, ptr %t1037
  %t1038 = getelementptr i8, ptr %t1015, i32 22
  store i8 32, ptr %t1038
  %t1039 = getelementptr i8, ptr %t1015, i32 23
  store i8 32, ptr %t1039
  %t1040 = getelementptr i8, ptr %t1015, i32 24
  store i8 32, ptr %t1040
  %t1041 = getelementptr i8, ptr %t1015, i32 25
  store i8 32, ptr %t1041
  %t1042 = getelementptr i8, ptr %t1015, i32 26
  store i8 32, ptr %t1042
  %t1043 = getelementptr i8, ptr %t1015, i32 27
  store i8 32, ptr %t1043
  %t1044 = getelementptr i8, ptr %t1015, i32 28
  store i8 32, ptr %t1044
  %t1045 = getelementptr i8, ptr %t1015, i32 29
  store i8 32, ptr %t1045
  %t1046 = alloca i32
  store i32 0, ptr %t1046
  br label %str_loop_cond129
str_loop_cond129:
  %t1047 = load i32, ptr %t1046
  %t1048 = icmp slt i32 %t1047, 12
  br i1 %t1048, label %str_loop_body130, label %str_loop_end134
str_loop_body130:
  %t1049 = icmp slt i32 %t1047, 30
  br i1 %t1049, label %str_copy131, label %str_pad132
str_copy131:
  %t1050 = getelementptr i8, ptr %t1015, i32 %t1047
  %t1051 = load i8, ptr %t1050
  %t1052 = getelementptr i8, ptr %t12, i32 %t1047
  store i8 %t1051, ptr %t1052
  br label %str_loop_inc133
str_pad132:
  %t1053 = getelementptr i8, ptr %t12, i32 %t1047
  store i8 32, ptr %t1053
  br label %str_loop_inc133
str_loop_inc133:
  %t1054 = add i32 %t1047, 1
  store i32 %t1054, ptr %t1046
  br label %str_loop_cond129
str_loop_end134:
  %t1055 = sext i32 10 to i64
  %t1056 = sext i32 15 to i64
  %t1057 = sext i32 1 to i64
  %t1058 = sub i64 %t1055, %t1057
  %t1059 = getelementptr i8, ptr %t13, i64 %t1058
  %t1060 = sub i64 %t1056, %t1055
  %t1061 = sext i32 1 to i64
  %t1062 = add i64 %t1060, %t1061
  %t1063 = sext i32 15 to i64
  %t1064 = sext i32 10 to i64
  %t1065 = sub i64 %t1063, %t1064
  %t1066 = sext i32 1 to i64
  %t1067 = add i64 %t1065, %t1066
  %t1068 = sext i32 12 to i64
  call void @sn511_(ptr %t1059, ptr %t11, i64 %t1067, i64 %t1068)
  br label %bb184
bb184:
  store i32 0, ptr %t25
  %t1069 = alloca i8, i32 30
  %t1070 = getelementptr i8, ptr %t1069, i32 0
  store i8 67, ptr %t1070
  %t1071 = getelementptr i8, ptr %t1069, i32 1
  store i8 79, ptr %t1071
  %t1072 = getelementptr i8, ptr %t1069, i32 2
  store i8 76, ptr %t1072
  %t1073 = getelementptr i8, ptr %t1069, i32 3
  store i8 79, ptr %t1073
  %t1074 = getelementptr i8, ptr %t1069, i32 4
  store i8 82, ptr %t1074
  %t1075 = getelementptr i8, ptr %t1069, i32 5
  store i8 61, ptr %t1075
  %t1076 = getelementptr i8, ptr %t1069, i32 6
  store i8 89, ptr %t1076
  %t1077 = getelementptr i8, ptr %t1069, i32 7
  store i8 69, ptr %t1077
  %t1078 = getelementptr i8, ptr %t1069, i32 8
  store i8 76, ptr %t1078
  %t1079 = getelementptr i8, ptr %t1069, i32 9
  store i8 76, ptr %t1079
  %t1080 = getelementptr i8, ptr %t1069, i32 10
  store i8 79, ptr %t1080
  %t1081 = getelementptr i8, ptr %t1069, i32 11
  store i8 87, ptr %t1081
  %t1082 = getelementptr i8, ptr %t1069, i32 12
  store i8 32, ptr %t1082
  %t1083 = getelementptr i8, ptr %t1069, i32 13
  store i8 32, ptr %t1083
  %t1084 = getelementptr i8, ptr %t1069, i32 14
  store i8 32, ptr %t1084
  %t1085 = getelementptr i8, ptr %t1069, i32 15
  store i8 32, ptr %t1085
  %t1086 = getelementptr i8, ptr %t1069, i32 16
  store i8 32, ptr %t1086
  %t1087 = getelementptr i8, ptr %t1069, i32 17
  store i8 32, ptr %t1087
  %t1088 = getelementptr i8, ptr %t1069, i32 18
  store i8 32, ptr %t1088
  %t1089 = getelementptr i8, ptr %t1069, i32 19
  store i8 32, ptr %t1089
  %t1090 = getelementptr i8, ptr %t1069, i32 20
  store i8 32, ptr %t1090
  %t1091 = getelementptr i8, ptr %t1069, i32 21
  store i8 32, ptr %t1091
  %t1092 = getelementptr i8, ptr %t1069, i32 22
  store i8 32, ptr %t1092
  %t1093 = getelementptr i8, ptr %t1069, i32 23
  store i8 32, ptr %t1093
  %t1094 = getelementptr i8, ptr %t1069, i32 24
  store i8 32, ptr %t1094
  %t1095 = getelementptr i8, ptr %t1069, i32 25
  store i8 32, ptr %t1095
  %t1096 = getelementptr i8, ptr %t1069, i32 26
  store i8 32, ptr %t1096
  %t1097 = getelementptr i8, ptr %t1069, i32 27
  store i8 32, ptr %t1097
  %t1098 = getelementptr i8, ptr %t1069, i32 28
  store i8 32, ptr %t1098
  %t1099 = getelementptr i8, ptr %t1069, i32 29
  store i8 32, ptr %t1099
  %t1100 = call i32 @col6forge_char_compare(ptr %t11, i32 12, ptr %t1069, i32 30)
  %t1101 = icmp eq i32 %t1100, 0
  br i1 %t1101, label %if_then135, label %L40130
if_then135:
  store i32 1, ptr %t25
  br label %L40130
L40130:
  %t1102 = load i32, ptr %t25
  %t1103 = sub i32 %t1102, 1
  %t1104 = icmp slt i32 %t1103, 0
  br i1 %t1104, label %L20130, label %arith_if_zero136
arith_if_zero136:
  %t1105 = icmp eq i32 %t1103, 0
  br i1 %t1105, label %L10130, label %L20130
L10130:
  %t1106 = load i32, ptr %t15
  %t1107 = add i32 %t1106, 1
  store i32 %t1107, ptr %t15
  br label %bb188
bb188:
  %t1108 = load i32, ptr %t23
  %t1109 = load i32, ptr %t24
  %t1110 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t1111 = alloca i32, i32 1
  %t1112 = getelementptr i32, ptr %t1111, i32 0
  store i32 %t1109, ptr %t1112
  %t1113 = alloca ptr, i32 1
  %t1114 = getelementptr ptr, ptr %t1113, i32 0
  store ptr %t1112, ptr %t1114
  %t1115 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1108, ptr %t1110, ptr %t1113, ptr %t1115, i32 1, i32 0)
  br label %bb189
bb189:
  br label %L131
L20130:
  %t1116 = load i32, ptr %t16
  %t1117 = add i32 %t1116, 1
  store i32 %t1117, ptr %t16
  br label %bb191
bb191:
  %t1118 = load i32, ptr %t23
  %t1119 = load i32, ptr %t24
  %t1120 = getelementptr [85 x i8], ptr @str17, i32 0, i32 0
  %t1121 = alloca i32, i32 5
  %t1122 = getelementptr i32, ptr %t1121, i32 0
  store i32 %t1119, ptr %t1122
  %t1123 = getelementptr i32, ptr %t1121, i32 1
  store i32 21, ptr %t1123
  %t1124 = getelementptr i32, ptr %t1121, i32 2
  store i32 12, ptr %t1124
  %t1125 = getelementptr i32, ptr %t1121, i32 3
  store i32 21, ptr %t1125
  %t1126 = getelementptr i32, ptr %t1121, i32 4
  store i32 12, ptr %t1126
  %t1127 = alloca ptr, i32 7
  %t1128 = getelementptr ptr, ptr %t1127, i32 0
  store ptr %t1122, ptr %t1128
  %t1129 = getelementptr ptr, ptr %t1127, i32 1
  store ptr %t1123, ptr %t1129
  %t1130 = getelementptr ptr, ptr %t1127, i32 2
  store ptr %t1124, ptr %t1130
  %t1131 = getelementptr ptr, ptr %t1127, i32 3
  store ptr %t11, ptr %t1131
  %t1132 = getelementptr ptr, ptr %t1127, i32 4
  store ptr %t1125, ptr %t1132
  %t1133 = getelementptr ptr, ptr %t1127, i32 5
  store ptr %t1126, ptr %t1133
  %t1134 = getelementptr ptr, ptr %t1127, i32 6
  store ptr %t12, ptr %t1134
  %t1135 = getelementptr [8 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1118, ptr %t1120, ptr %t1127, ptr %t1135, i32 7, i32 0)
  br label %L131
L131:
  br label %bb193
bb193:
  store i32 14, ptr %t24
  %t1136 = alloca i8
  %t1137 = getelementptr i8, ptr %t1136, i32 0
  store i8 32, ptr %t1137
  %t1138 = alloca i32
  store i32 0, ptr %t1138
  br label %str_loop_cond137
str_loop_cond137:
  %t1139 = load i32, ptr %t1138
  %t1140 = icmp slt i32 %t1139, 12
  br i1 %t1140, label %str_loop_body138, label %str_loop_end142
str_loop_body138:
  %t1141 = icmp slt i32 %t1139, 1
  br i1 %t1141, label %str_copy139, label %str_pad140
str_copy139:
  %t1142 = getelementptr i8, ptr %t1136, i32 %t1139
  %t1143 = load i8, ptr %t1142
  %t1144 = getelementptr i8, ptr %t11, i32 %t1139
  store i8 %t1143, ptr %t1144
  br label %str_loop_inc141
str_pad140:
  %t1145 = getelementptr i8, ptr %t11, i32 %t1139
  store i8 32, ptr %t1145
  br label %str_loop_inc141
str_loop_inc141:
  %t1146 = add i32 %t1139, 1
  store i32 %t1146, ptr %t1138
  br label %str_loop_cond137
str_loop_end142:
  %t1147 = alloca i8, i32 30
  %t1148 = getelementptr i8, ptr %t1147, i32 0
  store i8 67, ptr %t1148
  %t1149 = getelementptr i8, ptr %t1147, i32 1
  store i8 79, ptr %t1149
  %t1150 = getelementptr i8, ptr %t1147, i32 2
  store i8 76, ptr %t1150
  %t1151 = getelementptr i8, ptr %t1147, i32 3
  store i8 79, ptr %t1151
  %t1152 = getelementptr i8, ptr %t1147, i32 4
  store i8 82, ptr %t1152
  %t1153 = getelementptr i8, ptr %t1147, i32 5
  store i8 61, ptr %t1153
  %t1154 = getelementptr i8, ptr %t1147, i32 6
  store i8 86, ptr %t1154
  %t1155 = getelementptr i8, ptr %t1147, i32 7
  store i8 73, ptr %t1155
  %t1156 = getelementptr i8, ptr %t1147, i32 8
  store i8 79, ptr %t1156
  %t1157 = getelementptr i8, ptr %t1147, i32 9
  store i8 76, ptr %t1157
  %t1158 = getelementptr i8, ptr %t1147, i32 10
  store i8 69, ptr %t1158
  %t1159 = getelementptr i8, ptr %t1147, i32 11
  store i8 84, ptr %t1159
  %t1160 = getelementptr i8, ptr %t1147, i32 12
  store i8 32, ptr %t1160
  %t1161 = getelementptr i8, ptr %t1147, i32 13
  store i8 32, ptr %t1161
  %t1162 = getelementptr i8, ptr %t1147, i32 14
  store i8 32, ptr %t1162
  %t1163 = getelementptr i8, ptr %t1147, i32 15
  store i8 32, ptr %t1163
  %t1164 = getelementptr i8, ptr %t1147, i32 16
  store i8 32, ptr %t1164
  %t1165 = getelementptr i8, ptr %t1147, i32 17
  store i8 32, ptr %t1165
  %t1166 = getelementptr i8, ptr %t1147, i32 18
  store i8 32, ptr %t1166
  %t1167 = getelementptr i8, ptr %t1147, i32 19
  store i8 32, ptr %t1167
  %t1168 = getelementptr i8, ptr %t1147, i32 20
  store i8 32, ptr %t1168
  %t1169 = getelementptr i8, ptr %t1147, i32 21
  store i8 32, ptr %t1169
  %t1170 = getelementptr i8, ptr %t1147, i32 22
  store i8 32, ptr %t1170
  %t1171 = getelementptr i8, ptr %t1147, i32 23
  store i8 32, ptr %t1171
  %t1172 = getelementptr i8, ptr %t1147, i32 24
  store i8 32, ptr %t1172
  %t1173 = getelementptr i8, ptr %t1147, i32 25
  store i8 32, ptr %t1173
  %t1174 = getelementptr i8, ptr %t1147, i32 26
  store i8 32, ptr %t1174
  %t1175 = getelementptr i8, ptr %t1147, i32 27
  store i8 32, ptr %t1175
  %t1176 = getelementptr i8, ptr %t1147, i32 28
  store i8 32, ptr %t1176
  %t1177 = getelementptr i8, ptr %t1147, i32 29
  store i8 32, ptr %t1177
  %t1178 = alloca i32
  store i32 0, ptr %t1178
  br label %str_loop_cond143
str_loop_cond143:
  %t1179 = load i32, ptr %t1178
  %t1180 = icmp slt i32 %t1179, 12
  br i1 %t1180, label %str_loop_body144, label %str_loop_end148
str_loop_body144:
  %t1181 = icmp slt i32 %t1179, 30
  br i1 %t1181, label %str_copy145, label %str_pad146
str_copy145:
  %t1182 = getelementptr i8, ptr %t1147, i32 %t1179
  %t1183 = load i8, ptr %t1182
  %t1184 = getelementptr i8, ptr %t12, i32 %t1179
  store i8 %t1183, ptr %t1184
  br label %str_loop_inc147
str_pad146:
  %t1185 = getelementptr i8, ptr %t12, i32 %t1179
  store i8 32, ptr %t1185
  br label %str_loop_inc147
str_loop_inc147:
  %t1186 = add i32 %t1179, 1
  store i32 %t1186, ptr %t1178
  br label %str_loop_cond143
str_loop_end148:
  %t1187 = sext i32 25 to i64
  %t1188 = sext i32 30 to i64
  %t1189 = sext i32 1 to i64
  %t1190 = sub i64 %t1187, %t1189
  %t1191 = getelementptr i8, ptr %t13, i64 %t1190
  %t1192 = sub i64 %t1188, %t1187
  %t1193 = sext i32 1 to i64
  %t1194 = add i64 %t1192, %t1193
  %t1195 = sext i32 30 to i64
  %t1196 = sext i32 25 to i64
  %t1197 = sub i64 %t1195, %t1196
  %t1198 = sext i32 1 to i64
  %t1199 = add i64 %t1197, %t1198
  %t1200 = sext i32 12 to i64
  call void @sn511_(ptr %t1191, ptr %t11, i64 %t1199, i64 %t1200)
  br label %bb197
bb197:
  store i32 0, ptr %t25
  %t1201 = alloca i8, i32 30
  %t1202 = getelementptr i8, ptr %t1201, i32 0
  store i8 67, ptr %t1202
  %t1203 = getelementptr i8, ptr %t1201, i32 1
  store i8 79, ptr %t1203
  %t1204 = getelementptr i8, ptr %t1201, i32 2
  store i8 76, ptr %t1204
  %t1205 = getelementptr i8, ptr %t1201, i32 3
  store i8 79, ptr %t1205
  %t1206 = getelementptr i8, ptr %t1201, i32 4
  store i8 82, ptr %t1206
  %t1207 = getelementptr i8, ptr %t1201, i32 5
  store i8 61, ptr %t1207
  %t1208 = getelementptr i8, ptr %t1201, i32 6
  store i8 86, ptr %t1208
  %t1209 = getelementptr i8, ptr %t1201, i32 7
  store i8 73, ptr %t1209
  %t1210 = getelementptr i8, ptr %t1201, i32 8
  store i8 79, ptr %t1210
  %t1211 = getelementptr i8, ptr %t1201, i32 9
  store i8 76, ptr %t1211
  %t1212 = getelementptr i8, ptr %t1201, i32 10
  store i8 69, ptr %t1212
  %t1213 = getelementptr i8, ptr %t1201, i32 11
  store i8 84, ptr %t1213
  %t1214 = getelementptr i8, ptr %t1201, i32 12
  store i8 32, ptr %t1214
  %t1215 = getelementptr i8, ptr %t1201, i32 13
  store i8 32, ptr %t1215
  %t1216 = getelementptr i8, ptr %t1201, i32 14
  store i8 32, ptr %t1216
  %t1217 = getelementptr i8, ptr %t1201, i32 15
  store i8 32, ptr %t1217
  %t1218 = getelementptr i8, ptr %t1201, i32 16
  store i8 32, ptr %t1218
  %t1219 = getelementptr i8, ptr %t1201, i32 17
  store i8 32, ptr %t1219
  %t1220 = getelementptr i8, ptr %t1201, i32 18
  store i8 32, ptr %t1220
  %t1221 = getelementptr i8, ptr %t1201, i32 19
  store i8 32, ptr %t1221
  %t1222 = getelementptr i8, ptr %t1201, i32 20
  store i8 32, ptr %t1222
  %t1223 = getelementptr i8, ptr %t1201, i32 21
  store i8 32, ptr %t1223
  %t1224 = getelementptr i8, ptr %t1201, i32 22
  store i8 32, ptr %t1224
  %t1225 = getelementptr i8, ptr %t1201, i32 23
  store i8 32, ptr %t1225
  %t1226 = getelementptr i8, ptr %t1201, i32 24
  store i8 32, ptr %t1226
  %t1227 = getelementptr i8, ptr %t1201, i32 25
  store i8 32, ptr %t1227
  %t1228 = getelementptr i8, ptr %t1201, i32 26
  store i8 32, ptr %t1228
  %t1229 = getelementptr i8, ptr %t1201, i32 27
  store i8 32, ptr %t1229
  %t1230 = getelementptr i8, ptr %t1201, i32 28
  store i8 32, ptr %t1230
  %t1231 = getelementptr i8, ptr %t1201, i32 29
  store i8 32, ptr %t1231
  %t1232 = call i32 @col6forge_char_compare(ptr %t11, i32 12, ptr %t1201, i32 30)
  %t1233 = icmp eq i32 %t1232, 0
  br i1 %t1233, label %if_then149, label %L40140
if_then149:
  store i32 1, ptr %t25
  br label %L40140
L40140:
  %t1234 = load i32, ptr %t25
  %t1235 = sub i32 %t1234, 1
  %t1236 = icmp slt i32 %t1235, 0
  br i1 %t1236, label %L20140, label %arith_if_zero150
arith_if_zero150:
  %t1237 = icmp eq i32 %t1235, 0
  br i1 %t1237, label %L10140, label %L20140
L10140:
  %t1238 = load i32, ptr %t15
  %t1239 = add i32 %t1238, 1
  store i32 %t1239, ptr %t15
  br label %bb201
bb201:
  %t1240 = load i32, ptr %t23
  %t1241 = load i32, ptr %t24
  %t1242 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t1243 = alloca i32, i32 1
  %t1244 = getelementptr i32, ptr %t1243, i32 0
  store i32 %t1241, ptr %t1244
  %t1245 = alloca ptr, i32 1
  %t1246 = getelementptr ptr, ptr %t1245, i32 0
  store ptr %t1244, ptr %t1246
  %t1247 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1240, ptr %t1242, ptr %t1245, ptr %t1247, i32 1, i32 0)
  br label %bb202
bb202:
  br label %L141
L20140:
  %t1248 = load i32, ptr %t16
  %t1249 = add i32 %t1248, 1
  store i32 %t1249, ptr %t16
  br label %bb204
bb204:
  %t1250 = load i32, ptr %t23
  %t1251 = load i32, ptr %t24
  %t1252 = getelementptr [85 x i8], ptr @str17, i32 0, i32 0
  %t1253 = alloca i32, i32 5
  %t1254 = getelementptr i32, ptr %t1253, i32 0
  store i32 %t1251, ptr %t1254
  %t1255 = getelementptr i32, ptr %t1253, i32 1
  store i32 21, ptr %t1255
  %t1256 = getelementptr i32, ptr %t1253, i32 2
  store i32 12, ptr %t1256
  %t1257 = getelementptr i32, ptr %t1253, i32 3
  store i32 21, ptr %t1257
  %t1258 = getelementptr i32, ptr %t1253, i32 4
  store i32 12, ptr %t1258
  %t1259 = alloca ptr, i32 7
  %t1260 = getelementptr ptr, ptr %t1259, i32 0
  store ptr %t1254, ptr %t1260
  %t1261 = getelementptr ptr, ptr %t1259, i32 1
  store ptr %t1255, ptr %t1261
  %t1262 = getelementptr ptr, ptr %t1259, i32 2
  store ptr %t1256, ptr %t1262
  %t1263 = getelementptr ptr, ptr %t1259, i32 3
  store ptr %t11, ptr %t1263
  %t1264 = getelementptr ptr, ptr %t1259, i32 4
  store ptr %t1257, ptr %t1264
  %t1265 = getelementptr ptr, ptr %t1259, i32 5
  store ptr %t1258, ptr %t1265
  %t1266 = getelementptr ptr, ptr %t1259, i32 6
  store ptr %t12, ptr %t1266
  %t1267 = getelementptr [8 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1250, ptr %t1252, ptr %t1259, ptr %t1267, i32 7, i32 0)
  br label %L141
L141:
  br label %bb206
bb206:
  store i32 15, ptr %t24
  %t1268 = alloca i8
  %t1269 = getelementptr i8, ptr %t1268, i32 0
  store i8 32, ptr %t1269
  %t1270 = alloca i32
  store i32 0, ptr %t1270
  br label %str_loop_cond151
str_loop_cond151:
  %t1271 = load i32, ptr %t1270
  %t1272 = icmp slt i32 %t1271, 12
  br i1 %t1272, label %str_loop_body152, label %str_loop_end156
str_loop_body152:
  %t1273 = icmp slt i32 %t1271, 1
  br i1 %t1273, label %str_copy153, label %str_pad154
str_copy153:
  %t1274 = getelementptr i8, ptr %t1268, i32 %t1271
  %t1275 = load i8, ptr %t1274
  %t1276 = getelementptr i8, ptr %t11, i32 %t1271
  store i8 %t1275, ptr %t1276
  br label %str_loop_inc155
str_pad154:
  %t1277 = getelementptr i8, ptr %t11, i32 %t1271
  store i8 32, ptr %t1277
  br label %str_loop_inc155
str_loop_inc155:
  %t1278 = add i32 %t1271, 1
  store i32 %t1278, ptr %t1270
  br label %str_loop_cond151
str_loop_end156:
  %t1279 = alloca i8, i32 30
  %t1280 = getelementptr i8, ptr %t1279, i32 0
  store i8 82, ptr %t1280
  %t1281 = getelementptr i8, ptr %t1279, i32 1
  store i8 83, ptr %t1281
  %t1282 = getelementptr i8, ptr %t1279, i32 2
  store i8 84, ptr %t1282
  %t1283 = getelementptr i8, ptr %t1279, i32 3
  store i8 45, ptr %t1283
  %t1284 = getelementptr i8, ptr %t1279, i32 4
  store i8 65, ptr %t1284
  %t1285 = getelementptr i8, ptr %t1279, i32 5
  store i8 73, ptr %t1285
  %t1286 = getelementptr i8, ptr %t1279, i32 6
  store i8 68, ptr %t1286
  %t1287 = getelementptr i8, ptr %t1279, i32 7
  store i8 58, ptr %t1287
  %t1288 = getelementptr i8, ptr %t1279, i32 8
  store i8 32, ptr %t1288
  %t1289 = getelementptr i8, ptr %t1279, i32 9
  store i8 32, ptr %t1289
  %t1290 = getelementptr i8, ptr %t1279, i32 10
  store i8 32, ptr %t1290
  %t1291 = getelementptr i8, ptr %t1279, i32 11
  store i8 32, ptr %t1291
  %t1292 = getelementptr i8, ptr %t1279, i32 12
  store i8 32, ptr %t1292
  %t1293 = getelementptr i8, ptr %t1279, i32 13
  store i8 32, ptr %t1293
  %t1294 = getelementptr i8, ptr %t1279, i32 14
  store i8 32, ptr %t1294
  %t1295 = getelementptr i8, ptr %t1279, i32 15
  store i8 32, ptr %t1295
  %t1296 = getelementptr i8, ptr %t1279, i32 16
  store i8 32, ptr %t1296
  %t1297 = getelementptr i8, ptr %t1279, i32 17
  store i8 32, ptr %t1297
  %t1298 = getelementptr i8, ptr %t1279, i32 18
  store i8 32, ptr %t1298
  %t1299 = getelementptr i8, ptr %t1279, i32 19
  store i8 32, ptr %t1299
  %t1300 = getelementptr i8, ptr %t1279, i32 20
  store i8 32, ptr %t1300
  %t1301 = getelementptr i8, ptr %t1279, i32 21
  store i8 32, ptr %t1301
  %t1302 = getelementptr i8, ptr %t1279, i32 22
  store i8 32, ptr %t1302
  %t1303 = getelementptr i8, ptr %t1279, i32 23
  store i8 32, ptr %t1303
  %t1304 = getelementptr i8, ptr %t1279, i32 24
  store i8 32, ptr %t1304
  %t1305 = getelementptr i8, ptr %t1279, i32 25
  store i8 32, ptr %t1305
  %t1306 = getelementptr i8, ptr %t1279, i32 26
  store i8 32, ptr %t1306
  %t1307 = getelementptr i8, ptr %t1279, i32 27
  store i8 32, ptr %t1307
  %t1308 = getelementptr i8, ptr %t1279, i32 28
  store i8 32, ptr %t1308
  %t1309 = getelementptr i8, ptr %t1279, i32 29
  store i8 32, ptr %t1309
  %t1310 = alloca i32
  store i32 0, ptr %t1310
  br label %str_loop_cond157
str_loop_cond157:
  %t1311 = load i32, ptr %t1310
  %t1312 = icmp slt i32 %t1311, 12
  br i1 %t1312, label %str_loop_body158, label %str_loop_end162
str_loop_body158:
  %t1313 = icmp slt i32 %t1311, 30
  br i1 %t1313, label %str_copy159, label %str_pad160
str_copy159:
  %t1314 = getelementptr i8, ptr %t1279, i32 %t1311
  %t1315 = load i8, ptr %t1314
  %t1316 = getelementptr i8, ptr %t12, i32 %t1311
  store i8 %t1315, ptr %t1316
  br label %str_loop_inc161
str_pad160:
  %t1317 = getelementptr i8, ptr %t12, i32 %t1311
  store i8 32, ptr %t1317
  br label %str_loop_inc161
str_loop_inc161:
  %t1318 = add i32 %t1311, 1
  store i32 %t1318, ptr %t1310
  br label %str_loop_cond157
str_loop_end162:
  %t1319 = sext i32 1 to i64
  %t1320 = sub i64 %t1319, 1
  %t1321 = mul i64 %t1320, 1
  %t1322 = add i64 0, %t1321
  %t1323 = mul i64 %t1322, 10
  %t1324 = getelementptr i8, ptr %t14, i64 %t1323
  %t1325 = sext i32 3 to i64
  %t1326 = sext i32 10 to i64
  %t1327 = sext i32 1 to i64
  %t1328 = sub i64 %t1325, %t1327
  %t1329 = getelementptr i8, ptr %t1324, i64 %t1328
  %t1330 = sub i64 %t1326, %t1325
  %t1331 = sext i32 1 to i64
  %t1332 = add i64 %t1330, %t1331
  %t1333 = sext i32 10 to i64
  %t1334 = sext i32 3 to i64
  %t1335 = sub i64 %t1333, %t1334
  %t1336 = sext i32 1 to i64
  %t1337 = add i64 %t1335, %t1336
  %t1338 = sext i32 12 to i64
  call void @sn512_(ptr %t1329, ptr %t11, i64 %t1337, i64 %t1338)
  br label %bb210
bb210:
  store i32 0, ptr %t25
  %t1339 = alloca i8, i32 30
  %t1340 = getelementptr i8, ptr %t1339, i32 0
  store i8 82, ptr %t1340
  %t1341 = getelementptr i8, ptr %t1339, i32 1
  store i8 83, ptr %t1341
  %t1342 = getelementptr i8, ptr %t1339, i32 2
  store i8 84, ptr %t1342
  %t1343 = getelementptr i8, ptr %t1339, i32 3
  store i8 45, ptr %t1343
  %t1344 = getelementptr i8, ptr %t1339, i32 4
  store i8 65, ptr %t1344
  %t1345 = getelementptr i8, ptr %t1339, i32 5
  store i8 73, ptr %t1345
  %t1346 = getelementptr i8, ptr %t1339, i32 6
  store i8 68, ptr %t1346
  %t1347 = getelementptr i8, ptr %t1339, i32 7
  store i8 58, ptr %t1347
  %t1348 = getelementptr i8, ptr %t1339, i32 8
  store i8 32, ptr %t1348
  %t1349 = getelementptr i8, ptr %t1339, i32 9
  store i8 32, ptr %t1349
  %t1350 = getelementptr i8, ptr %t1339, i32 10
  store i8 32, ptr %t1350
  %t1351 = getelementptr i8, ptr %t1339, i32 11
  store i8 32, ptr %t1351
  %t1352 = getelementptr i8, ptr %t1339, i32 12
  store i8 32, ptr %t1352
  %t1353 = getelementptr i8, ptr %t1339, i32 13
  store i8 32, ptr %t1353
  %t1354 = getelementptr i8, ptr %t1339, i32 14
  store i8 32, ptr %t1354
  %t1355 = getelementptr i8, ptr %t1339, i32 15
  store i8 32, ptr %t1355
  %t1356 = getelementptr i8, ptr %t1339, i32 16
  store i8 32, ptr %t1356
  %t1357 = getelementptr i8, ptr %t1339, i32 17
  store i8 32, ptr %t1357
  %t1358 = getelementptr i8, ptr %t1339, i32 18
  store i8 32, ptr %t1358
  %t1359 = getelementptr i8, ptr %t1339, i32 19
  store i8 32, ptr %t1359
  %t1360 = getelementptr i8, ptr %t1339, i32 20
  store i8 32, ptr %t1360
  %t1361 = getelementptr i8, ptr %t1339, i32 21
  store i8 32, ptr %t1361
  %t1362 = getelementptr i8, ptr %t1339, i32 22
  store i8 32, ptr %t1362
  %t1363 = getelementptr i8, ptr %t1339, i32 23
  store i8 32, ptr %t1363
  %t1364 = getelementptr i8, ptr %t1339, i32 24
  store i8 32, ptr %t1364
  %t1365 = getelementptr i8, ptr %t1339, i32 25
  store i8 32, ptr %t1365
  %t1366 = getelementptr i8, ptr %t1339, i32 26
  store i8 32, ptr %t1366
  %t1367 = getelementptr i8, ptr %t1339, i32 27
  store i8 32, ptr %t1367
  %t1368 = getelementptr i8, ptr %t1339, i32 28
  store i8 32, ptr %t1368
  %t1369 = getelementptr i8, ptr %t1339, i32 29
  store i8 32, ptr %t1369
  %t1370 = call i32 @col6forge_char_compare(ptr %t11, i32 12, ptr %t1339, i32 30)
  %t1371 = icmp eq i32 %t1370, 0
  br i1 %t1371, label %if_then163, label %L40150
if_then163:
  store i32 1, ptr %t25
  br label %L40150
L40150:
  %t1372 = load i32, ptr %t25
  %t1373 = sub i32 %t1372, 1
  %t1374 = icmp slt i32 %t1373, 0
  br i1 %t1374, label %L20150, label %arith_if_zero164
arith_if_zero164:
  %t1375 = icmp eq i32 %t1373, 0
  br i1 %t1375, label %L10150, label %L20150
L10150:
  %t1376 = load i32, ptr %t15
  %t1377 = add i32 %t1376, 1
  store i32 %t1377, ptr %t15
  br label %bb214
bb214:
  %t1378 = load i32, ptr %t23
  %t1379 = load i32, ptr %t24
  %t1380 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t1381 = alloca i32, i32 1
  %t1382 = getelementptr i32, ptr %t1381, i32 0
  store i32 %t1379, ptr %t1382
  %t1383 = alloca ptr, i32 1
  %t1384 = getelementptr ptr, ptr %t1383, i32 0
  store ptr %t1382, ptr %t1384
  %t1385 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1378, ptr %t1380, ptr %t1383, ptr %t1385, i32 1, i32 0)
  br label %bb215
bb215:
  br label %L151
L20150:
  %t1386 = load i32, ptr %t16
  %t1387 = add i32 %t1386, 1
  store i32 %t1387, ptr %t16
  br label %bb217
bb217:
  %t1388 = load i32, ptr %t23
  %t1389 = load i32, ptr %t24
  %t1390 = getelementptr [85 x i8], ptr @str17, i32 0, i32 0
  %t1391 = alloca i32, i32 5
  %t1392 = getelementptr i32, ptr %t1391, i32 0
  store i32 %t1389, ptr %t1392
  %t1393 = getelementptr i32, ptr %t1391, i32 1
  store i32 21, ptr %t1393
  %t1394 = getelementptr i32, ptr %t1391, i32 2
  store i32 12, ptr %t1394
  %t1395 = getelementptr i32, ptr %t1391, i32 3
  store i32 21, ptr %t1395
  %t1396 = getelementptr i32, ptr %t1391, i32 4
  store i32 12, ptr %t1396
  %t1397 = alloca ptr, i32 7
  %t1398 = getelementptr ptr, ptr %t1397, i32 0
  store ptr %t1392, ptr %t1398
  %t1399 = getelementptr ptr, ptr %t1397, i32 1
  store ptr %t1393, ptr %t1399
  %t1400 = getelementptr ptr, ptr %t1397, i32 2
  store ptr %t1394, ptr %t1400
  %t1401 = getelementptr ptr, ptr %t1397, i32 3
  store ptr %t11, ptr %t1401
  %t1402 = getelementptr ptr, ptr %t1397, i32 4
  store ptr %t1395, ptr %t1402
  %t1403 = getelementptr ptr, ptr %t1397, i32 5
  store ptr %t1396, ptr %t1403
  %t1404 = getelementptr ptr, ptr %t1397, i32 6
  store ptr %t12, ptr %t1404
  %t1405 = getelementptr [8 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1388, ptr %t1390, ptr %t1397, ptr %t1405, i32 7, i32 0)
  br label %L151
L151:
  br label %bb219
bb219:
  store i32 16, ptr %t24
  %t1406 = alloca i8
  %t1407 = getelementptr i8, ptr %t1406, i32 0
  store i8 32, ptr %t1407
  %t1408 = alloca i32
  store i32 0, ptr %t1408
  br label %str_loop_cond165
str_loop_cond165:
  %t1409 = load i32, ptr %t1408
  %t1410 = icmp slt i32 %t1409, 12
  br i1 %t1410, label %str_loop_body166, label %str_loop_end170
str_loop_body166:
  %t1411 = icmp slt i32 %t1409, 1
  br i1 %t1411, label %str_copy167, label %str_pad168
str_copy167:
  %t1412 = getelementptr i8, ptr %t1406, i32 %t1409
  %t1413 = load i8, ptr %t1412
  %t1414 = getelementptr i8, ptr %t11, i32 %t1409
  store i8 %t1413, ptr %t1414
  br label %str_loop_inc169
str_pad168:
  %t1415 = getelementptr i8, ptr %t11, i32 %t1409
  store i8 32, ptr %t1415
  br label %str_loop_inc169
str_loop_inc169:
  %t1416 = add i32 %t1409, 1
  store i32 %t1416, ptr %t1408
  br label %str_loop_cond165
str_loop_end170:
  %t1417 = alloca i8, i32 30
  %t1418 = getelementptr i8, ptr %t1417, i32 0
  store i8 73, ptr %t1418
  %t1419 = getelementptr i8, ptr %t1417, i32 1
  store i8 70, ptr %t1419
  %t1420 = getelementptr i8, ptr %t1417, i32 2
  store i8 84, ptr %t1420
  %t1421 = getelementptr i8, ptr %t1417, i32 3
  store i8 72, ptr %t1421
  %t1422 = getelementptr i8, ptr %t1417, i32 4
  store i8 82, ptr %t1422
  %t1423 = getelementptr i8, ptr %t1417, i32 5
  store i8 79, ptr %t1423
  %t1424 = getelementptr i8, ptr %t1417, i32 6
  store i8 85, ptr %t1424
  %t1425 = getelementptr i8, ptr %t1417, i32 7
  store i8 78, ptr %t1425
  %t1426 = getelementptr i8, ptr %t1417, i32 8
  store i8 32, ptr %t1426
  %t1427 = getelementptr i8, ptr %t1417, i32 9
  store i8 32, ptr %t1427
  %t1428 = getelementptr i8, ptr %t1417, i32 10
  store i8 32, ptr %t1428
  %t1429 = getelementptr i8, ptr %t1417, i32 11
  store i8 32, ptr %t1429
  %t1430 = getelementptr i8, ptr %t1417, i32 12
  store i8 32, ptr %t1430
  %t1431 = getelementptr i8, ptr %t1417, i32 13
  store i8 32, ptr %t1431
  %t1432 = getelementptr i8, ptr %t1417, i32 14
  store i8 32, ptr %t1432
  %t1433 = getelementptr i8, ptr %t1417, i32 15
  store i8 32, ptr %t1433
  %t1434 = getelementptr i8, ptr %t1417, i32 16
  store i8 32, ptr %t1434
  %t1435 = getelementptr i8, ptr %t1417, i32 17
  store i8 32, ptr %t1435
  %t1436 = getelementptr i8, ptr %t1417, i32 18
  store i8 32, ptr %t1436
  %t1437 = getelementptr i8, ptr %t1417, i32 19
  store i8 32, ptr %t1437
  %t1438 = getelementptr i8, ptr %t1417, i32 20
  store i8 32, ptr %t1438
  %t1439 = getelementptr i8, ptr %t1417, i32 21
  store i8 32, ptr %t1439
  %t1440 = getelementptr i8, ptr %t1417, i32 22
  store i8 32, ptr %t1440
  %t1441 = getelementptr i8, ptr %t1417, i32 23
  store i8 32, ptr %t1441
  %t1442 = getelementptr i8, ptr %t1417, i32 24
  store i8 32, ptr %t1442
  %t1443 = getelementptr i8, ptr %t1417, i32 25
  store i8 32, ptr %t1443
  %t1444 = getelementptr i8, ptr %t1417, i32 26
  store i8 32, ptr %t1444
  %t1445 = getelementptr i8, ptr %t1417, i32 27
  store i8 32, ptr %t1445
  %t1446 = getelementptr i8, ptr %t1417, i32 28
  store i8 32, ptr %t1446
  %t1447 = getelementptr i8, ptr %t1417, i32 29
  store i8 32, ptr %t1447
  %t1448 = alloca i32
  store i32 0, ptr %t1448
  br label %str_loop_cond171
str_loop_cond171:
  %t1449 = load i32, ptr %t1448
  %t1450 = icmp slt i32 %t1449, 12
  br i1 %t1450, label %str_loop_body172, label %str_loop_end176
str_loop_body172:
  %t1451 = icmp slt i32 %t1449, 30
  br i1 %t1451, label %str_copy173, label %str_pad174
str_copy173:
  %t1452 = getelementptr i8, ptr %t1417, i32 %t1449
  %t1453 = load i8, ptr %t1452
  %t1454 = getelementptr i8, ptr %t12, i32 %t1449
  store i8 %t1453, ptr %t1454
  br label %str_loop_inc175
str_pad174:
  %t1455 = getelementptr i8, ptr %t12, i32 %t1449
  store i8 32, ptr %t1455
  br label %str_loop_inc175
str_loop_inc175:
  %t1456 = add i32 %t1449, 1
  store i32 %t1456, ptr %t1448
  br label %str_loop_cond171
str_loop_end176:
  %t1457 = sext i32 5 to i64
  %t1458 = sub i64 %t1457, 1
  %t1459 = mul i64 %t1458, 1
  %t1460 = add i64 0, %t1459
  %t1461 = mul i64 %t1460, 10
  %t1462 = getelementptr i8, ptr %t14, i64 %t1461
  %t1463 = sext i32 2 to i64
  %t1464 = sext i32 9 to i64
  %t1465 = sext i32 1 to i64
  %t1466 = sub i64 %t1463, %t1465
  %t1467 = getelementptr i8, ptr %t1462, i64 %t1466
  %t1468 = sub i64 %t1464, %t1463
  %t1469 = sext i32 1 to i64
  %t1470 = add i64 %t1468, %t1469
  %t1471 = sext i32 9 to i64
  %t1472 = sext i32 2 to i64
  %t1473 = sub i64 %t1471, %t1472
  %t1474 = sext i32 1 to i64
  %t1475 = add i64 %t1473, %t1474
  %t1476 = sext i32 12 to i64
  call void @sn512_(ptr %t1467, ptr %t11, i64 %t1475, i64 %t1476)
  br label %bb223
bb223:
  store i32 0, ptr %t25
  %t1477 = alloca i8, i32 30
  %t1478 = getelementptr i8, ptr %t1477, i32 0
  store i8 73, ptr %t1478
  %t1479 = getelementptr i8, ptr %t1477, i32 1
  store i8 70, ptr %t1479
  %t1480 = getelementptr i8, ptr %t1477, i32 2
  store i8 84, ptr %t1480
  %t1481 = getelementptr i8, ptr %t1477, i32 3
  store i8 72, ptr %t1481
  %t1482 = getelementptr i8, ptr %t1477, i32 4
  store i8 82, ptr %t1482
  %t1483 = getelementptr i8, ptr %t1477, i32 5
  store i8 79, ptr %t1483
  %t1484 = getelementptr i8, ptr %t1477, i32 6
  store i8 85, ptr %t1484
  %t1485 = getelementptr i8, ptr %t1477, i32 7
  store i8 78, ptr %t1485
  %t1486 = getelementptr i8, ptr %t1477, i32 8
  store i8 32, ptr %t1486
  %t1487 = getelementptr i8, ptr %t1477, i32 9
  store i8 32, ptr %t1487
  %t1488 = getelementptr i8, ptr %t1477, i32 10
  store i8 32, ptr %t1488
  %t1489 = getelementptr i8, ptr %t1477, i32 11
  store i8 32, ptr %t1489
  %t1490 = getelementptr i8, ptr %t1477, i32 12
  store i8 32, ptr %t1490
  %t1491 = getelementptr i8, ptr %t1477, i32 13
  store i8 32, ptr %t1491
  %t1492 = getelementptr i8, ptr %t1477, i32 14
  store i8 32, ptr %t1492
  %t1493 = getelementptr i8, ptr %t1477, i32 15
  store i8 32, ptr %t1493
  %t1494 = getelementptr i8, ptr %t1477, i32 16
  store i8 32, ptr %t1494
  %t1495 = getelementptr i8, ptr %t1477, i32 17
  store i8 32, ptr %t1495
  %t1496 = getelementptr i8, ptr %t1477, i32 18
  store i8 32, ptr %t1496
  %t1497 = getelementptr i8, ptr %t1477, i32 19
  store i8 32, ptr %t1497
  %t1498 = getelementptr i8, ptr %t1477, i32 20
  store i8 32, ptr %t1498
  %t1499 = getelementptr i8, ptr %t1477, i32 21
  store i8 32, ptr %t1499
  %t1500 = getelementptr i8, ptr %t1477, i32 22
  store i8 32, ptr %t1500
  %t1501 = getelementptr i8, ptr %t1477, i32 23
  store i8 32, ptr %t1501
  %t1502 = getelementptr i8, ptr %t1477, i32 24
  store i8 32, ptr %t1502
  %t1503 = getelementptr i8, ptr %t1477, i32 25
  store i8 32, ptr %t1503
  %t1504 = getelementptr i8, ptr %t1477, i32 26
  store i8 32, ptr %t1504
  %t1505 = getelementptr i8, ptr %t1477, i32 27
  store i8 32, ptr %t1505
  %t1506 = getelementptr i8, ptr %t1477, i32 28
  store i8 32, ptr %t1506
  %t1507 = getelementptr i8, ptr %t1477, i32 29
  store i8 32, ptr %t1507
  %t1508 = call i32 @col6forge_char_compare(ptr %t11, i32 12, ptr %t1477, i32 30)
  %t1509 = icmp eq i32 %t1508, 0
  br i1 %t1509, label %if_then177, label %L40160
if_then177:
  store i32 1, ptr %t25
  br label %L40160
L40160:
  %t1510 = load i32, ptr %t25
  %t1511 = sub i32 %t1510, 1
  %t1512 = icmp slt i32 %t1511, 0
  br i1 %t1512, label %L20160, label %arith_if_zero178
arith_if_zero178:
  %t1513 = icmp eq i32 %t1511, 0
  br i1 %t1513, label %L10160, label %L20160
L10160:
  %t1514 = load i32, ptr %t15
  %t1515 = add i32 %t1514, 1
  store i32 %t1515, ptr %t15
  br label %bb227
bb227:
  %t1516 = load i32, ptr %t23
  %t1517 = load i32, ptr %t24
  %t1518 = getelementptr [19 x i8], ptr @str12, i32 0, i32 0
  %t1519 = alloca i32, i32 1
  %t1520 = getelementptr i32, ptr %t1519, i32 0
  store i32 %t1517, ptr %t1520
  %t1521 = alloca ptr, i32 1
  %t1522 = getelementptr ptr, ptr %t1521, i32 0
  store ptr %t1520, ptr %t1522
  %t1523 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1516, ptr %t1518, ptr %t1521, ptr %t1523, i32 1, i32 0)
  br label %bb228
bb228:
  br label %L161
L20160:
  %t1524 = load i32, ptr %t16
  %t1525 = add i32 %t1524, 1
  store i32 %t1525, ptr %t16
  br label %bb230
bb230:
  %t1526 = load i32, ptr %t23
  %t1527 = load i32, ptr %t24
  %t1528 = getelementptr [85 x i8], ptr @str17, i32 0, i32 0
  %t1529 = alloca i32, i32 5
  %t1530 = getelementptr i32, ptr %t1529, i32 0
  store i32 %t1527, ptr %t1530
  %t1531 = getelementptr i32, ptr %t1529, i32 1
  store i32 21, ptr %t1531
  %t1532 = getelementptr i32, ptr %t1529, i32 2
  store i32 12, ptr %t1532
  %t1533 = getelementptr i32, ptr %t1529, i32 3
  store i32 21, ptr %t1533
  %t1534 = getelementptr i32, ptr %t1529, i32 4
  store i32 12, ptr %t1534
  %t1535 = alloca ptr, i32 7
  %t1536 = getelementptr ptr, ptr %t1535, i32 0
  store ptr %t1530, ptr %t1536
  %t1537 = getelementptr ptr, ptr %t1535, i32 1
  store ptr %t1531, ptr %t1537
  %t1538 = getelementptr ptr, ptr %t1535, i32 2
  store ptr %t1532, ptr %t1538
  %t1539 = getelementptr ptr, ptr %t1535, i32 3
  store ptr %t11, ptr %t1539
  %t1540 = getelementptr ptr, ptr %t1535, i32 4
  store ptr %t1533, ptr %t1540
  %t1541 = getelementptr ptr, ptr %t1535, i32 5
  store ptr %t1534, ptr %t1541
  %t1542 = getelementptr ptr, ptr %t1535, i32 6
  store ptr %t12, ptr %t1542
  %t1543 = getelementptr [8 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1526, ptr %t1528, ptr %t1535, ptr %t1543, i32 7, i32 0)
  br label %L161
L161:
  br label %bb232
bb232:
  %t1544 = load i32, ptr %t15
  %t1545 = load i32, ptr %t16
  %t1546 = add i32 %t1544, %t1545
  %t1547 = load i32, ptr %t17
  %t1548 = add i32 %t1546, %t1547
  %t1549 = load i32, ptr %t18
  %t1550 = add i32 %t1548, %t1549
  store i32 %t1550, ptr %t20
  %t1551 = load i32, ptr %t23
  %t1552 = getelementptr [3 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1551, ptr %t1552, ptr null, ptr null, i32 0, i32 0)
  br label %bb234
bb234:
  %t1553 = load i32, ptr %t23
  %t1554 = getelementptr [82 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1553, ptr %t1554, ptr null, ptr null, i32 0, i32 0)
  br label %bb235
bb235:
  %t1555 = load i32, ptr %t23
  %t1556 = getelementptr [3 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1555, ptr %t1556, ptr null, ptr null, i32 0, i32 0)
  br label %bb236
bb236:
  %t1557 = load i32, ptr %t23
  %t1558 = load i32, ptr %t15
  %t1559 = getelementptr [40 x i8], ptr @str19, i32 0, i32 0
  %t1560 = alloca i32, i32 1
  %t1561 = getelementptr i32, ptr %t1560, i32 0
  store i32 %t1558, ptr %t1561
  %t1562 = alloca ptr, i32 1
  %t1563 = getelementptr ptr, ptr %t1562, i32 0
  store ptr %t1561, ptr %t1563
  %t1564 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1557, ptr %t1559, ptr %t1562, ptr %t1564, i32 1, i32 0)
  br label %bb237
bb237:
  %t1565 = load i32, ptr %t23
  %t1566 = load i32, ptr %t16
  %t1567 = getelementptr [40 x i8], ptr @str20, i32 0, i32 0
  %t1568 = alloca i32, i32 1
  %t1569 = getelementptr i32, ptr %t1568, i32 0
  store i32 %t1566, ptr %t1569
  %t1570 = alloca ptr, i32 1
  %t1571 = getelementptr ptr, ptr %t1570, i32 0
  store ptr %t1569, ptr %t1571
  %t1572 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1565, ptr %t1567, ptr %t1570, ptr %t1572, i32 1, i32 0)
  br label %bb238
bb238:
  %t1573 = load i32, ptr %t23
  %t1574 = load i32, ptr %t17
  %t1575 = getelementptr [41 x i8], ptr @str21, i32 0, i32 0
  %t1576 = alloca i32, i32 1
  %t1577 = getelementptr i32, ptr %t1576, i32 0
  store i32 %t1574, ptr %t1577
  %t1578 = alloca ptr, i32 1
  %t1579 = getelementptr ptr, ptr %t1578, i32 0
  store ptr %t1577, ptr %t1579
  %t1580 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1573, ptr %t1575, ptr %t1578, ptr %t1580, i32 1, i32 0)
  br label %bb239
bb239:
  %t1581 = load i32, ptr %t23
  %t1582 = load i32, ptr %t18
  %t1583 = getelementptr [52 x i8], ptr @str22, i32 0, i32 0
  %t1584 = alloca i32, i32 1
  %t1585 = getelementptr i32, ptr %t1584, i32 0
  store i32 %t1582, ptr %t1585
  %t1586 = alloca ptr, i32 1
  %t1587 = getelementptr ptr, ptr %t1586, i32 0
  store ptr %t1585, ptr %t1587
  %t1588 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1581, ptr %t1583, ptr %t1586, ptr %t1588, i32 1, i32 0)
  br label %bb240
bb240:
  %t1589 = load i32, ptr %t23
  %t1590 = load i32, ptr %t20
  %t1591 = load i32, ptr %t20
  %t1592 = load i32, ptr %t19
  %t1593 = getelementptr [49 x i8], ptr @str23, i32 0, i32 0
  %t1594 = alloca i32, i32 2
  %t1595 = getelementptr i32, ptr %t1594, i32 0
  store i32 %t1591, ptr %t1595
  %t1596 = getelementptr i32, ptr %t1594, i32 1
  store i32 %t1592, ptr %t1596
  %t1597 = alloca ptr, i32 2
  %t1598 = getelementptr ptr, ptr %t1597, i32 0
  store ptr %t1595, ptr %t1598
  %t1599 = getelementptr ptr, ptr %t1597, i32 1
  store ptr %t1596, ptr %t1599
  %t1600 = getelementptr [3 x i8], ptr @str24, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1589, ptr %t1593, ptr %t1597, ptr %t1600, i32 2, i32 0)
  br label %bb241
bb241:
  %t1601 = load i32, ptr %t23
  %t1602 = getelementptr [49 x i8], ptr @str25, i32 0, i32 0
  %t1603 = alloca i32, i32 4
  %t1604 = getelementptr i32, ptr %t1603, i32 0
  store i32 5, ptr %t1604
  %t1605 = getelementptr i32, ptr %t1603, i32 1
  store i32 5, ptr %t1605
  %t1606 = getelementptr i32, ptr %t1603, i32 2
  store i32 5, ptr %t1606
  %t1607 = getelementptr i32, ptr %t1603, i32 3
  store i32 5, ptr %t1607
  %t1608 = alloca ptr, i32 6
  %t1609 = getelementptr ptr, ptr %t1608, i32 0
  store ptr %t1604, ptr %t1609
  %t1610 = getelementptr ptr, ptr %t1608, i32 1
  store ptr %t1605, ptr %t1610
  %t1611 = getelementptr ptr, ptr %t1608, i32 2
  store ptr %t3, ptr %t1611
  %t1612 = getelementptr ptr, ptr %t1608, i32 3
  store ptr %t1606, ptr %t1612
  %t1613 = getelementptr ptr, ptr %t1608, i32 4
  store ptr %t1607, ptr %t1613
  %t1614 = getelementptr ptr, ptr %t1608, i32 5
  store ptr %t3, ptr %t1614
  %t1615 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1601, ptr %t1602, ptr %t1608, ptr %t1615, i32 6, i32 0)
  br label %bb242
bb242:
  %t1616 = load i32, ptr %t23
  %t1617 = getelementptr [44 x i8], ptr @str26, i32 0, i32 0
  %t1618 = alloca i32, i32 8
  %t1619 = getelementptr i32, ptr %t1618, i32 0
  store i32 13, ptr %t1619
  %t1620 = getelementptr i32, ptr %t1618, i32 1
  store i32 13, ptr %t1620
  %t1621 = getelementptr i32, ptr %t1618, i32 2
  store i32 20, ptr %t1621
  %t1622 = getelementptr i32, ptr %t1618, i32 3
  store i32 20, ptr %t1622
  %t1623 = getelementptr i32, ptr %t1618, i32 4
  store i32 10, ptr %t1623
  %t1624 = getelementptr i32, ptr %t1618, i32 5
  store i32 10, ptr %t1624
  %t1625 = getelementptr i32, ptr %t1618, i32 6
  store i32 13, ptr %t1625
  %t1626 = getelementptr i32, ptr %t1618, i32 7
  store i32 13, ptr %t1626
  %t1627 = alloca ptr, i32 12
  %t1628 = getelementptr ptr, ptr %t1627, i32 0
  store ptr %t1619, ptr %t1628
  %t1629 = getelementptr ptr, ptr %t1627, i32 1
  store ptr %t1620, ptr %t1629
  %t1630 = getelementptr ptr, ptr %t1627, i32 2
  store ptr %t7, ptr %t1630
  %t1631 = getelementptr ptr, ptr %t1627, i32 3
  store ptr %t1621, ptr %t1631
  %t1632 = getelementptr ptr, ptr %t1627, i32 4
  store ptr %t1622, ptr %t1632
  %t1633 = getelementptr ptr, ptr %t1627, i32 5
  store ptr %t5, ptr %t1633
  %t1634 = getelementptr ptr, ptr %t1627, i32 6
  store ptr %t1623, ptr %t1634
  %t1635 = getelementptr ptr, ptr %t1627, i32 7
  store ptr %t1624, ptr %t1635
  %t1636 = getelementptr ptr, ptr %t1627, i32 8
  store ptr %t6, ptr %t1636
  %t1637 = getelementptr ptr, ptr %t1627, i32 9
  store ptr %t1625, ptr %t1637
  %t1638 = getelementptr ptr, ptr %t1627, i32 10
  store ptr %t1626, ptr %t1638
  %t1639 = getelementptr ptr, ptr %t1627, i32 11
  store ptr %t9, ptr %t1639
  %t1640 = getelementptr [13 x i8], ptr @str27, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1616, ptr %t1617, ptr %t1627, ptr %t1640, i32 12, i32 0)
  br label %bb243
bb243:
  %t1641 = load i32, ptr %t23
  %t1642 = getelementptr [79 x i8], ptr @str28, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1641, ptr %t1642, ptr null, ptr null, i32 0, i32 0)
  br label %L90001
L90001:
  br label %L90000
L90000:
  br label %L80000
L80000:
  br label %L80002
L80002:
  br label %L80004
L80004:
  br label %L80008
L80008:
  br label %L80010
L80010:
  br label %L80012
L80012:
  br label %L80018
L80018:
  br label %L80020
L80020:
  br label %L80022
L80022:
  br label %L80024
L80024:
  br label %L80026
L80026:
  br label %L80028
L80028:
  br label %L80030
L80030:
  br label %L80050
L80050:
  br label %L80031
L80031:
  br label %L80033
L80033:
  br label %L80035
L80035:
  br label %L80037
L80037:
  br label %L80039
L80039:
  br label %L80041
L80041:
  br label %L80043
L80043:
  br label %L80045
L80045:
  br label %L90002
L90002:
  br label %L90004
L90004:
  br label %L90006
L90006:
  br label %L90007
L90007:
  br label %L90008
L90008:
  br label %L90009
L90009:
  br label %L90010
L90010:
  br label %L90013
L90013:
  br label %L90014
L90014:
  br label %L90015
L90015:
  br label %L90016
L90016:
  br label %L90018
L90018:
  br label %L90019
L90019:
  br label %L90020
L90020:
  br label %L90022
L90022:
  br label %L90024
L90024:
  br label %L90026
L90026:
  br label %L90028
L90028:
  br label %bb286
bb286:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
exit:
  ret void
}
define void @sn510_(ptr %arg0, ptr %arg1) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = alloca i32
  %t5 = getelementptr i8, ptr @__BLNK__, i32 0
  %t6 = getelementptr i8, ptr @__BLNK__, i32 4
  %t7 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t8 = load i32, ptr %arg0
  store i32 %t8, ptr %t1
  br label %do_prelude0
do_prelude0:
  store i32 1, ptr %t2
  %t9 = icmp sle i32 1, 3
  %t10 = icmp ne i32 1, 0
  br i1 %t10, label %do_trip_range3, label %do_trip_zero_step4
do_trip_zero_step4:
  %t11 = getelementptr [6 x i8], ptr @str29, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t11, i32 491, i32 7)
  %t12 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t12)
  call void @llvm.trap()
  unreachable
do_trip_range3:
  br i1 %t9, label %do_trip_calc1, label %do_trip_empty2
do_trip_calc1:
  %t13 = sub i32 3, 1
  %t14 = add i32 %t13, 1
  %t15 = sdiv i32 %t14, 1
  %t16 = sext i32 %t15 to i64
  br label %do_trip_done5
do_trip_empty2:
  br label %do_trip_done5
do_trip_done5:
  %t17 = phi i64 [ %t16, %do_trip_calc1 ], [ 0, %do_trip_empty2 ]
  br label %do_test6
do_test6:
  %t18 = phi i64 [ 0, %do_trip_done5 ], [ %t19, %do_inc7 ]
  %t20 = icmp slt i64 %t18, %t17
  br i1 %t20, label %bb2, label %bb4
bb2:
  %t21 = load i32, ptr %t1
  %t22 = add i32 %t21, 1
  store i32 %t22, ptr %t1
  br label %L70010
L70010:
  br label %do_inc7
do_inc7:
  %t23 = load i32, ptr %t2
  %t24 = add i32 %t23, 1
  store i32 %t24, ptr %t2
  %t19 = add i64 %t18, 1
  br label %do_test6
bb4:
  %t25 = load i32, ptr %t1
  store i32 %t25, ptr %arg1
  ret void
L70020:
  %t26 = load i32, ptr %t3
  %t27 = load i32, ptr %t2
  %t28 = sext i32 %t27 to i64
  %t29 = sub i64 %t28, 1
  %t30 = mul i64 %t29, 1
  %t31 = add i64 0, %t30
  %t32 = load i32, ptr %t4
  %t33 = sext i32 %t32 to i64
  %t34 = sub i64 %t33, 1
  %t35 = sext i32 2 to i64
  %t36 = mul i64 1, %t35
  %t37 = mul i64 %t34, %t36
  %t38 = add i64 %t31, %t37
  %t39 = getelementptr i32, ptr %t0, i64 %t38
  %t40 = load i32, ptr %t39
  %t41 = add i32 %t26, %t40
  store i32 %t41, ptr %t3
  br label %bb7
bb7:
  ret void
exit:
  ret void
}
define void @en851_(ptr %arg0, ptr %arg1) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = getelementptr i8, ptr @__BLNK__, i32 0
  %t5 = getelementptr i8, ptr @__BLNK__, i32 4
  %t6 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t7 = load i32, ptr %arg0
  %t8 = mul i32 3, %t7
  %t9 = add i32 %t8, 7
  store i32 %t9, ptr %arg1
  ret void
L70020:
  %t10 = load i32, ptr %t1
  %t11 = load i32, ptr %t2
  %t12 = sext i32 %t11 to i64
  %t13 = sub i64 %t12, 1
  %t14 = mul i64 %t13, 1
  %t15 = add i64 0, %t14
  %t16 = load i32, ptr %t3
  %t17 = sext i32 %t16 to i64
  %t18 = sub i64 %t17, 1
  %t19 = sext i32 2 to i64
  %t20 = mul i64 1, %t19
  %t21 = mul i64 %t18, %t20
  %t22 = add i64 %t15, %t21
  %t23 = getelementptr i32, ptr %t0, i64 %t22
  %t24 = load i32, ptr %t23
  %t25 = add i32 %t10, %t24
  store i32 %t25, ptr %t1
  br label %bb3
bb3:
  ret void
exit:
  ret void
}
define void @en852_(ptr %arg0) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = getelementptr i8, ptr @__BLNK__, i32 0
  %t5 = getelementptr i8, ptr @__BLNK__, i32 4
  %t6 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t7 = load i32, ptr %arg0
  %t8 = add i32 %t7, 100
  store i32 %t8, ptr %arg0
  ret void
L70020:
  %t9 = load i32, ptr %t1
  %t10 = load i32, ptr %t2
  %t11 = sext i32 %t10 to i64
  %t12 = sub i64 %t11, 1
  %t13 = mul i64 %t12, 1
  %t14 = add i64 0, %t13
  %t15 = load i32, ptr %t3
  %t16 = sext i32 %t15 to i64
  %t17 = sub i64 %t16, 1
  %t18 = sext i32 2 to i64
  %t19 = mul i64 1, %t18
  %t20 = mul i64 %t17, %t19
  %t21 = add i64 %t14, %t20
  %t22 = getelementptr i32, ptr %t0, i64 %t21
  %t23 = load i32, ptr %t22
  %t24 = add i32 %t9, %t23
  store i32 %t24, ptr %t1
  br label %bb3
bb3:
  ret void
exit:
  ret void
}
define void @en853_(ptr %arg0, ptr %arg1) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = getelementptr i8, ptr @__BLNK__, i32 0
  %t5 = getelementptr i8, ptr @__BLNK__, i32 4
  %t6 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t7 = load i32, ptr %arg0
  %t8 = add i32 %t7, 2
  %t9 = mul i32 5, %t8
  %t10 = sub i32 %t9, 16
  store i32 %t10, ptr %arg1
  ret void
L70020:
  %t11 = load i32, ptr %t1
  %t12 = load i32, ptr %t2
  %t13 = sext i32 %t12 to i64
  %t14 = sub i64 %t13, 1
  %t15 = mul i64 %t14, 1
  %t16 = add i64 0, %t15
  %t17 = load i32, ptr %t3
  %t18 = sext i32 %t17 to i64
  %t19 = sub i64 %t18, 1
  %t20 = sext i32 2 to i64
  %t21 = mul i64 1, %t20
  %t22 = mul i64 %t19, %t21
  %t23 = add i64 %t16, %t22
  %t24 = getelementptr i32, ptr %t0, i64 %t23
  %t25 = load i32, ptr %t24
  %t26 = add i32 %t11, %t25
  store i32 %t26, ptr %t1
  br label %bb3
bb3:
  ret void
exit:
  ret void
}
define void @en854_(ptr %arg0, ptr %arg1, ptr %arg2) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = getelementptr i8, ptr @__BLNK__, i32 0
  %t5 = getelementptr i8, ptr @__BLNK__, i32 4
  %t6 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t7 = load i32, ptr %arg0
  %t8 = load i32, ptr %arg1
  %t9 = mul i32 2, %t8
  %t10 = sub i32 %t7, %t9
  %t11 = mul i32 4, %t10
  %t12 = add i32 %t11, 5
  store i32 %t12, ptr %arg2
  ret void
L70020:
  %t13 = load i32, ptr %t1
  %t14 = load i32, ptr %t2
  %t15 = sext i32 %t14 to i64
  %t16 = sub i64 %t15, 1
  %t17 = mul i64 %t16, 1
  %t18 = add i64 0, %t17
  %t19 = load i32, ptr %t3
  %t20 = sext i32 %t19 to i64
  %t21 = sub i64 %t20, 1
  %t22 = sext i32 2 to i64
  %t23 = mul i64 1, %t22
  %t24 = mul i64 %t21, %t23
  %t25 = add i64 %t18, %t24
  %t26 = getelementptr i32, ptr %t0, i64 %t25
  %t27 = load i32, ptr %t26
  %t28 = add i32 %t13, %t27
  store i32 %t28, ptr %t1
  br label %bb3
bb3:
  ret void
exit:
  ret void
}
define void @en855_(ptr %arg0, ptr %arg1, ptr %arg2, ptr %arg3) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = getelementptr i8, ptr @__BLNK__, i32 0
  %t5 = getelementptr i8, ptr @__BLNK__, i32 4
  %t6 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t7 = load i32, ptr %arg2
  %t8 = load i32, ptr %arg0
  %t9 = mul i32 2, %t8
  %t10 = load i32, ptr %arg1
  %t11 = add i32 %t9, %t10
  %t12 = mul i32 %t7, %t11
  store i32 %t12, ptr %arg3
  ret void
L70020:
  %t13 = load i32, ptr %t1
  %t14 = load i32, ptr %t2
  %t15 = sext i32 %t14 to i64
  %t16 = sub i64 %t15, 1
  %t17 = mul i64 %t16, 1
  %t18 = add i64 0, %t17
  %t19 = load i32, ptr %t3
  %t20 = sext i32 %t19 to i64
  %t21 = sub i64 %t20, 1
  %t22 = sext i32 2 to i64
  %t23 = mul i64 1, %t22
  %t24 = mul i64 %t21, %t23
  %t25 = add i64 %t18, %t24
  %t26 = getelementptr i32, ptr %t0, i64 %t25
  %t27 = load i32, ptr %t26
  %t28 = add i32 %t13, %t27
  store i32 %t28, ptr %t1
  br label %bb3
bb3:
  ret void
exit:
  ret void
}
define void @en856_(ptr %arg0, ptr %arg1, ptr %arg2) {
entry:
  %t0 = alloca i32
  %t1 = alloca i32
  %t2 = getelementptr i8, ptr @__BLNK__, i32 0
  %t3 = getelementptr i8, ptr @__BLNK__, i32 4
  %t4 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  store i32 0, ptr %arg2
  br label %do_prelude0
do_prelude0:
  store i32 1, ptr %t0
  %t5 = load i32, ptr %arg0
  %t6 = icmp sle i32 1, %t5
  %t7 = icmp ne i32 1, 0
  br i1 %t7, label %do_trip_range3, label %do_trip_zero_step4
do_trip_zero_step4:
  %t8 = getelementptr [6 x i8], ptr @str29, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t8, i32 513, i32 7)
  %t9 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t9)
  call void @llvm.trap()
  unreachable
do_trip_range3:
  br i1 %t6, label %do_trip_calc1, label %do_trip_empty2
do_trip_calc1:
  %t10 = sub i32 %t5, 1
  %t11 = add i32 %t10, 1
  %t12 = sdiv i32 %t11, 1
  %t13 = sext i32 %t12 to i64
  br label %do_trip_done5
do_trip_empty2:
  br label %do_trip_done5
do_trip_done5:
  %t14 = phi i64 [ %t13, %do_trip_calc1 ], [ 0, %do_trip_empty2 ]
  br label %do_test6
do_test6:
  %t15 = phi i64 [ 0, %do_trip_done5 ], [ %t16, %do_inc7 ]
  %t17 = icmp slt i64 %t15, %t14
  br i1 %t17, label %bb2, label %bb4
bb2:
  br label %do_prelude8
do_prelude8:
  store i32 1, ptr %t1
  %t18 = load i32, ptr %arg0
  %t19 = icmp sle i32 1, %t18
  %t20 = icmp ne i32 1, 0
  br i1 %t20, label %do_trip_range11, label %do_trip_zero_step12
do_trip_zero_step12:
  %t21 = getelementptr [6 x i8], ptr @str29, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t21, i32 514, i32 7)
  %t22 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t22)
  call void @llvm.trap()
  unreachable
do_trip_range11:
  br i1 %t19, label %do_trip_calc9, label %do_trip_empty10
do_trip_calc9:
  %t23 = sub i32 %t18, 1
  %t24 = add i32 %t23, 1
  %t25 = sdiv i32 %t24, 1
  %t26 = sext i32 %t25 to i64
  br label %do_trip_done13
do_trip_empty10:
  br label %do_trip_done13
do_trip_done13:
  %t27 = phi i64 [ %t26, %do_trip_calc9 ], [ 0, %do_trip_empty10 ]
  br label %do_test14
do_test14:
  %t28 = phi i64 [ 0, %do_trip_done13 ], [ %t29, %do_inc15 ]
  %t30 = icmp slt i64 %t28, %t27
  br i1 %t30, label %L70020, label %do_inc7
L70020:
  %t31 = load i32, ptr %arg2
  %t32 = load i32, ptr %t0
  %t33 = sext i32 %t32 to i64
  %t34 = sub i64 %t33, 1
  %t35 = mul i64 %t34, 1
  %t36 = add i64 0, %t35
  %t37 = load i32, ptr %t1
  %t38 = sext i32 %t37 to i64
  %t39 = sub i64 %t38, 1
  %t40 = sext i32 2 to i64
  %t41 = mul i64 1, %t40
  %t42 = mul i64 %t39, %t41
  %t43 = add i64 %t36, %t42
  %t44 = getelementptr i32, ptr %arg1, i64 %t43
  %t45 = load i32, ptr %t44
  %t46 = add i32 %t31, %t45
  store i32 %t46, ptr %arg2
  br label %do_inc15
do_inc15:
  %t47 = load i32, ptr %t1
  %t48 = add i32 %t47, 1
  store i32 %t48, ptr %t1
  %t29 = add i64 %t28, 1
  br label %do_test14
do_inc7:
  %t49 = load i32, ptr %t0
  %t50 = add i32 %t49, 1
  store i32 %t50, ptr %t0
  %t16 = add i64 %t15, 1
  br label %do_test6
bb4:
  ret void
exit:
  ret void
}
define void @en857_(ptr %arg0, ptr %arg1, ptr %arg2) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = getelementptr i8, ptr @__BLNK__, i32 0
  %t2 = getelementptr i8, ptr @__BLNK__, i32 4
  %t3 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t4 = call float %arg2(ptr %arg0)
  store float %t4, ptr %arg1
  ret void
exit:
  ret void
}
define i32 @en858_(ptr %arg0) {
entry:
  %t0 = alloca i32, i32 4
  %t1 = getelementptr i8, ptr @__BLNK__, i32 0
  %t2 = getelementptr i8, ptr @__BLNK__, i32 4
  %t3 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t4 = load i32, ptr %arg0
  ret i32 %t4
exit:
  ret i32 0
}
define void @en859_() {
entry:
  %t0 = alloca i32, i32 4
  %t1 = getelementptr i8, ptr @__BLNK__, i32 0
  %t2 = getelementptr i8, ptr @__BLNK__, i32 4
  %t3 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t4 = load i32, ptr %t2
  %t5 = load i32, ptr %t3
  %t6 = add i32 %t4, %t5
  store i32 %t6, ptr %t1
  ret void
exit:
  ret void
}
define void @en860_() {
entry:
  %t0 = alloca i32, i32 4
  %t1 = getelementptr i8, ptr @__BLNK__, i32 0
  %t2 = getelementptr i8, ptr @__BLNK__, i32 4
  %t3 = getelementptr i8, ptr @__BLNK__, i32 8
  br label %bb0
bb0:
  %t4 = load i32, ptr %t1
  %t5 = load i32, ptr %t2
  %t6 = add i32 %t4, %t5
  store i32 %t6, ptr %t3
  ret void
exit:
  ret void
}
define void @sn511_(ptr %arg0, ptr %arg1, i64 %arg2, i64 %arg3) {
entry:
  %t0 = trunc i64 %arg2 to i32
  %t1 = trunc i64 %arg3 to i32
  br label %bb0
bb0:
  %t2 = alloca i8, i32 6
  %t3 = getelementptr i8, ptr %t2, i32 0
  store i8 67, ptr %t3
  %t4 = getelementptr i8, ptr %t2, i32 1
  store i8 79, ptr %t4
  %t5 = getelementptr i8, ptr %t2, i32 2
  store i8 76, ptr %t5
  %t6 = getelementptr i8, ptr %t2, i32 3
  store i8 79, ptr %t6
  %t7 = getelementptr i8, ptr %t2, i32 4
  store i8 82, ptr %t7
  %t8 = getelementptr i8, ptr %t2, i32 5
  store i8 61, ptr %t8
  %t9 = add i32 6, %t0
  %t10 = alloca i8, i32 %t9
  %t11 = alloca i32
  store i32 0, ptr %t11
  br label %char_copy_cond0
char_copy_cond0:
  %t12 = load i32, ptr %t11
  %t13 = icmp slt i32 %t12, 6
  br i1 %t13, label %char_copy_body1, label %char_copy_end3
char_copy_body1:
  %t14 = getelementptr i8, ptr %t2, i32 %t12
  %t15 = load i8, ptr %t14
  %t16 = add i32 0, %t12
  %t17 = getelementptr i8, ptr %t10, i32 %t16
  store i8 %t15, ptr %t17
  br label %char_copy_inc2
char_copy_inc2:
  %t18 = add i32 %t12, 1
  store i32 %t18, ptr %t11
  br label %char_copy_cond0
char_copy_end3:
  %t19 = alloca i32
  store i32 0, ptr %t19
  br label %char_copy_cond4
char_copy_cond4:
  %t20 = load i32, ptr %t19
  %t21 = icmp slt i32 %t20, %t0
  br i1 %t21, label %char_copy_body5, label %char_copy_end7
char_copy_body5:
  %t22 = getelementptr i8, ptr %arg0, i32 %t20
  %t23 = load i8, ptr %t22
  %t24 = add i32 6, %t20
  %t25 = getelementptr i8, ptr %t10, i32 %t24
  store i8 %t23, ptr %t25
  br label %char_copy_inc6
char_copy_inc6:
  %t26 = add i32 %t20, 1
  store i32 %t26, ptr %t19
  br label %char_copy_cond4
char_copy_end7:
  %t27 = alloca i32
  store i32 0, ptr %t27
  br label %str_loop_cond8
str_loop_cond8:
  %t28 = load i32, ptr %t27
  %t29 = icmp slt i32 %t28, 12
  br i1 %t29, label %str_loop_body9, label %str_loop_end13
str_loop_body9:
  %t30 = icmp slt i32 %t28, %t9
  br i1 %t30, label %str_copy10, label %str_pad11
str_copy10:
  %t31 = getelementptr i8, ptr %t10, i32 %t28
  %t32 = load i8, ptr %t31
  %t33 = getelementptr i8, ptr %arg1, i32 %t28
  store i8 %t32, ptr %t33
  br label %str_loop_inc12
str_pad11:
  %t34 = getelementptr i8, ptr %arg1, i32 %t28
  store i8 32, ptr %t34
  br label %str_loop_inc12
str_loop_inc12:
  %t35 = add i32 %t28, 1
  store i32 %t35, ptr %t27
  br label %str_loop_cond8
str_loop_end13:
  ret void
exit:
  ret void
}
define void @sn512_(ptr %arg0, ptr %arg1, i64 %arg2, i64 %arg3) {
entry:
  %t0 = trunc i64 %arg2 to i32
  %t1 = trunc i64 %arg3 to i32
  br label %bb0
bb0:
  %t2 = sext i32 1 to i64
  %t3 = sub i64 %t2, 1
  %t4 = mul i64 %t3, 1
  %t5 = add i64 0, %t4
  %t6 = sext i32 %t0 to i64
  %t7 = mul i64 %t5, %t6
  %t8 = getelementptr i8, ptr %arg0, i64 %t7
  %t9 = alloca i32
  store i32 0, ptr %t9
  br label %str_loop_cond0
str_loop_cond0:
  %t10 = load i32, ptr %t9
  %t11 = icmp slt i32 %t10, 8
  br i1 %t11, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t12 = icmp slt i32 %t10, %t0
  br i1 %t12, label %str_copy2, label %str_pad3
str_copy2:
  %t13 = getelementptr i8, ptr %t8, i32 %t10
  %t14 = load i8, ptr %t13
  %t15 = getelementptr i8, ptr %arg1, i32 %t10
  store i8 %t14, ptr %t15
  br label %str_loop_inc4
str_pad3:
  %t16 = getelementptr i8, ptr %arg1, i32 %t10
  store i8 32, ptr %t16
  br label %str_loop_inc4
str_loop_inc4:
  %t17 = add i32 %t10, 1
  store i32 %t17, ptr %t9
  br label %str_loop_cond0
str_loop_end5:
  ret void
exit:
  ret void
}
define float @rf513_(ptr %arg0) {
entry:
  %t0 = alloca float
  br label %bb0
bb0:
  %t1 = load float, ptr %arg0
  %t2 = call float @llvm.powi.f32(float %t1, i32 2)
  store float %t2, ptr %t0
  %t3 = load float, ptr %t0
  ret float %t3
exit:
  %t4 = load float, ptr %t0
  ret float %t4
}
define float @ef852_(ptr %arg0) {
entry:
  %t0 = alloca float
  br label %bb0
bb0:
  %t1 = load float, ptr %arg0
  %t2 = sitofp i32 3 to float
  %t3 = fmul float %t2, %t1
  store float %t3, ptr %t0
  %t4 = load float, ptr %t0
  ret float %t4
exit:
  %t5 = load float, ptr %t0
  ret float %t5
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@str2 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str3 = private unnamed_addr constant [34 x i8] c"                      %*.*s%*.*s\0A\00", align 1
@str4 = private unnamed_addr constant [7 x i8] c"iisiis\00", align 1
@str5 = private unnamed_addr constant [50 x i8] c" \0A *%*.*sBEGIN*            TEST RESULTS - %*.*s\0A\0A\00", align 1
@str6 = private unnamed_addr constant [52 x i8] c"         TEST DATE*TIME= %*.*s  -  COMPILER= %*.*s\0A\00", align 1
@str7 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str8 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str9 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str10 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str11 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str12 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str13 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@str14 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str15 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %s\0A                 CORRECT=  %s\0A\00", align 1
@str16 = private unnamed_addr constant [4 x i8] c"iss\00", align 1
@str17 = private unnamed_addr constant [85 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %*.*s\0A                 CORRECT=  %*.*s\0A\00", align 1
@str18 = private unnamed_addr constant [8 x i8] c"iiisiis\00", align 1
@str19 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@str20 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@str21 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@str22 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@str23 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
@str24 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str25 = private unnamed_addr constant [49 x i8] c" \0A *%*.*sEND*              END OF TEST - %*.*s\0A\0A\00", align 1
@str26 = private unnamed_addr constant [44 x i8] c" %*.*s             %*.*s   *   %*.*s/%*.*s\0A\00", align 1
@str27 = private unnamed_addr constant [13 x i8] c"iisiisiisiis\00", align 1
@str28 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@str29 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM509.f\00", align 1
@str30 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
define i32 @main() {
entry:
  call void @fm509_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare float @llvm.powi.f32(float, i32)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare ptr @col6forge_fmt_e(i32, i32, i32, i32, i32, double)
declare void @llvm.trap()
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare void @exit(i32)
