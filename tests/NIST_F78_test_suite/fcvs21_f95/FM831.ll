; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM831.f"
@fmt_fm831_20800 = private unnamed_addr constant [109 x i8] c" \0A YGEN3 - (208) GENERIC FUNCTIONS --\0A\0A  ABS, MOD, SIGN, SIN, COS, TAN, SINH, COSH, TANH\0A\0A  ANS REF. - 15.3\0A\00", align 1
@fmt_fm831_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm831_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm831_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm831_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm831_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm831_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm831_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm831_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm831_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm831_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm831_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm831_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm831_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm831_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm831_80031 = private unnamed_addr constant [89 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %17.10E\0A                 CORRECT=  %17.10E\0A\00", align 1
@fmt_fm831_80033 = private unnamed_addr constant [50 x i8] c"                 COMPUTED= %17.10E          %31s\0A\00", align 1
@fmt_fm831_80035 = private unnamed_addr constant [50 x i8] c"                 CORRECT=  %17.10E          %31s\0A\00", align 1
@fmt_fm831_80037 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm831_80039 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm831_80041 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm831_80043 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm831_80045 = private unnamed_addr constant [107 x i8] c"   %3d     FAIL  \0A                 COMPUTED= (%12.5f, %12.5f)\0A                 CORRECT=  (%12.5f, %12.5f)\0A\00", align 1
@fmt_fm831_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm831_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm831_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm831_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm831_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm831_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm831_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm831_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm831_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm831_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm831_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm831_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm831_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm831_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm831_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm831_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm831_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm831_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm831_() {
entry:
  %t0 = alloca double
  %t1 = alloca double
  %t2 = alloca double
  %t3 = alloca double
  %t4 = alloca {float, float}
  %t5 = alloca {float, float}
  %t6 = alloca {float, float}
  %t7 = alloca float, i32 2
  %t8 = alloca i8, i32 13
  %t9 = alloca i8, i32 17
  %t10 = alloca i8, i32 17
  %t11 = alloca i8, i32 5
  %t12 = alloca i8, i32 20
  %t13 = alloca i8, i32 20
  %t14 = alloca i8, i32 10
  %t15 = alloca i8, i32 13
  %t16 = alloca i8, i32 31
  %t17 = alloca i8, i32 13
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
  %t29 = alloca i32
  %t30 = alloca i32
  %t31 = alloca float
  %t32 = alloca float
  %t33 = alloca float
  br label %bb0
bb0:
  %t34 = alloca i8, i32 13
  %t35 = getelementptr i8, ptr %t34, i32 0
  store i8 86, ptr %t35
  %t36 = getelementptr i8, ptr %t34, i32 1
  store i8 69, ptr %t36
  %t37 = getelementptr i8, ptr %t34, i32 2
  store i8 82, ptr %t37
  %t38 = getelementptr i8, ptr %t34, i32 3
  store i8 83, ptr %t38
  %t39 = getelementptr i8, ptr %t34, i32 4
  store i8 73, ptr %t39
  %t40 = getelementptr i8, ptr %t34, i32 5
  store i8 79, ptr %t40
  %t41 = getelementptr i8, ptr %t34, i32 6
  store i8 78, ptr %t41
  %t42 = getelementptr i8, ptr %t34, i32 7
  store i8 32, ptr %t42
  %t43 = getelementptr i8, ptr %t34, i32 8
  store i8 50, ptr %t43
  %t44 = getelementptr i8, ptr %t34, i32 9
  store i8 46, ptr %t44
  %t45 = getelementptr i8, ptr %t34, i32 10
  store i8 49, ptr %t45
  %t46 = getelementptr i8, ptr %t34, i32 11
  store i8 32, ptr %t46
  %t47 = getelementptr i8, ptr %t34, i32 12
  store i8 32, ptr %t47
  %t48 = alloca i32
  store i32 0, ptr %t48
  br label %str_loop_cond0
str_loop_cond0:
  %t49 = load i32, ptr %t48
  %t50 = icmp slt i32 %t49, 13
  br i1 %t50, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t51 = icmp slt i32 %t49, 13
  br i1 %t51, label %str_copy2, label %str_pad3
str_copy2:
  %t52 = getelementptr i8, ptr %t34, i32 %t49
  %t53 = load i8, ptr %t52
  %t54 = getelementptr i8, ptr %t8, i32 %t49
  store i8 %t53, ptr %t54
  br label %str_loop_inc4
str_pad3:
  %t55 = getelementptr i8, ptr %t8, i32 %t49
  store i8 32, ptr %t55
  br label %str_loop_inc4
str_loop_inc4:
  %t56 = add i32 %t49, 1
  store i32 %t56, ptr %t48
  br label %str_loop_cond0
str_loop_end5:
  %t57 = alloca i8, i32 17
  %t58 = getelementptr i8, ptr %t57, i32 0
  store i8 57, ptr %t58
  %t59 = getelementptr i8, ptr %t57, i32 1
  store i8 51, ptr %t59
  %t60 = getelementptr i8, ptr %t57, i32 2
  store i8 47, ptr %t60
  %t61 = getelementptr i8, ptr %t57, i32 3
  store i8 49, ptr %t61
  %t62 = getelementptr i8, ptr %t57, i32 4
  store i8 48, ptr %t62
  %t63 = getelementptr i8, ptr %t57, i32 5
  store i8 47, ptr %t63
  %t64 = getelementptr i8, ptr %t57, i32 6
  store i8 50, ptr %t64
  %t65 = getelementptr i8, ptr %t57, i32 7
  store i8 49, ptr %t65
  %t66 = getelementptr i8, ptr %t57, i32 8
  store i8 42, ptr %t66
  %t67 = getelementptr i8, ptr %t57, i32 9
  store i8 50, ptr %t67
  %t68 = getelementptr i8, ptr %t57, i32 10
  store i8 49, ptr %t68
  %t69 = getelementptr i8, ptr %t57, i32 11
  store i8 46, ptr %t69
  %t70 = getelementptr i8, ptr %t57, i32 12
  store i8 48, ptr %t70
  %t71 = getelementptr i8, ptr %t57, i32 13
  store i8 50, ptr %t71
  %t72 = getelementptr i8, ptr %t57, i32 14
  store i8 46, ptr %t72
  %t73 = getelementptr i8, ptr %t57, i32 15
  store i8 48, ptr %t73
  %t74 = getelementptr i8, ptr %t57, i32 16
  store i8 48, ptr %t74
  %t75 = alloca i32
  store i32 0, ptr %t75
  br label %str_loop_cond6
str_loop_cond6:
  %t76 = load i32, ptr %t75
  %t77 = icmp slt i32 %t76, 17
  br i1 %t77, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t78 = icmp slt i32 %t76, 17
  br i1 %t78, label %str_copy8, label %str_pad9
str_copy8:
  %t79 = getelementptr i8, ptr %t57, i32 %t76
  %t80 = load i8, ptr %t79
  %t81 = getelementptr i8, ptr %t9, i32 %t76
  store i8 %t80, ptr %t81
  br label %str_loop_inc10
str_pad9:
  %t82 = getelementptr i8, ptr %t9, i32 %t76
  store i8 32, ptr %t82
  br label %str_loop_inc10
str_loop_inc10:
  %t83 = add i32 %t76, 1
  store i32 %t83, ptr %t75
  br label %str_loop_cond6
str_loop_end11:
  %t84 = alloca i8, i32 13
  %t85 = getelementptr i8, ptr %t84, i32 0
  store i8 42, ptr %t85
  %t86 = getelementptr i8, ptr %t84, i32 1
  store i8 78, ptr %t86
  %t87 = getelementptr i8, ptr %t84, i32 2
  store i8 79, ptr %t87
  %t88 = getelementptr i8, ptr %t84, i32 3
  store i8 32, ptr %t88
  %t89 = getelementptr i8, ptr %t84, i32 4
  store i8 68, ptr %t89
  %t90 = getelementptr i8, ptr %t84, i32 5
  store i8 65, ptr %t90
  %t91 = getelementptr i8, ptr %t84, i32 6
  store i8 84, ptr %t91
  %t92 = getelementptr i8, ptr %t84, i32 7
  store i8 69, ptr %t92
  %t93 = getelementptr i8, ptr %t84, i32 8
  store i8 42, ptr %t93
  %t94 = getelementptr i8, ptr %t84, i32 9
  store i8 84, ptr %t94
  %t95 = getelementptr i8, ptr %t84, i32 10
  store i8 73, ptr %t95
  %t96 = getelementptr i8, ptr %t84, i32 11
  store i8 77, ptr %t96
  %t97 = getelementptr i8, ptr %t84, i32 12
  store i8 69, ptr %t97
  %t98 = alloca i32
  store i32 0, ptr %t98
  br label %str_loop_cond12
str_loop_cond12:
  %t99 = load i32, ptr %t98
  %t100 = icmp slt i32 %t99, 17
  br i1 %t100, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t101 = icmp slt i32 %t99, 13
  br i1 %t101, label %str_copy14, label %str_pad15
str_copy14:
  %t102 = getelementptr i8, ptr %t84, i32 %t99
  %t103 = load i8, ptr %t102
  %t104 = getelementptr i8, ptr %t10, i32 %t99
  store i8 %t103, ptr %t104
  br label %str_loop_inc16
str_pad15:
  %t105 = getelementptr i8, ptr %t10, i32 %t99
  store i8 32, ptr %t105
  br label %str_loop_inc16
str_loop_inc16:
  %t106 = add i32 %t99, 1
  store i32 %t106, ptr %t98
  br label %str_loop_cond12
str_loop_end17:
  %t107 = alloca i8, i32 16
  %t108 = getelementptr i8, ptr %t107, i32 0
  store i8 42, ptr %t108
  %t109 = getelementptr i8, ptr %t107, i32 1
  store i8 78, ptr %t109
  %t110 = getelementptr i8, ptr %t107, i32 2
  store i8 79, ptr %t110
  %t111 = getelementptr i8, ptr %t107, i32 3
  store i8 78, ptr %t111
  %t112 = getelementptr i8, ptr %t107, i32 4
  store i8 69, ptr %t112
  %t113 = getelementptr i8, ptr %t107, i32 5
  store i8 32, ptr %t113
  %t114 = getelementptr i8, ptr %t107, i32 6
  store i8 83, ptr %t114
  %t115 = getelementptr i8, ptr %t107, i32 7
  store i8 80, ptr %t115
  %t116 = getelementptr i8, ptr %t107, i32 8
  store i8 69, ptr %t116
  %t117 = getelementptr i8, ptr %t107, i32 9
  store i8 67, ptr %t117
  %t118 = getelementptr i8, ptr %t107, i32 10
  store i8 73, ptr %t118
  %t119 = getelementptr i8, ptr %t107, i32 11
  store i8 70, ptr %t119
  %t120 = getelementptr i8, ptr %t107, i32 12
  store i8 73, ptr %t120
  %t121 = getelementptr i8, ptr %t107, i32 13
  store i8 69, ptr %t121
  %t122 = getelementptr i8, ptr %t107, i32 14
  store i8 68, ptr %t122
  %t123 = getelementptr i8, ptr %t107, i32 15
  store i8 42, ptr %t123
  %t124 = alloca i32
  store i32 0, ptr %t124
  br label %str_loop_cond18
str_loop_cond18:
  %t125 = load i32, ptr %t124
  %t126 = icmp slt i32 %t125, 20
  br i1 %t126, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t127 = icmp slt i32 %t125, 16
  br i1 %t127, label %str_copy20, label %str_pad21
str_copy20:
  %t128 = getelementptr i8, ptr %t107, i32 %t125
  %t129 = load i8, ptr %t128
  %t130 = getelementptr i8, ptr %t12, i32 %t125
  store i8 %t129, ptr %t130
  br label %str_loop_inc22
str_pad21:
  %t131 = getelementptr i8, ptr %t12, i32 %t125
  store i8 32, ptr %t131
  br label %str_loop_inc22
str_loop_inc22:
  %t132 = add i32 %t125, 1
  store i32 %t132, ptr %t124
  br label %str_loop_cond18
str_loop_end23:
  %t133 = alloca i8, i32 17
  %t134 = getelementptr i8, ptr %t133, i32 0
  store i8 42, ptr %t134
  %t135 = getelementptr i8, ptr %t133, i32 1
  store i8 78, ptr %t135
  %t136 = getelementptr i8, ptr %t133, i32 2
  store i8 79, ptr %t136
  %t137 = getelementptr i8, ptr %t133, i32 3
  store i8 32, ptr %t137
  %t138 = getelementptr i8, ptr %t133, i32 4
  store i8 67, ptr %t138
  %t139 = getelementptr i8, ptr %t133, i32 5
  store i8 79, ptr %t139
  %t140 = getelementptr i8, ptr %t133, i32 6
  store i8 77, ptr %t140
  %t141 = getelementptr i8, ptr %t133, i32 7
  store i8 80, ptr %t141
  %t142 = getelementptr i8, ptr %t133, i32 8
  store i8 65, ptr %t142
  %t143 = getelementptr i8, ptr %t133, i32 9
  store i8 78, ptr %t143
  %t144 = getelementptr i8, ptr %t133, i32 10
  store i8 89, ptr %t144
  %t145 = getelementptr i8, ptr %t133, i32 11
  store i8 32, ptr %t145
  %t146 = getelementptr i8, ptr %t133, i32 12
  store i8 78, ptr %t146
  %t147 = getelementptr i8, ptr %t133, i32 13
  store i8 65, ptr %t147
  %t148 = getelementptr i8, ptr %t133, i32 14
  store i8 77, ptr %t148
  %t149 = getelementptr i8, ptr %t133, i32 15
  store i8 69, ptr %t149
  %t150 = getelementptr i8, ptr %t133, i32 16
  store i8 42, ptr %t150
  %t151 = alloca i32
  store i32 0, ptr %t151
  br label %str_loop_cond24
str_loop_cond24:
  %t152 = load i32, ptr %t151
  %t153 = icmp slt i32 %t152, 20
  br i1 %t153, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t154 = icmp slt i32 %t152, 17
  br i1 %t154, label %str_copy26, label %str_pad27
str_copy26:
  %t155 = getelementptr i8, ptr %t133, i32 %t152
  %t156 = load i8, ptr %t155
  %t157 = getelementptr i8, ptr %t13, i32 %t152
  store i8 %t156, ptr %t157
  br label %str_loop_inc28
str_pad27:
  %t158 = getelementptr i8, ptr %t13, i32 %t152
  store i8 32, ptr %t158
  br label %str_loop_inc28
str_loop_inc28:
  %t159 = add i32 %t152, 1
  store i32 %t159, ptr %t151
  br label %str_loop_cond24
str_loop_end29:
  %t160 = alloca i8, i32 9
  %t161 = getelementptr i8, ptr %t160, i32 0
  store i8 42, ptr %t161
  %t162 = getelementptr i8, ptr %t160, i32 1
  store i8 78, ptr %t162
  %t163 = getelementptr i8, ptr %t160, i32 2
  store i8 79, ptr %t163
  %t164 = getelementptr i8, ptr %t160, i32 3
  store i8 32, ptr %t164
  %t165 = getelementptr i8, ptr %t160, i32 4
  store i8 84, ptr %t165
  %t166 = getelementptr i8, ptr %t160, i32 5
  store i8 65, ptr %t166
  %t167 = getelementptr i8, ptr %t160, i32 6
  store i8 80, ptr %t167
  %t168 = getelementptr i8, ptr %t160, i32 7
  store i8 69, ptr %t168
  %t169 = getelementptr i8, ptr %t160, i32 8
  store i8 42, ptr %t169
  %t170 = alloca i32
  store i32 0, ptr %t170
  br label %str_loop_cond30
str_loop_cond30:
  %t171 = load i32, ptr %t170
  %t172 = icmp slt i32 %t171, 10
  br i1 %t172, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t173 = icmp slt i32 %t171, 9
  br i1 %t173, label %str_copy32, label %str_pad33
str_copy32:
  %t174 = getelementptr i8, ptr %t160, i32 %t171
  %t175 = load i8, ptr %t174
  %t176 = getelementptr i8, ptr %t14, i32 %t171
  store i8 %t175, ptr %t176
  br label %str_loop_inc34
str_pad33:
  %t177 = getelementptr i8, ptr %t14, i32 %t171
  store i8 32, ptr %t177
  br label %str_loop_inc34
str_loop_inc34:
  %t178 = add i32 %t171, 1
  store i32 %t178, ptr %t170
  br label %str_loop_cond30
str_loop_end35:
  %t179 = alloca i8, i32 12
  %t180 = getelementptr i8, ptr %t179, i32 0
  store i8 42, ptr %t180
  %t181 = getelementptr i8, ptr %t179, i32 1
  store i8 78, ptr %t181
  %t182 = getelementptr i8, ptr %t179, i32 2
  store i8 79, ptr %t182
  %t183 = getelementptr i8, ptr %t179, i32 3
  store i8 32, ptr %t183
  %t184 = getelementptr i8, ptr %t179, i32 4
  store i8 80, ptr %t184
  %t185 = getelementptr i8, ptr %t179, i32 5
  store i8 82, ptr %t185
  %t186 = getelementptr i8, ptr %t179, i32 6
  store i8 79, ptr %t186
  %t187 = getelementptr i8, ptr %t179, i32 7
  store i8 74, ptr %t187
  %t188 = getelementptr i8, ptr %t179, i32 8
  store i8 69, ptr %t188
  %t189 = getelementptr i8, ptr %t179, i32 9
  store i8 67, ptr %t189
  %t190 = getelementptr i8, ptr %t179, i32 10
  store i8 84, ptr %t190
  %t191 = getelementptr i8, ptr %t179, i32 11
  store i8 42, ptr %t191
  %t192 = alloca i32
  store i32 0, ptr %t192
  br label %str_loop_cond36
str_loop_cond36:
  %t193 = load i32, ptr %t192
  %t194 = icmp slt i32 %t193, 13
  br i1 %t194, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t195 = icmp slt i32 %t193, 12
  br i1 %t195, label %str_copy38, label %str_pad39
str_copy38:
  %t196 = getelementptr i8, ptr %t179, i32 %t193
  %t197 = load i8, ptr %t196
  %t198 = getelementptr i8, ptr %t15, i32 %t193
  store i8 %t197, ptr %t198
  br label %str_loop_inc40
str_pad39:
  %t199 = getelementptr i8, ptr %t15, i32 %t193
  store i8 32, ptr %t199
  br label %str_loop_inc40
str_loop_inc40:
  %t200 = add i32 %t193, 1
  store i32 %t200, ptr %t192
  br label %str_loop_cond36
str_loop_end41:
  %t201 = alloca i8, i32 13
  %t202 = getelementptr i8, ptr %t201, i32 0
  store i8 42, ptr %t202
  %t203 = getelementptr i8, ptr %t201, i32 1
  store i8 78, ptr %t203
  %t204 = getelementptr i8, ptr %t201, i32 2
  store i8 79, ptr %t204
  %t205 = getelementptr i8, ptr %t201, i32 3
  store i8 32, ptr %t205
  %t206 = getelementptr i8, ptr %t201, i32 4
  store i8 84, ptr %t206
  %t207 = getelementptr i8, ptr %t201, i32 5
  store i8 65, ptr %t207
  %t208 = getelementptr i8, ptr %t201, i32 6
  store i8 80, ptr %t208
  %t209 = getelementptr i8, ptr %t201, i32 7
  store i8 69, ptr %t209
  %t210 = getelementptr i8, ptr %t201, i32 8
  store i8 32, ptr %t210
  %t211 = getelementptr i8, ptr %t201, i32 9
  store i8 68, ptr %t211
  %t212 = getelementptr i8, ptr %t201, i32 10
  store i8 65, ptr %t212
  %t213 = getelementptr i8, ptr %t201, i32 11
  store i8 84, ptr %t213
  %t214 = getelementptr i8, ptr %t201, i32 12
  store i8 69, ptr %t214
  %t215 = alloca i32
  store i32 0, ptr %t215
  br label %str_loop_cond42
str_loop_cond42:
  %t216 = load i32, ptr %t215
  %t217 = icmp slt i32 %t216, 13
  br i1 %t217, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t218 = icmp slt i32 %t216, 13
  br i1 %t218, label %str_copy44, label %str_pad45
str_copy44:
  %t219 = getelementptr i8, ptr %t201, i32 %t216
  %t220 = load i8, ptr %t219
  %t221 = getelementptr i8, ptr %t17, i32 %t216
  store i8 %t220, ptr %t221
  br label %str_loop_inc46
str_pad45:
  %t222 = getelementptr i8, ptr %t17, i32 %t216
  store i8 32, ptr %t222
  br label %str_loop_inc46
str_loop_inc46:
  %t223 = add i32 %t216, 1
  store i32 %t223, ptr %t215
  br label %str_loop_cond42
str_loop_end47:
  %t224 = alloca i8, i32 5
  %t225 = getelementptr i8, ptr %t224, i32 0
  store i8 88, ptr %t225
  %t226 = getelementptr i8, ptr %t224, i32 1
  store i8 88, ptr %t226
  %t227 = getelementptr i8, ptr %t224, i32 2
  store i8 88, ptr %t227
  %t228 = getelementptr i8, ptr %t224, i32 3
  store i8 88, ptr %t228
  %t229 = getelementptr i8, ptr %t224, i32 4
  store i8 88, ptr %t229
  %t230 = alloca i32
  store i32 0, ptr %t230
  br label %str_loop_cond48
str_loop_cond48:
  %t231 = load i32, ptr %t230
  %t232 = icmp slt i32 %t231, 5
  br i1 %t232, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t233 = icmp slt i32 %t231, 5
  br i1 %t233, label %str_copy50, label %str_pad51
str_copy50:
  %t234 = getelementptr i8, ptr %t224, i32 %t231
  %t235 = load i8, ptr %t234
  %t236 = getelementptr i8, ptr %t11, i32 %t231
  store i8 %t235, ptr %t236
  br label %str_loop_inc52
str_pad51:
  %t237 = getelementptr i8, ptr %t11, i32 %t231
  store i8 32, ptr %t237
  br label %str_loop_inc52
str_loop_inc52:
  %t238 = add i32 %t231, 1
  store i32 %t238, ptr %t230
  br label %str_loop_cond48
str_loop_end53:
  %t239 = alloca i8, i32 31
  %t240 = getelementptr i8, ptr %t239, i32 0
  store i8 32, ptr %t240
  %t241 = getelementptr i8, ptr %t239, i32 1
  store i8 32, ptr %t241
  %t242 = getelementptr i8, ptr %t239, i32 2
  store i8 32, ptr %t242
  %t243 = getelementptr i8, ptr %t239, i32 3
  store i8 32, ptr %t243
  %t244 = getelementptr i8, ptr %t239, i32 4
  store i8 32, ptr %t244
  %t245 = getelementptr i8, ptr %t239, i32 5
  store i8 32, ptr %t245
  %t246 = getelementptr i8, ptr %t239, i32 6
  store i8 32, ptr %t246
  %t247 = getelementptr i8, ptr %t239, i32 7
  store i8 32, ptr %t247
  %t248 = getelementptr i8, ptr %t239, i32 8
  store i8 32, ptr %t248
  %t249 = getelementptr i8, ptr %t239, i32 9
  store i8 32, ptr %t249
  %t250 = getelementptr i8, ptr %t239, i32 10
  store i8 32, ptr %t250
  %t251 = getelementptr i8, ptr %t239, i32 11
  store i8 32, ptr %t251
  %t252 = getelementptr i8, ptr %t239, i32 12
  store i8 32, ptr %t252
  %t253 = getelementptr i8, ptr %t239, i32 13
  store i8 32, ptr %t253
  %t254 = getelementptr i8, ptr %t239, i32 14
  store i8 32, ptr %t254
  %t255 = getelementptr i8, ptr %t239, i32 15
  store i8 32, ptr %t255
  %t256 = getelementptr i8, ptr %t239, i32 16
  store i8 32, ptr %t256
  %t257 = getelementptr i8, ptr %t239, i32 17
  store i8 32, ptr %t257
  %t258 = getelementptr i8, ptr %t239, i32 18
  store i8 32, ptr %t258
  %t259 = getelementptr i8, ptr %t239, i32 19
  store i8 32, ptr %t259
  %t260 = getelementptr i8, ptr %t239, i32 20
  store i8 32, ptr %t260
  %t261 = getelementptr i8, ptr %t239, i32 21
  store i8 32, ptr %t261
  %t262 = getelementptr i8, ptr %t239, i32 22
  store i8 32, ptr %t262
  %t263 = getelementptr i8, ptr %t239, i32 23
  store i8 32, ptr %t263
  %t264 = getelementptr i8, ptr %t239, i32 24
  store i8 32, ptr %t264
  %t265 = getelementptr i8, ptr %t239, i32 25
  store i8 32, ptr %t265
  %t266 = getelementptr i8, ptr %t239, i32 26
  store i8 32, ptr %t266
  %t267 = getelementptr i8, ptr %t239, i32 27
  store i8 32, ptr %t267
  %t268 = getelementptr i8, ptr %t239, i32 28
  store i8 32, ptr %t268
  %t269 = getelementptr i8, ptr %t239, i32 29
  store i8 32, ptr %t269
  %t270 = getelementptr i8, ptr %t239, i32 30
  store i8 32, ptr %t270
  %t271 = alloca i32
  store i32 0, ptr %t271
  br label %str_loop_cond54
str_loop_cond54:
  %t272 = load i32, ptr %t271
  %t273 = icmp slt i32 %t272, 31
  br i1 %t273, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t274 = icmp slt i32 %t272, 31
  br i1 %t274, label %str_copy56, label %str_pad57
str_copy56:
  %t275 = getelementptr i8, ptr %t239, i32 %t272
  %t276 = load i8, ptr %t275
  %t277 = getelementptr i8, ptr %t16, i32 %t272
  store i8 %t276, ptr %t277
  br label %str_loop_inc58
str_pad57:
  %t278 = getelementptr i8, ptr %t16, i32 %t272
  store i8 32, ptr %t278
  br label %str_loop_inc58
str_loop_inc58:
  %t279 = add i32 %t272, 1
  store i32 %t279, ptr %t271
  br label %str_loop_cond54
str_loop_end59:
  store i32 0, ptr %t18
  store i32 0, ptr %t19
  store i32 0, ptr %t20
  store i32 0, ptr %t21
  store i32 0, ptr %t22
  store i32 0, ptr %t23
  store i32 0, ptr %t24
  store i32 05, ptr %t25
  store i32 06, ptr %t26
  %t280 = load i32, ptr %t26
  store i32 %t280, ptr %t27
  store i32 12, ptr %t22
  %t281 = alloca i8, i32 5
  %t282 = getelementptr i8, ptr %t281, i32 0
  store i8 70, ptr %t282
  %t283 = getelementptr i8, ptr %t281, i32 1
  store i8 77, ptr %t283
  %t284 = getelementptr i8, ptr %t281, i32 2
  store i8 56, ptr %t284
  %t285 = getelementptr i8, ptr %t281, i32 3
  store i8 51, ptr %t285
  %t286 = getelementptr i8, ptr %t281, i32 4
  store i8 49, ptr %t286
  %t287 = alloca i32
  store i32 0, ptr %t287
  br label %str_loop_cond60
str_loop_cond60:
  %t288 = load i32, ptr %t287
  %t289 = icmp slt i32 %t288, 5
  br i1 %t289, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t290 = icmp slt i32 %t288, 5
  br i1 %t290, label %str_copy62, label %str_pad63
str_copy62:
  %t291 = getelementptr i8, ptr %t281, i32 %t288
  %t292 = load i8, ptr %t291
  %t293 = getelementptr i8, ptr %t11, i32 %t288
  store i8 %t292, ptr %t293
  br label %str_loop_inc64
str_pad63:
  %t294 = getelementptr i8, ptr %t11, i32 %t288
  store i8 32, ptr %t294
  br label %str_loop_inc64
str_loop_inc64:
  %t295 = add i32 %t288, 1
  store i32 %t295, ptr %t287
  br label %str_loop_cond60
str_loop_end65:
  %t296 = load i32, ptr %t26
  %t297 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t296, ptr %t297, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t298 = load i32, ptr %t26
  %t299 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t298, ptr %t299, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t300 = load i32, ptr %t26
  %t301 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t300, ptr %t301, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t302 = load i32, ptr %t26
  %t303 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t304 = alloca i32, i32 4
  %t305 = getelementptr i32, ptr %t304, i32 0
  store i32 13, ptr %t305
  %t306 = getelementptr i32, ptr %t304, i32 1
  store i32 13, ptr %t306
  %t307 = getelementptr i32, ptr %t304, i32 2
  store i32 17, ptr %t307
  %t308 = getelementptr i32, ptr %t304, i32 3
  store i32 17, ptr %t308
  %t309 = alloca ptr, i32 6
  %t310 = getelementptr ptr, ptr %t309, i32 0
  store ptr %t305, ptr %t310
  %t311 = getelementptr ptr, ptr %t309, i32 1
  store ptr %t306, ptr %t311
  %t312 = getelementptr ptr, ptr %t309, i32 2
  store ptr %t8, ptr %t312
  %t313 = getelementptr ptr, ptr %t309, i32 3
  store ptr %t307, ptr %t313
  %t314 = getelementptr ptr, ptr %t309, i32 4
  store ptr %t308, ptr %t314
  %t315 = getelementptr ptr, ptr %t309, i32 5
  store ptr %t9, ptr %t315
  %t316 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t302, ptr %t303, ptr %t309, ptr %t316, i32 6, i32 0)
  br label %bb20
bb20:
  %t317 = load i32, ptr %t26
  %t318 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t319 = alloca i32, i32 4
  %t320 = getelementptr i32, ptr %t319, i32 0
  store i32 5, ptr %t320
  %t321 = getelementptr i32, ptr %t319, i32 1
  store i32 5, ptr %t321
  %t322 = getelementptr i32, ptr %t319, i32 2
  store i32 5, ptr %t322
  %t323 = getelementptr i32, ptr %t319, i32 3
  store i32 5, ptr %t323
  %t324 = alloca ptr, i32 6
  %t325 = getelementptr ptr, ptr %t324, i32 0
  store ptr %t320, ptr %t325
  %t326 = getelementptr ptr, ptr %t324, i32 1
  store ptr %t321, ptr %t326
  %t327 = getelementptr ptr, ptr %t324, i32 2
  store ptr %t11, ptr %t327
  %t328 = getelementptr ptr, ptr %t324, i32 3
  store ptr %t322, ptr %t328
  %t329 = getelementptr ptr, ptr %t324, i32 4
  store ptr %t323, ptr %t329
  %t330 = getelementptr ptr, ptr %t324, i32 5
  store ptr %t11, ptr %t330
  %t331 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t317, ptr %t318, ptr %t324, ptr %t331, i32 6, i32 0)
  br label %bb21
bb21:
  %t332 = load i32, ptr %t26
  %t333 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t334 = alloca i32, i32 4
  %t335 = getelementptr i32, ptr %t334, i32 0
  store i32 17, ptr %t335
  %t336 = getelementptr i32, ptr %t334, i32 1
  store i32 17, ptr %t336
  %t337 = getelementptr i32, ptr %t334, i32 2
  store i32 20, ptr %t337
  %t338 = getelementptr i32, ptr %t334, i32 3
  store i32 20, ptr %t338
  %t339 = alloca ptr, i32 6
  %t340 = getelementptr ptr, ptr %t339, i32 0
  store ptr %t335, ptr %t340
  %t341 = getelementptr ptr, ptr %t339, i32 1
  store ptr %t336, ptr %t341
  %t342 = getelementptr ptr, ptr %t339, i32 2
  store ptr %t10, ptr %t342
  %t343 = getelementptr ptr, ptr %t339, i32 3
  store ptr %t337, ptr %t343
  %t344 = getelementptr ptr, ptr %t339, i32 4
  store ptr %t338, ptr %t344
  %t345 = getelementptr ptr, ptr %t339, i32 5
  store ptr %t12, ptr %t345
  %t346 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t332, ptr %t333, ptr %t339, ptr %t346, i32 6, i32 0)
  br label %bb22
bb22:
  %t347 = load i32, ptr %t27
  %t348 = getelementptr [109 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t347, ptr %t348, ptr null, ptr null, i32 0, i32 0)
  br label %L20800
L20800:
  br label %bb24
bb24:
  %t349 = load i32, ptr %t26
  %t350 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t349, ptr %t350, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t351 = load i32, ptr %t26
  %t352 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t351, ptr %t352, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t353 = load i32, ptr %t26
  %t354 = getelementptr [58 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t353, ptr %t354, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t355 = load i32, ptr %t26
  %t356 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t355, ptr %t356, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t357 = load i32, ptr %t26
  %t358 = load i32, ptr %t22
  %t359 = getelementptr [78 x i8], ptr @str11, i32 0, i32 0
  %t360 = alloca i32, i32 1
  %t361 = getelementptr i32, ptr %t360, i32 0
  store i32 %t358, ptr %t361
  %t362 = alloca ptr, i32 1
  %t363 = getelementptr ptr, ptr %t362, i32 0
  store ptr %t361, ptr %t363
  %t364 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t357, ptr %t359, ptr %t362, ptr %t364, i32 1, i32 0)
  br label %bb29
bb29:
  store i32 1, ptr %t28
  %t365 = sub i32 0, 25
  %t366 = icmp slt i32 %t365, 0
  %t367 = sub i32 0, %t365
  %t368 = select i1 %t366, i32 %t367, i32 %t365
  %t369 = sub i32 0, 15
  %t370 = call i32 @llvm.abs.i32(i32 2, i1 0)
  %t371 = icmp slt i32 %t369, 0
  %t372 = sub i32 0, %t370
  %t373 = select i1 %t371, i32 %t372, i32 %t370
  %t374 = sub i32 %t368, %t373
  store i32 %t374, ptr %t29
  %t375 = load i32, ptr %t29
  %t376 = sub i32 %t375, 27
  %t377 = icmp slt i32 %t376, 0
  br i1 %t377, label %L20010, label %arith_if_zero66
arith_if_zero66:
  %t378 = icmp eq i32 %t376, 0
  br i1 %t378, label %L10010, label %L20010
L10010:
  %t379 = load i32, ptr %t18
  %t380 = add i32 %t379, 1
  store i32 %t380, ptr %t18
  br label %bb33
bb33:
  %t381 = load i32, ptr %t27
  %t382 = load i32, ptr %t28
  %t383 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t384 = alloca i32, i32 1
  %t385 = getelementptr i32, ptr %t384, i32 0
  store i32 %t382, ptr %t385
  %t386 = alloca ptr, i32 1
  %t387 = getelementptr ptr, ptr %t386, i32 0
  store ptr %t385, ptr %t387
  %t388 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t381, ptr %t383, ptr %t386, ptr %t388, i32 1, i32 0)
  br label %bb34
bb34:
  br label %L11
L20010:
  %t389 = load i32, ptr %t19
  %t390 = add i32 %t389, 1
  store i32 %t390, ptr %t19
  br label %bb36
bb36:
  store i32 27, ptr %t30
  %t391 = load i32, ptr %t27
  %t392 = load i32, ptr %t28
  %t393 = load i32, ptr %t29
  %t394 = load i32, ptr %t30
  %t395 = getelementptr [79 x i8], ptr @str14, i32 0, i32 0
  %t396 = alloca i32, i32 3
  %t397 = getelementptr i32, ptr %t396, i32 0
  store i32 %t392, ptr %t397
  %t398 = getelementptr i32, ptr %t396, i32 1
  store i32 %t393, ptr %t398
  %t399 = getelementptr i32, ptr %t396, i32 2
  store i32 %t394, ptr %t399
  %t400 = alloca ptr, i32 3
  %t401 = getelementptr ptr, ptr %t400, i32 0
  store ptr %t397, ptr %t401
  %t402 = getelementptr ptr, ptr %t400, i32 1
  store ptr %t398, ptr %t402
  %t403 = getelementptr ptr, ptr %t400, i32 2
  store ptr %t399, ptr %t403
  %t404 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t391, ptr %t395, ptr %t400, ptr %t404, i32 3, i32 0)
  br label %L11
L11:
  br label %bb39
bb39:
  store i32 2, ptr %t28
  %t405 = frem float 2.45e1, 2.5e0
  %t406 = fsub float 0.0, 1.5e0
  %t407 = fsub float 0.0, 5.125e0
  %t408 = call float @llvm.fabs.f32(float %t406)
  %t410 = bitcast float 5.125e0 to i32
  %t411 = and i32 %t410, -2147483648
  %t409 = icmp eq i32 %t411, 0
  %t412 = fsub float 0.0, %t408
  %t413 = select i1 %t409, float %t412, float %t408
  %t414 = fadd float %t405, %t413
  %t415 = fsub float 0.0, 6.35e1
  %t416 = call float @llvm.fabs.f32(float %t415)
  %t417 = fsub float %t414, %t416
  store float %t417, ptr %t31
  %t418 = load float, ptr %t31
  %t419 = fadd float %t418, 6.300400161743164e1
  %t420 = fcmp olt float %t419, 0.0
  br i1 %t420, label %L20020, label %arith_if_zero67
arith_if_zero67:
  %t421 = fcmp oeq float %t419, 0.0
  br i1 %t421, label %L10020, label %L40020
L40020:
  %t422 = load float, ptr %t31
  %t423 = fadd float %t422, 6.299599838256836e1
  %t424 = fcmp olt float %t423, 0.0
  br i1 %t424, label %L10020, label %arith_if_zero68
arith_if_zero68:
  %t425 = fcmp oeq float %t423, 0.0
  br i1 %t425, label %L10020, label %L20020
L10020:
  %t426 = load i32, ptr %t18
  %t427 = add i32 %t426, 1
  store i32 %t427, ptr %t18
  br label %bb44
bb44:
  %t428 = load i32, ptr %t27
  %t429 = load i32, ptr %t28
  %t430 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t431 = alloca i32, i32 1
  %t432 = getelementptr i32, ptr %t431, i32 0
  store i32 %t429, ptr %t432
  %t433 = alloca ptr, i32 1
  %t434 = getelementptr ptr, ptr %t433, i32 0
  store ptr %t432, ptr %t434
  %t435 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t428, ptr %t430, ptr %t433, ptr %t435, i32 1, i32 0)
  br label %bb45
bb45:
  br label %L21
L20020:
  %t436 = load i32, ptr %t19
  %t437 = add i32 %t436, 1
  store i32 %t437, ptr %t19
  br label %bb47
bb47:
  %t438 = fsub float 0.0, 6.3e1
  store float %t438, ptr %t32
  %t439 = load i32, ptr %t27
  %t440 = load i32, ptr %t28
  %t441 = load float, ptr %t31
  %t442 = load float, ptr %t32
  %t443 = fpext float %t441 to double
  %t444 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t443)
  %t445 = fpext float %t442 to double
  %t446 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t445)
  %t447 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t448 = alloca i32, i32 1
  %t449 = getelementptr i32, ptr %t448, i32 0
  store i32 %t440, ptr %t449
  %t450 = alloca ptr, i32 3
  %t451 = getelementptr ptr, ptr %t450, i32 0
  store ptr %t449, ptr %t451
  %t452 = getelementptr ptr, ptr %t450, i32 1
  store ptr %t444, ptr %t452
  %t453 = getelementptr ptr, ptr %t450, i32 2
  store ptr %t446, ptr %t453
  %t454 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t439, ptr %t447, ptr %t450, ptr %t454, i32 3, i32 0)
  br label %L21
L21:
  br label %bb50
bb50:
  store i32 3, ptr %t28
  store double 1.125e0, ptr %t1
  %t455 = load double, ptr %t1
  %t456 = call double @llvm.sin.f64(double %t455)
  %t457 = call double @llvm.powi.f64(double %t456, i32 2)
  %t458 = load double, ptr %t1
  %t459 = call double @llvm.cos.f64(double %t458)
  %t460 = call double @llvm.powi.f64(double %t459, i32 2)
  %t461 = fadd double %t457, %t460
  store double %t461, ptr %t0
  %t462 = load double, ptr %t0
  %t463 = fsub double %t462, 9.999999995e-1
  %t464 = fcmp olt double %t463, 0.0
  br i1 %t464, label %L20030, label %arith_if_zero69
arith_if_zero69:
  %t465 = fcmp oeq double %t463, 0.0
  br i1 %t465, label %L10030, label %L40030
L40030:
  %t466 = load double, ptr %t0
  %t467 = fsub double %t466, 1.000000001e0
  %t468 = fcmp olt double %t467, 0.0
  br i1 %t468, label %L10030, label %arith_if_zero70
arith_if_zero70:
  %t469 = fcmp oeq double %t467, 0.0
  br i1 %t469, label %L10030, label %L20030
L10030:
  %t470 = load i32, ptr %t18
  %t471 = add i32 %t470, 1
  store i32 %t471, ptr %t18
  br label %bb56
bb56:
  %t472 = load i32, ptr %t27
  %t473 = load i32, ptr %t28
  %t474 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t475 = alloca i32, i32 1
  %t476 = getelementptr i32, ptr %t475, i32 0
  store i32 %t473, ptr %t476
  %t477 = alloca ptr, i32 1
  %t478 = getelementptr ptr, ptr %t477, i32 0
  store ptr %t476, ptr %t478
  %t479 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t472, ptr %t474, ptr %t477, ptr %t479, i32 1, i32 0)
  br label %bb57
bb57:
  br label %L31
L20030:
  %t480 = load i32, ptr %t19
  %t481 = add i32 %t480, 1
  store i32 %t481, ptr %t19
  br label %bb59
bb59:
  store double 1.0e0, ptr %t3
  %t482 = load i32, ptr %t27
  %t483 = load i32, ptr %t28
  %t484 = load double, ptr %t0
  %t485 = load double, ptr %t3
  %t486 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t484)
  %t487 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t485)
  %t488 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t489 = alloca i32, i32 1
  %t490 = getelementptr i32, ptr %t489, i32 0
  store i32 %t483, ptr %t490
  %t491 = alloca ptr, i32 3
  %t492 = getelementptr ptr, ptr %t491, i32 0
  store ptr %t490, ptr %t492
  %t493 = getelementptr ptr, ptr %t491, i32 1
  store ptr %t486, ptr %t493
  %t494 = getelementptr ptr, ptr %t491, i32 2
  store ptr %t487, ptr %t494
  %t495 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t482, ptr %t488, ptr %t491, ptr %t495, i32 3, i32 0)
  br label %L31
L31:
  br label %bb62
bb62:
  store i32 4, ptr %t28
  %t496 = call double @tan(double 3.5e0)
  %t497 = frem double 3.25e1, 5.0e0
  %t498 = fmul double %t496, %t497
  store double %t498, ptr %t0
  %t499 = load double, ptr %t0
  %t500 = fsub double %t499, 9.364640999e-1
  %t501 = fcmp olt double %t500, 0.0
  br i1 %t501, label %L20040, label %arith_if_zero71
arith_if_zero71:
  %t502 = fcmp oeq double %t500, 0.0
  br i1 %t502, label %L10040, label %L40040
L40040:
  %t503 = load double, ptr %t0
  %t504 = fsub double %t503, 9.364641009e-1
  %t505 = fcmp olt double %t504, 0.0
  br i1 %t505, label %L10040, label %arith_if_zero72
arith_if_zero72:
  %t506 = fcmp oeq double %t504, 0.0
  br i1 %t506, label %L10040, label %L20040
L10040:
  %t507 = load i32, ptr %t18
  %t508 = add i32 %t507, 1
  store i32 %t508, ptr %t18
  br label %bb67
bb67:
  %t509 = load i32, ptr %t27
  %t510 = load i32, ptr %t28
  %t511 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t512 = alloca i32, i32 1
  %t513 = getelementptr i32, ptr %t512, i32 0
  store i32 %t510, ptr %t513
  %t514 = alloca ptr, i32 1
  %t515 = getelementptr ptr, ptr %t514, i32 0
  store ptr %t513, ptr %t515
  %t516 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t509, ptr %t511, ptr %t514, ptr %t516, i32 1, i32 0)
  br label %bb68
bb68:
  br label %L41
L20040:
  %t517 = load i32, ptr %t19
  %t518 = add i32 %t517, 1
  store i32 %t518, ptr %t19
  br label %bb70
bb70:
  store double 9.364641003965e-1, ptr %t3
  %t519 = load i32, ptr %t27
  %t520 = load i32, ptr %t28
  %t521 = load double, ptr %t0
  %t522 = load double, ptr %t3
  %t523 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t521)
  %t524 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t522)
  %t525 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t526 = alloca i32, i32 1
  %t527 = getelementptr i32, ptr %t526, i32 0
  store i32 %t520, ptr %t527
  %t528 = alloca ptr, i32 3
  %t529 = getelementptr ptr, ptr %t528, i32 0
  store ptr %t527, ptr %t529
  %t530 = getelementptr ptr, ptr %t528, i32 1
  store ptr %t523, ptr %t530
  %t531 = getelementptr ptr, ptr %t528, i32 2
  store ptr %t524, ptr %t531
  %t532 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t519, ptr %t525, ptr %t528, ptr %t532, i32 3, i32 0)
  br label %L41
L41:
  br label %bb73
bb73:
  store i32 5, ptr %t28
  store double 3.25e0, ptr %t1
  %t533 = load double, ptr %t1
  %t534 = call double @sinh(double %t533)
  %t535 = call double @llvm.powi.f64(double %t534, i32 2)
  %t536 = load double, ptr %t1
  %t537 = call double @cosh(double %t536)
  %t538 = call double @llvm.powi.f64(double %t537, i32 2)
  %t539 = fsub double %t535, %t538
  store double %t539, ptr %t0
  %t540 = load double, ptr %t0
  %t541 = fadd double %t540, 1.000000001e0
  %t542 = fcmp olt double %t541, 0.0
  br i1 %t542, label %L20050, label %arith_if_zero73
arith_if_zero73:
  %t543 = fcmp oeq double %t541, 0.0
  br i1 %t543, label %L10050, label %L40050
L40050:
  %t544 = load double, ptr %t0
  %t545 = fadd double %t544, 9.999999995e-1
  %t546 = fcmp olt double %t545, 0.0
  br i1 %t546, label %L10050, label %arith_if_zero74
arith_if_zero74:
  %t547 = fcmp oeq double %t545, 0.0
  br i1 %t547, label %L10050, label %L20050
L10050:
  %t548 = load i32, ptr %t18
  %t549 = add i32 %t548, 1
  store i32 %t549, ptr %t18
  br label %bb79
bb79:
  %t550 = load i32, ptr %t27
  %t551 = load i32, ptr %t28
  %t552 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t553 = alloca i32, i32 1
  %t554 = getelementptr i32, ptr %t553, i32 0
  store i32 %t551, ptr %t554
  %t555 = alloca ptr, i32 1
  %t556 = getelementptr ptr, ptr %t555, i32 0
  store ptr %t554, ptr %t556
  %t557 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t550, ptr %t552, ptr %t555, ptr %t557, i32 1, i32 0)
  br label %bb80
bb80:
  br label %L51
L20050:
  %t558 = load i32, ptr %t19
  %t559 = add i32 %t558, 1
  store i32 %t559, ptr %t19
  br label %bb82
bb82:
  %t560 = fsub double 0.0, 1.0e0
  store double %t560, ptr %t3
  %t561 = load i32, ptr %t27
  %t562 = load i32, ptr %t28
  %t563 = load double, ptr %t0
  %t564 = load double, ptr %t3
  %t565 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t563)
  %t566 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t564)
  %t567 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t568 = alloca i32, i32 1
  %t569 = getelementptr i32, ptr %t568, i32 0
  store i32 %t562, ptr %t569
  %t570 = alloca ptr, i32 3
  %t571 = getelementptr ptr, ptr %t570, i32 0
  store ptr %t569, ptr %t571
  %t572 = getelementptr ptr, ptr %t570, i32 1
  store ptr %t565, ptr %t572
  %t573 = getelementptr ptr, ptr %t570, i32 2
  store ptr %t566, ptr %t573
  %t574 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t561, ptr %t567, ptr %t570, ptr %t574, i32 3, i32 0)
  br label %L51
L51:
  br label %bb85
bb85:
  store i32 6, ptr %t28
  %t575 = call double @tanh(double 5.0e-1)
  %t576 = call double @tanh(double 7.5e-1)
  %t577 = fmul double %t575, %t576
  store double %t577, ptr %t0
  %t578 = load double, ptr %t0
  %t579 = fsub double %t578, 2.935132281e-1
  %t580 = fcmp olt double %t579, 0.0
  br i1 %t580, label %L20060, label %arith_if_zero75
arith_if_zero75:
  %t581 = fcmp oeq double %t579, 0.0
  br i1 %t581, label %L10060, label %L40060
L40060:
  %t582 = load double, ptr %t0
  %t583 = fsub double %t582, 2.935132285e-1
  %t584 = fcmp olt double %t583, 0.0
  br i1 %t584, label %L10060, label %arith_if_zero76
arith_if_zero76:
  %t585 = fcmp oeq double %t583, 0.0
  br i1 %t585, label %L10060, label %L20060
L10060:
  %t586 = load i32, ptr %t18
  %t587 = add i32 %t586, 1
  store i32 %t587, ptr %t18
  br label %bb90
bb90:
  %t588 = load i32, ptr %t27
  %t589 = load i32, ptr %t28
  %t590 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t591 = alloca i32, i32 1
  %t592 = getelementptr i32, ptr %t591, i32 0
  store i32 %t589, ptr %t592
  %t593 = alloca ptr, i32 1
  %t594 = getelementptr ptr, ptr %t593, i32 0
  store ptr %t592, ptr %t594
  %t595 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t588, ptr %t590, ptr %t593, ptr %t595, i32 1, i32 0)
  br label %bb91
bb91:
  br label %L61
L20060:
  %t596 = load i32, ptr %t19
  %t597 = add i32 %t596, 1
  store i32 %t597, ptr %t19
  br label %bb93
bb93:
  store double 2.9351322831389e-1, ptr %t3
  %t598 = load i32, ptr %t27
  %t599 = load i32, ptr %t28
  %t600 = load double, ptr %t0
  %t601 = load double, ptr %t3
  %t602 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t600)
  %t603 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t601)
  %t604 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t605 = alloca i32, i32 1
  %t606 = getelementptr i32, ptr %t605, i32 0
  store i32 %t599, ptr %t606
  %t607 = alloca ptr, i32 3
  %t608 = getelementptr ptr, ptr %t607, i32 0
  store ptr %t606, ptr %t608
  %t609 = getelementptr ptr, ptr %t607, i32 1
  store ptr %t602, ptr %t609
  %t610 = getelementptr ptr, ptr %t607, i32 2
  store ptr %t603, ptr %t610
  %t611 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t598, ptr %t604, ptr %t607, ptr %t611, i32 3, i32 0)
  br label %L61
L61:
  br label %bb96
bb96:
  store i32 7, ptr %t28
  %t612 = call double @llvm.fabs.f64(double 4.578125e0)
  %t613 = call double @llvm.sin.f64(double 1.125e0)
  %t614 = fmul double %t612, %t613
  store double %t614, ptr %t0
  %t615 = load double, ptr %t0
  %t616 = fsub double %t615, 4.130693827e0
  %t617 = fcmp olt double %t616, 0.0
  br i1 %t617, label %L20070, label %arith_if_zero77
arith_if_zero77:
  %t618 = fcmp oeq double %t616, 0.0
  br i1 %t618, label %L10070, label %L40070
L40070:
  %t619 = load double, ptr %t0
  %t620 = fsub double %t619, 4.130693832e0
  %t621 = fcmp olt double %t620, 0.0
  br i1 %t621, label %L10070, label %arith_if_zero78
arith_if_zero78:
  %t622 = fcmp oeq double %t620, 0.0
  br i1 %t622, label %L10070, label %L20070
L10070:
  %t623 = load i32, ptr %t18
  %t624 = add i32 %t623, 1
  store i32 %t624, ptr %t18
  br label %bb101
bb101:
  %t625 = load i32, ptr %t27
  %t626 = load i32, ptr %t28
  %t627 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t628 = alloca i32, i32 1
  %t629 = getelementptr i32, ptr %t628, i32 0
  store i32 %t626, ptr %t629
  %t630 = alloca ptr, i32 1
  %t631 = getelementptr ptr, ptr %t630, i32 0
  store ptr %t629, ptr %t631
  %t632 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t625, ptr %t627, ptr %t630, ptr %t632, i32 1, i32 0)
  br label %bb102
bb102:
  br label %L71
L20070:
  %t633 = load i32, ptr %t19
  %t634 = add i32 %t633, 1
  store i32 %t634, ptr %t19
  br label %bb104
bb104:
  store double 4.130693829235e0, ptr %t3
  %t635 = load i32, ptr %t27
  %t636 = load i32, ptr %t28
  %t637 = load double, ptr %t0
  %t638 = load double, ptr %t3
  %t639 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t637)
  %t640 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t638)
  %t641 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t642 = alloca i32, i32 1
  %t643 = getelementptr i32, ptr %t642, i32 0
  store i32 %t636, ptr %t643
  %t644 = alloca ptr, i32 3
  %t645 = getelementptr ptr, ptr %t644, i32 0
  store ptr %t643, ptr %t645
  %t646 = getelementptr ptr, ptr %t644, i32 1
  store ptr %t639, ptr %t646
  %t647 = getelementptr ptr, ptr %t644, i32 2
  store ptr %t640, ptr %t647
  %t648 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t635, ptr %t641, ptr %t644, ptr %t648, i32 3, i32 0)
  br label %L71
L71:
  br label %bb107
bb107:
  store i32 8, ptr %t28
  %t649 = sub i32 0, 25
  store i32 %t649, ptr %t29
  store float 3.275e1, ptr %t31
  store float 1.375e0, ptr %t33
  store double 7.5e-1, ptr %t1
  store double 1.125e0, ptr %t2
  %t650 = load i32, ptr %t29
  %t651 = icmp slt i32 %t650, 0
  %t652 = sub i32 0, %t650
  %t653 = select i1 %t651, i32 %t652, i32 %t650
  %t654 = load float, ptr %t31
  %t655 = load float, ptr %t33
  %t656 = frem float %t654, %t655
  %t657 = load double, ptr %t1
  %t658 = load double, ptr %t2
  %t659 = call double @llvm.fabs.f64(double %t657)
  %t661 = bitcast double %t658 to i64
  %t662 = and i64 %t661, -9223372036854775808
  %t660 = icmp ne i64 %t662, 0
  %t663 = fsub double 0.0, %t659
  %t664 = select i1 %t660, double %t663, double %t659
  %t665 = fpext float %t656 to double
  %t666 = fmul double %t665, %t664
  %t667 = sitofp i32 %t653 to double
  %t668 = fsub double %t667, %t666
  store double %t668, ptr %t0
  %t669 = load double, ptr %t0
  %t670 = fsub double %t669, 2.415624998e1
  %t671 = fcmp olt double %t670, 0.0
  br i1 %t671, label %L20080, label %arith_if_zero79
arith_if_zero79:
  %t672 = fcmp oeq double %t670, 0.0
  br i1 %t672, label %L10080, label %L40080
L40080:
  %t673 = load double, ptr %t0
  %t674 = fsub double %t673, 2.415625002e1
  %t675 = fcmp olt double %t674, 0.0
  br i1 %t675, label %L10080, label %arith_if_zero80
arith_if_zero80:
  %t676 = fcmp oeq double %t674, 0.0
  br i1 %t676, label %L10080, label %L20080
L10080:
  %t677 = load i32, ptr %t18
  %t678 = add i32 %t677, 1
  store i32 %t678, ptr %t18
  br label %bb117
bb117:
  %t679 = load i32, ptr %t27
  %t680 = load i32, ptr %t28
  %t681 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t682 = alloca i32, i32 1
  %t683 = getelementptr i32, ptr %t682, i32 0
  store i32 %t680, ptr %t683
  %t684 = alloca ptr, i32 1
  %t685 = getelementptr ptr, ptr %t684, i32 0
  store ptr %t683, ptr %t685
  %t686 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t679, ptr %t681, ptr %t684, ptr %t686, i32 1, i32 0)
  br label %bb118
bb118:
  br label %L81
L20080:
  %t687 = load i32, ptr %t19
  %t688 = add i32 %t687, 1
  store i32 %t688, ptr %t19
  br label %bb120
bb120:
  store double 2.415625e1, ptr %t3
  %t689 = load i32, ptr %t27
  %t690 = load i32, ptr %t28
  %t691 = load double, ptr %t0
  %t692 = load double, ptr %t3
  %t693 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t691)
  %t694 = call ptr @col6forge_fmt_d(i32 17, i32 10, i32 0, i32 0, i32 0, double %t692)
  %t695 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t696 = alloca i32, i32 1
  %t697 = getelementptr i32, ptr %t696, i32 0
  store i32 %t690, ptr %t697
  %t698 = alloca ptr, i32 3
  %t699 = getelementptr ptr, ptr %t698, i32 0
  store ptr %t697, ptr %t699
  %t700 = getelementptr ptr, ptr %t698, i32 1
  store ptr %t693, ptr %t700
  %t701 = getelementptr ptr, ptr %t698, i32 2
  store ptr %t694, ptr %t701
  %t702 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t689, ptr %t695, ptr %t698, ptr %t702, i32 3, i32 0)
  br label %L81
L81:
  br label %bb123
bb123:
  store i32 9, ptr %t28
  %t703 = fsub float 0.0, 2.125e0
  %t704 = insertvalue {float, float} undef, float %t703, 0
  %t705 = insertvalue {float, float} %t704, float 5.0e0, 1
  %t706 = extractvalue {float, float} %t705, 0
  %t707 = extractvalue {float, float} %t705, 1
  %t708 = fmul float %t706, %t706
  %t709 = fmul float %t707, %t707
  %t710 = fadd float %t708, %t709
  %t711 = call float @llvm.sqrt.f32(float %t710)
  store float %t711, ptr %t31
  %t712 = load float, ptr %t31
  %t713 = fsub float %t712, 5.432499885559082e0
  %t714 = fcmp olt float %t713, 0.0
  br i1 %t714, label %L20090, label %arith_if_zero81
arith_if_zero81:
  %t715 = fcmp oeq float %t713, 0.0
  br i1 %t715, label %L10090, label %L40090
L40090:
  %t716 = load float, ptr %t31
  %t717 = fsub float %t716, 5.43310022354126e0
  %t718 = fcmp olt float %t717, 0.0
  br i1 %t718, label %L10090, label %arith_if_zero82
arith_if_zero82:
  %t719 = fcmp oeq float %t717, 0.0
  br i1 %t719, label %L10090, label %L20090
L10090:
  %t720 = load i32, ptr %t18
  %t721 = add i32 %t720, 1
  store i32 %t721, ptr %t18
  br label %bb128
bb128:
  %t722 = load i32, ptr %t27
  %t723 = load i32, ptr %t28
  %t724 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t725 = alloca i32, i32 1
  %t726 = getelementptr i32, ptr %t725, i32 0
  store i32 %t723, ptr %t726
  %t727 = alloca ptr, i32 1
  %t728 = getelementptr ptr, ptr %t727, i32 0
  store ptr %t726, ptr %t728
  %t729 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t722, ptr %t724, ptr %t727, ptr %t729, i32 1, i32 0)
  br label %bb129
bb129:
  br label %L91
L20090:
  %t730 = load i32, ptr %t19
  %t731 = add i32 %t730, 1
  store i32 %t731, ptr %t19
  br label %bb131
bb131:
  store float 5.432827949523926e0, ptr %t32
  %t732 = load i32, ptr %t27
  %t733 = load i32, ptr %t28
  %t734 = load float, ptr %t31
  %t735 = load float, ptr %t32
  %t736 = fpext float %t734 to double
  %t737 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t736)
  %t738 = fpext float %t735 to double
  %t739 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t738)
  %t740 = getelementptr [79 x i8], ptr @str16, i32 0, i32 0
  %t741 = alloca i32, i32 1
  %t742 = getelementptr i32, ptr %t741, i32 0
  store i32 %t733, ptr %t742
  %t743 = alloca ptr, i32 3
  %t744 = getelementptr ptr, ptr %t743, i32 0
  store ptr %t742, ptr %t744
  %t745 = getelementptr ptr, ptr %t743, i32 1
  store ptr %t737, ptr %t745
  %t746 = getelementptr ptr, ptr %t743, i32 2
  store ptr %t739, ptr %t746
  %t747 = getelementptr [4 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t732, ptr %t740, ptr %t743, ptr %t747, i32 3, i32 0)
  br label %L91
L91:
  br label %bb134
bb134:
  store i32 10, ptr %t28
  %t748 = insertvalue {float, float} undef, float 2.5e0, 0
  %t749 = insertvalue {float, float} %t748, float 3.5e0, 1
  %t750 = alloca {float, float}
  store {float, float} %t749, ptr %t750
  %t751 = alloca {float, float}
  call void @col6forge_csin_ptr(ptr %t751, ptr %t750)
  %t752 = load {float, float}, ptr %t751
  %t753 = fsub float 0.0, 4.75e0
  %t754 = insertvalue {float, float} undef, float %t753, 0
  %t755 = insertvalue {float, float} %t754, float 1.25e0, 1
  %t756 = alloca {float, float}
  store {float, float} %t755, ptr %t756
  %t757 = alloca {float, float}
  call void @col6forge_ccos_ptr(ptr %t757, ptr %t756)
  %t758 = load {float, float}, ptr %t757
  %t759 = extractvalue {float, float} %t752, 0
  %t760 = extractvalue {float, float} %t752, 1
  %t761 = extractvalue {float, float} %t758, 0
  %t762 = extractvalue {float, float} %t758, 1
  %t763 = fmul float %t759, %t761
  %t764 = fmul float %t760, %t762
  %t765 = fmul float %t759, %t762
  %t766 = fmul float %t760, %t761
  %t767 = fsub float %t763, %t764
  %t768 = fadd float %t765, %t766
  %t769 = insertvalue {float, float} undef, float %t767, 0
  %t770 = insertvalue {float, float} %t769, float %t768, 1
  store {float, float} %t770, ptr %t4
  %t771 = sext i32 1 to i64
  %t772 = sub i64 %t771, 1
  %t773 = mul i64 %t772, 1
  %t774 = add i64 0, %t773
  %t775 = getelementptr float, ptr %t4, i64 %t774
  %t776 = load float, ptr %t775
  %t777 = fadd float %t776, 2.0511999130249023e1
  %t778 = fcmp olt float %t777, 0.0
  br i1 %t778, label %L20100, label %arith_if_zero83
arith_if_zero83:
  %t779 = fcmp oeq float %t777, 0.0
  br i1 %t779, label %L40102, label %L40101
L40101:
  %t780 = sext i32 1 to i64
  %t781 = sub i64 %t780, 1
  %t782 = mul i64 %t781, 1
  %t783 = add i64 0, %t782
  %t784 = getelementptr float, ptr %t4, i64 %t783
  %t785 = load float, ptr %t784
  %t786 = fadd float %t785, 2.0510000228881836e1
  %t787 = fcmp olt float %t786, 0.0
  br i1 %t787, label %L40102, label %arith_if_zero84
arith_if_zero84:
  %t788 = fcmp oeq float %t786, 0.0
  br i1 %t788, label %L40102, label %L20100
L40102:
  %t789 = sext i32 2 to i64
  %t790 = sub i64 %t789, 1
  %t791 = mul i64 %t790, 1
  %t792 = add i64 0, %t791
  %t793 = getelementptr float, ptr %t4, i64 %t792
  %t794 = load float, ptr %t793
  %t795 = fadd float %t794, 1.681999969482422e1
  %t796 = fcmp olt float %t795, 0.0
  br i1 %t796, label %L20100, label %arith_if_zero85
arith_if_zero85:
  %t797 = fcmp oeq float %t795, 0.0
  br i1 %t797, label %L10100, label %L40100
L40100:
  %t798 = sext i32 2 to i64
  %t799 = sub i64 %t798, 1
  %t800 = mul i64 %t799, 1
  %t801 = add i64 0, %t800
  %t802 = getelementptr float, ptr %t4, i64 %t801
  %t803 = load float, ptr %t802
  %t804 = fadd float %t803, 1.6816999435424805e1
  %t805 = fcmp olt float %t804, 0.0
  br i1 %t805, label %L10100, label %arith_if_zero86
arith_if_zero86:
  %t806 = fcmp oeq float %t804, 0.0
  br i1 %t806, label %L10100, label %L20100
L10100:
  %t807 = load i32, ptr %t18
  %t808 = add i32 %t807, 1
  store i32 %t808, ptr %t18
  br label %bb141
bb141:
  %t809 = load i32, ptr %t27
  %t810 = load i32, ptr %t28
  %t811 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t812 = alloca i32, i32 1
  %t813 = getelementptr i32, ptr %t812, i32 0
  store i32 %t810, ptr %t813
  %t814 = alloca ptr, i32 1
  %t815 = getelementptr ptr, ptr %t814, i32 0
  store ptr %t813, ptr %t815
  %t816 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t809, ptr %t811, ptr %t814, ptr %t816, i32 1, i32 0)
  br label %bb142
bb142:
  br label %L101
L20100:
  %t817 = load i32, ptr %t19
  %t818 = add i32 %t817, 1
  store i32 %t818, ptr %t19
  br label %bb144
bb144:
  %t819 = fsub float 0.0, 2.051095962524414e1
  %t820 = fsub float 0.0, 1.681827735900879e1
  %t821 = insertvalue {float, float} undef, float %t819, 0
  %t822 = insertvalue {float, float} %t821, float %t820, 1
  store {float, float} %t822, ptr %t6
  %t823 = load i32, ptr %t27
  %t824 = load i32, ptr %t28
  %t825 = load {float, float}, ptr %t4
  %t826 = extractvalue {float, float} %t825, 0
  %t827 = extractvalue {float, float} %t825, 1
  %t828 = load {float, float}, ptr %t6
  %t829 = extractvalue {float, float} %t828, 0
  %t830 = extractvalue {float, float} %t828, 1
  %t831 = fpext float %t826 to double
  %t832 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t831)
  %t833 = fpext float %t827 to double
  %t834 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t833)
  %t835 = fpext float %t829 to double
  %t836 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t835)
  %t837 = fpext float %t830 to double
  %t838 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t837)
  %t839 = getelementptr [91 x i8], ptr @str18, i32 0, i32 0
  %t840 = alloca i32, i32 1
  %t841 = getelementptr i32, ptr %t840, i32 0
  store i32 %t824, ptr %t841
  %t842 = alloca ptr, i32 5
  %t843 = getelementptr ptr, ptr %t842, i32 0
  store ptr %t841, ptr %t843
  %t844 = getelementptr ptr, ptr %t842, i32 1
  store ptr %t832, ptr %t844
  %t845 = getelementptr ptr, ptr %t842, i32 2
  store ptr %t834, ptr %t845
  %t846 = getelementptr ptr, ptr %t842, i32 3
  store ptr %t836, ptr %t846
  %t847 = getelementptr ptr, ptr %t842, i32 4
  store ptr %t838, ptr %t847
  %t848 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t823, ptr %t839, ptr %t842, ptr %t848, i32 5, i32 0)
  br label %L101
L101:
  br label %bb147
bb147:
  store i32 11, ptr %t28
  store float 2.0e0, ptr %t31
  %t849 = insertvalue {float, float} undef, float 3.125e0, 0
  %t850 = insertvalue {float, float} %t849, float 1.5e0, 1
  store {float, float} %t850, ptr %t5
  store float 3.5e0, ptr %t33
  %t851 = load float, ptr %t31
  %t852 = call float @llvm.sin.f32(float %t851)
  %t853 = load {float, float}, ptr %t5
  %t854 = alloca {float, float}
  store {float, float} %t853, ptr %t854
  %t855 = alloca {float, float}
  call void @col6forge_ccos_ptr(ptr %t855, ptr %t854)
  %t856 = load {float, float}, ptr %t855
  %t857 = insertvalue {float, float} undef, float %t852, 0
  %t858 = insertvalue {float, float} %t857, float 0.0, 1
  %t859 = extractvalue {float, float} %t858, 0
  %t860 = extractvalue {float, float} %t858, 1
  %t861 = extractvalue {float, float} %t856, 0
  %t862 = extractvalue {float, float} %t856, 1
  %t863 = fadd float %t859, %t861
  %t864 = fadd float %t860, %t862
  %t865 = insertvalue {float, float} undef, float %t863, 0
  %t866 = insertvalue {float, float} %t865, float %t864, 1
  %t867 = load float, ptr %t33
  %t868 = call float @tanf(float %t867)
  %t869 = insertvalue {float, float} undef, float %t868, 0
  %t870 = insertvalue {float, float} %t869, float 0.0, 1
  %t871 = extractvalue {float, float} %t866, 0
  %t872 = extractvalue {float, float} %t866, 1
  %t873 = extractvalue {float, float} %t870, 0
  %t874 = extractvalue {float, float} %t870, 1
  %t875 = fadd float %t871, %t873
  %t876 = fadd float %t872, %t874
  %t877 = insertvalue {float, float} undef, float %t875, 0
  %t878 = insertvalue {float, float} %t877, float %t876, 1
  store {float, float} %t878, ptr %t4
  %t879 = sext i32 1 to i64
  %t880 = sub i64 %t879, 1
  %t881 = mul i64 %t880, 1
  %t882 = add i64 0, %t881
  %t883 = getelementptr float, ptr %t4, i64 %t882
  %t884 = load float, ptr %t883
  %t885 = fadd float %t884, 1.0683000087738037e0
  %t886 = fcmp olt float %t885, 0.0
  br i1 %t886, label %L20110, label %arith_if_zero87
arith_if_zero87:
  %t887 = fcmp oeq float %t885, 0.0
  br i1 %t887, label %L40112, label %L40111
L40111:
  %t888 = sext i32 1 to i64
  %t889 = sub i64 %t888, 1
  %t890 = mul i64 %t889, 1
  %t891 = add i64 0, %t890
  %t892 = getelementptr float, ptr %t4, i64 %t891
  %t893 = load float, ptr %t892
  %t894 = fadd float %t893, 1.0680999755859375e0
  %t895 = fcmp olt float %t894, 0.0
  br i1 %t895, label %L40112, label %arith_if_zero88
arith_if_zero88:
  %t896 = fcmp oeq float %t894, 0.0
  br i1 %t896, label %L40112, label %L20110
L40112:
  %t897 = sext i32 2 to i64
  %t898 = sub i64 %t897, 1
  %t899 = mul i64 %t898, 1
  %t900 = add i64 0, %t899
  %t901 = getelementptr float, ptr %t4, i64 %t900
  %t902 = load float, ptr %t901
  %t903 = fadd float %t902, 3.533099964261055e-2
  %t904 = fcmp olt float %t903, 0.0
  br i1 %t904, label %L20110, label %arith_if_zero89
arith_if_zero89:
  %t905 = fcmp oeq float %t903, 0.0
  br i1 %t905, label %L10110, label %L40110
L40110:
  %t906 = sext i32 2 to i64
  %t907 = sub i64 %t906, 1
  %t908 = mul i64 %t907, 1
  %t909 = add i64 0, %t908
  %t910 = getelementptr float, ptr %t4, i64 %t909
  %t911 = load float, ptr %t910
  %t912 = fadd float %t911, 3.532699868083e-2
  %t913 = fcmp olt float %t912, 0.0
  br i1 %t913, label %L10110, label %arith_if_zero90
arith_if_zero90:
  %t914 = fcmp oeq float %t912, 0.0
  br i1 %t914, label %L10110, label %L20110
L10110:
  %t915 = load i32, ptr %t18
  %t916 = add i32 %t915, 1
  store i32 %t916, ptr %t18
  br label %bb157
bb157:
  %t917 = load i32, ptr %t27
  %t918 = load i32, ptr %t28
  %t919 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t920 = alloca i32, i32 1
  %t921 = getelementptr i32, ptr %t920, i32 0
  store i32 %t918, ptr %t921
  %t922 = alloca ptr, i32 1
  %t923 = getelementptr ptr, ptr %t922, i32 0
  store ptr %t921, ptr %t923
  %t924 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t917, ptr %t919, ptr %t922, ptr %t924, i32 1, i32 0)
  br label %bb158
bb158:
  br label %L111
L20110:
  %t925 = load i32, ptr %t19
  %t926 = add i32 %t925, 1
  store i32 %t926, ptr %t19
  br label %bb160
bb160:
  %t927 = fsub float 0.0, 1.0682029724121094e0
  %t928 = fsub float 0.0, 3.532880172133446e-2
  %t929 = insertvalue {float, float} undef, float %t927, 0
  %t930 = insertvalue {float, float} %t929, float %t928, 1
  store {float, float} %t930, ptr %t6
  %t931 = load i32, ptr %t27
  %t932 = load i32, ptr %t28
  %t933 = load {float, float}, ptr %t4
  %t934 = extractvalue {float, float} %t933, 0
  %t935 = extractvalue {float, float} %t933, 1
  %t936 = load {float, float}, ptr %t6
  %t937 = extractvalue {float, float} %t936, 0
  %t938 = extractvalue {float, float} %t936, 1
  %t939 = fpext float %t934 to double
  %t940 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t939)
  %t941 = fpext float %t935 to double
  %t942 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t941)
  %t943 = fpext float %t937 to double
  %t944 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t943)
  %t945 = fpext float %t938 to double
  %t946 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t945)
  %t947 = getelementptr [91 x i8], ptr @str18, i32 0, i32 0
  %t948 = alloca i32, i32 1
  %t949 = getelementptr i32, ptr %t948, i32 0
  store i32 %t932, ptr %t949
  %t950 = alloca ptr, i32 5
  %t951 = getelementptr ptr, ptr %t950, i32 0
  store ptr %t949, ptr %t951
  %t952 = getelementptr ptr, ptr %t950, i32 1
  store ptr %t940, ptr %t952
  %t953 = getelementptr ptr, ptr %t950, i32 2
  store ptr %t942, ptr %t953
  %t954 = getelementptr ptr, ptr %t950, i32 3
  store ptr %t944, ptr %t954
  %t955 = getelementptr ptr, ptr %t950, i32 4
  store ptr %t946, ptr %t955
  %t956 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t931, ptr %t947, ptr %t950, ptr %t956, i32 5, i32 0)
  br label %L111
L111:
  br label %bb163
bb163:
  store i32 12, ptr %t28
  %t957 = sub i32 0, 2
  %t958 = icmp slt i32 %t957, 0
  %t959 = sub i32 0, %t957
  %t960 = select i1 %t958, i32 %t959, i32 %t957
  %t961 = frem float 1.725e1, 3.125e0
  %t962 = sitofp i32 %t960 to float
  %t963 = fmul float %t962, %t961
  %t964 = call float @llvm.sin.f32(float 3.125e0)
  %t965 = fadd float %t963, %t964
  %t966 = fsub float 0.0, 3.75e-1
  %t967 = insertvalue {float, float} undef, float %t966, 0
  %t968 = insertvalue {float, float} %t967, float 1.625e0, 1
  %t969 = alloca {float, float}
  store {float, float} %t968, ptr %t969
  %t970 = alloca {float, float}
  call void @col6forge_ccos_ptr(ptr %t970, ptr %t969)
  %t971 = load {float, float}, ptr %t970
  %t972 = insertvalue {float, float} undef, float %t965, 0
  %t973 = insertvalue {float, float} %t972, float 0.0, 1
  %t974 = extractvalue {float, float} %t973, 0
  %t975 = extractvalue {float, float} %t973, 1
  %t976 = extractvalue {float, float} %t971, 0
  %t977 = extractvalue {float, float} %t971, 1
  %t978 = fsub float %t974, %t976
  %t979 = fsub float %t975, %t977
  %t980 = insertvalue {float, float} undef, float %t978, 0
  %t981 = insertvalue {float, float} %t980, float %t979, 1
  store {float, float} %t981, ptr %t4
  %t982 = sext i32 1 to i64
  %t983 = sub i64 %t982, 1
  %t984 = mul i64 %t983, 1
  %t985 = add i64 0, %t984
  %t986 = getelementptr float, ptr %t4, i64 %t985
  %t987 = load float, ptr %t986
  %t988 = fsub float %t987, 8.121799826622009e-1
  %t989 = fcmp olt float %t988, 0.0
  br i1 %t989, label %L20120, label %arith_if_zero91
arith_if_zero91:
  %t990 = fcmp oeq float %t988, 0.0
  br i1 %t990, label %L40122, label %L40121
L40121:
  %t991 = sext i32 1 to i64
  %t992 = sub i64 %t991, 1
  %t993 = mul i64 %t992, 1
  %t994 = add i64 0, %t993
  %t995 = getelementptr float, ptr %t4, i64 %t994
  %t996 = load float, ptr %t995
  %t997 = fsub float %t996, 8.122699856758118e-1
  %t998 = fcmp olt float %t997, 0.0
  br i1 %t998, label %L40122, label %arith_if_zero92
arith_if_zero92:
  %t999 = fcmp oeq float %t997, 0.0
  br i1 %t999, label %L40122, label %L20120
L40122:
  %t1000 = sext i32 2 to i64
  %t1001 = sub i64 %t1000, 1
  %t1002 = mul i64 %t1001, 1
  %t1003 = add i64 0, %t1002
  %t1004 = getelementptr float, ptr %t4, i64 %t1003
  %t1005 = load float, ptr %t1004
  %t1006 = fadd float %t1005, 8.94029974937439e-1
  %t1007 = fcmp olt float %t1006, 0.0
  br i1 %t1007, label %L20120, label %arith_if_zero93
arith_if_zero93:
  %t1008 = fcmp oeq float %t1006, 0.0
  br i1 %t1008, label %L10120, label %L40120
L40120:
  %t1009 = sext i32 2 to i64
  %t1010 = sub i64 %t1009, 1
  %t1011 = mul i64 %t1010, 1
  %t1012 = add i64 0, %t1011
  %t1013 = getelementptr float, ptr %t4, i64 %t1012
  %t1014 = load float, ptr %t1013
  %t1015 = fadd float %t1014, 8.939300179481506e-1
  %t1016 = fcmp olt float %t1015, 0.0
  br i1 %t1016, label %L10120, label %arith_if_zero94
arith_if_zero94:
  %t1017 = fcmp oeq float %t1015, 0.0
  br i1 %t1017, label %L10120, label %L20120
L10120:
  %t1018 = load i32, ptr %t18
  %t1019 = add i32 %t1018, 1
  store i32 %t1019, ptr %t18
  br label %bb170
bb170:
  %t1020 = load i32, ptr %t27
  %t1021 = load i32, ptr %t28
  %t1022 = getelementptr [19 x i8], ptr @str13, i32 0, i32 0
  %t1023 = alloca i32, i32 1
  %t1024 = getelementptr i32, ptr %t1023, i32 0
  store i32 %t1021, ptr %t1024
  %t1025 = alloca ptr, i32 1
  %t1026 = getelementptr ptr, ptr %t1025, i32 0
  store ptr %t1024, ptr %t1026
  %t1027 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1020, ptr %t1022, ptr %t1025, ptr %t1027, i32 1, i32 0)
  br label %bb171
bb171:
  br label %L121
L20120:
  %t1028 = load i32, ptr %t19
  %t1029 = add i32 %t1028, 1
  store i32 %t1029, ptr %t19
  br label %bb173
bb173:
  %t1030 = fsub float 0.0, 8.939809799194336e-1
  %t1031 = insertvalue {float, float} undef, float 8.122242093086243e-1, 0
  %t1032 = insertvalue {float, float} %t1031, float %t1030, 1
  store {float, float} %t1032, ptr %t6
  %t1033 = load i32, ptr %t27
  %t1034 = load i32, ptr %t28
  %t1035 = load {float, float}, ptr %t4
  %t1036 = extractvalue {float, float} %t1035, 0
  %t1037 = extractvalue {float, float} %t1035, 1
  %t1038 = load {float, float}, ptr %t6
  %t1039 = extractvalue {float, float} %t1038, 0
  %t1040 = extractvalue {float, float} %t1038, 1
  %t1041 = fpext float %t1036 to double
  %t1042 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t1041)
  %t1043 = fpext float %t1037 to double
  %t1044 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t1043)
  %t1045 = fpext float %t1039 to double
  %t1046 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t1045)
  %t1047 = fpext float %t1040 to double
  %t1048 = call ptr @col6forge_fmt_f(i32 12, i32 5, i32 0, double %t1047)
  %t1049 = getelementptr [91 x i8], ptr @str18, i32 0, i32 0
  %t1050 = alloca i32, i32 1
  %t1051 = getelementptr i32, ptr %t1050, i32 0
  store i32 %t1034, ptr %t1051
  %t1052 = alloca ptr, i32 5
  %t1053 = getelementptr ptr, ptr %t1052, i32 0
  store ptr %t1051, ptr %t1053
  %t1054 = getelementptr ptr, ptr %t1052, i32 1
  store ptr %t1042, ptr %t1054
  %t1055 = getelementptr ptr, ptr %t1052, i32 2
  store ptr %t1044, ptr %t1055
  %t1056 = getelementptr ptr, ptr %t1052, i32 3
  store ptr %t1046, ptr %t1056
  %t1057 = getelementptr ptr, ptr %t1052, i32 4
  store ptr %t1048, ptr %t1057
  %t1058 = getelementptr [6 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1033, ptr %t1049, ptr %t1052, ptr %t1058, i32 5, i32 0)
  br label %L121
L121:
  br label %bb176
bb176:
  %t1059 = load i32, ptr %t18
  %t1060 = load i32, ptr %t19
  %t1061 = add i32 %t1059, %t1060
  %t1062 = load i32, ptr %t20
  %t1063 = add i32 %t1061, %t1062
  %t1064 = load i32, ptr %t21
  %t1065 = add i32 %t1063, %t1064
  store i32 %t1065, ptr %t23
  %t1066 = load i32, ptr %t26
  %t1067 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1066, ptr %t1067, ptr null, ptr null, i32 0, i32 0)
  br label %bb178
bb178:
  %t1068 = load i32, ptr %t26
  %t1069 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1068, ptr %t1069, ptr null, ptr null, i32 0, i32 0)
  br label %bb179
bb179:
  %t1070 = load i32, ptr %t26
  %t1071 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1070, ptr %t1071, ptr null, ptr null, i32 0, i32 0)
  br label %bb180
bb180:
  %t1072 = load i32, ptr %t26
  %t1073 = load i32, ptr %t18
  %t1074 = getelementptr [40 x i8], ptr @str20, i32 0, i32 0
  %t1075 = alloca i32, i32 1
  %t1076 = getelementptr i32, ptr %t1075, i32 0
  store i32 %t1073, ptr %t1076
  %t1077 = alloca ptr, i32 1
  %t1078 = getelementptr ptr, ptr %t1077, i32 0
  store ptr %t1076, ptr %t1078
  %t1079 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1072, ptr %t1074, ptr %t1077, ptr %t1079, i32 1, i32 0)
  br label %bb181
bb181:
  %t1080 = load i32, ptr %t26
  %t1081 = load i32, ptr %t19
  %t1082 = getelementptr [40 x i8], ptr @str21, i32 0, i32 0
  %t1083 = alloca i32, i32 1
  %t1084 = getelementptr i32, ptr %t1083, i32 0
  store i32 %t1081, ptr %t1084
  %t1085 = alloca ptr, i32 1
  %t1086 = getelementptr ptr, ptr %t1085, i32 0
  store ptr %t1084, ptr %t1086
  %t1087 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1080, ptr %t1082, ptr %t1085, ptr %t1087, i32 1, i32 0)
  br label %bb182
bb182:
  %t1088 = load i32, ptr %t26
  %t1089 = load i32, ptr %t20
  %t1090 = getelementptr [41 x i8], ptr @str22, i32 0, i32 0
  %t1091 = alloca i32, i32 1
  %t1092 = getelementptr i32, ptr %t1091, i32 0
  store i32 %t1089, ptr %t1092
  %t1093 = alloca ptr, i32 1
  %t1094 = getelementptr ptr, ptr %t1093, i32 0
  store ptr %t1092, ptr %t1094
  %t1095 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1088, ptr %t1090, ptr %t1093, ptr %t1095, i32 1, i32 0)
  br label %bb183
bb183:
  %t1096 = load i32, ptr %t26
  %t1097 = load i32, ptr %t21
  %t1098 = getelementptr [52 x i8], ptr @str23, i32 0, i32 0
  %t1099 = alloca i32, i32 1
  %t1100 = getelementptr i32, ptr %t1099, i32 0
  store i32 %t1097, ptr %t1100
  %t1101 = alloca ptr, i32 1
  %t1102 = getelementptr ptr, ptr %t1101, i32 0
  store ptr %t1100, ptr %t1102
  %t1103 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1096, ptr %t1098, ptr %t1101, ptr %t1103, i32 1, i32 0)
  br label %bb184
bb184:
  %t1104 = load i32, ptr %t26
  %t1105 = load i32, ptr %t23
  %t1106 = load i32, ptr %t23
  %t1107 = load i32, ptr %t22
  %t1108 = getelementptr [49 x i8], ptr @str24, i32 0, i32 0
  %t1109 = alloca i32, i32 2
  %t1110 = getelementptr i32, ptr %t1109, i32 0
  store i32 %t1106, ptr %t1110
  %t1111 = getelementptr i32, ptr %t1109, i32 1
  store i32 %t1107, ptr %t1111
  %t1112 = alloca ptr, i32 2
  %t1113 = getelementptr ptr, ptr %t1112, i32 0
  store ptr %t1110, ptr %t1113
  %t1114 = getelementptr ptr, ptr %t1112, i32 1
  store ptr %t1111, ptr %t1114
  %t1115 = getelementptr [3 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1104, ptr %t1108, ptr %t1112, ptr %t1115, i32 2, i32 0)
  br label %bb185
bb185:
  %t1116 = load i32, ptr %t26
  %t1117 = getelementptr [49 x i8], ptr @str26, i32 0, i32 0
  %t1118 = alloca i32, i32 4
  %t1119 = getelementptr i32, ptr %t1118, i32 0
  store i32 5, ptr %t1119
  %t1120 = getelementptr i32, ptr %t1118, i32 1
  store i32 5, ptr %t1120
  %t1121 = getelementptr i32, ptr %t1118, i32 2
  store i32 5, ptr %t1121
  %t1122 = getelementptr i32, ptr %t1118, i32 3
  store i32 5, ptr %t1122
  %t1123 = alloca ptr, i32 6
  %t1124 = getelementptr ptr, ptr %t1123, i32 0
  store ptr %t1119, ptr %t1124
  %t1125 = getelementptr ptr, ptr %t1123, i32 1
  store ptr %t1120, ptr %t1125
  %t1126 = getelementptr ptr, ptr %t1123, i32 2
  store ptr %t11, ptr %t1126
  %t1127 = getelementptr ptr, ptr %t1123, i32 3
  store ptr %t1121, ptr %t1127
  %t1128 = getelementptr ptr, ptr %t1123, i32 4
  store ptr %t1122, ptr %t1128
  %t1129 = getelementptr ptr, ptr %t1123, i32 5
  store ptr %t11, ptr %t1129
  %t1130 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1116, ptr %t1117, ptr %t1123, ptr %t1130, i32 6, i32 0)
  br label %bb186
bb186:
  %t1131 = load i32, ptr %t26
  %t1132 = getelementptr [44 x i8], ptr @str27, i32 0, i32 0
  %t1133 = alloca i32, i32 8
  %t1134 = getelementptr i32, ptr %t1133, i32 0
  store i32 13, ptr %t1134
  %t1135 = getelementptr i32, ptr %t1133, i32 1
  store i32 13, ptr %t1135
  %t1136 = getelementptr i32, ptr %t1133, i32 2
  store i32 20, ptr %t1136
  %t1137 = getelementptr i32, ptr %t1133, i32 3
  store i32 20, ptr %t1137
  %t1138 = getelementptr i32, ptr %t1133, i32 4
  store i32 10, ptr %t1138
  %t1139 = getelementptr i32, ptr %t1133, i32 5
  store i32 10, ptr %t1139
  %t1140 = getelementptr i32, ptr %t1133, i32 6
  store i32 13, ptr %t1140
  %t1141 = getelementptr i32, ptr %t1133, i32 7
  store i32 13, ptr %t1141
  %t1142 = alloca ptr, i32 12
  %t1143 = getelementptr ptr, ptr %t1142, i32 0
  store ptr %t1134, ptr %t1143
  %t1144 = getelementptr ptr, ptr %t1142, i32 1
  store ptr %t1135, ptr %t1144
  %t1145 = getelementptr ptr, ptr %t1142, i32 2
  store ptr %t15, ptr %t1145
  %t1146 = getelementptr ptr, ptr %t1142, i32 3
  store ptr %t1136, ptr %t1146
  %t1147 = getelementptr ptr, ptr %t1142, i32 4
  store ptr %t1137, ptr %t1147
  %t1148 = getelementptr ptr, ptr %t1142, i32 5
  store ptr %t13, ptr %t1148
  %t1149 = getelementptr ptr, ptr %t1142, i32 6
  store ptr %t1138, ptr %t1149
  %t1150 = getelementptr ptr, ptr %t1142, i32 7
  store ptr %t1139, ptr %t1150
  %t1151 = getelementptr ptr, ptr %t1142, i32 8
  store ptr %t14, ptr %t1151
  %t1152 = getelementptr ptr, ptr %t1142, i32 9
  store ptr %t1140, ptr %t1152
  %t1153 = getelementptr ptr, ptr %t1142, i32 10
  store ptr %t1141, ptr %t1153
  %t1154 = getelementptr ptr, ptr %t1142, i32 11
  store ptr %t17, ptr %t1154
  %t1155 = getelementptr [13 x i8], ptr @str28, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1131, ptr %t1132, ptr %t1142, ptr %t1155, i32 12, i32 0)
  br label %bb187
bb187:
  %t1156 = load i32, ptr %t26
  %t1157 = getelementptr [79 x i8], ptr @str29, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1156, ptr %t1157, ptr null, ptr null, i32 0, i32 0)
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
  br label %bb228
bb228:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
exit:
  ret void
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@str2 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str3 = private unnamed_addr constant [34 x i8] c"                      %*.*s%*.*s\0A\00", align 1
@str4 = private unnamed_addr constant [7 x i8] c"iisiis\00", align 1
@str5 = private unnamed_addr constant [50 x i8] c" \0A *%*.*sBEGIN*            TEST RESULTS - %*.*s\0A\0A\00", align 1
@str6 = private unnamed_addr constant [52 x i8] c"         TEST DATE*TIME= %*.*s  -  COMPILER= %*.*s\0A\00", align 1
@str7 = private unnamed_addr constant [109 x i8] c" \0A YGEN3 - (208) GENERIC FUNCTIONS --\0A\0A  ABS, MOD, SIGN, SIN, COS, TAN, SINH, COSH, TANH\0A\0A  ANS REF. - 15.3\0A\00", align 1
@str8 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str9 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str10 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str11 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str14 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@str15 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str16 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %s\0A                 CORRECT=  %s\0A\00", align 1
@str17 = private unnamed_addr constant [4 x i8] c"iss\00", align 1
@str18 = private unnamed_addr constant [91 x i8] c"   %3d     FAIL  \0A                 COMPUTED= (%s, %s)\0A                 CORRECT=  (%s, %s)\0A\00", align 1
@str19 = private unnamed_addr constant [6 x i8] c"issss\00", align 1
@str20 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@str21 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@str22 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@str23 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@str24 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
@str25 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str26 = private unnamed_addr constant [49 x i8] c" \0A *%*.*sEND*              END OF TEST - %*.*s\0A\0A\00", align 1
@str27 = private unnamed_addr constant [44 x i8] c" %*.*s             %*.*s   *   %*.*s/%*.*s\0A\00", align 1
@str28 = private unnamed_addr constant [13 x i8] c"iisiisiisiis\00", align 1
@str29 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
define i32 @main() {
entry:
  call void @fm831_()
  ret i32 0
}
declare float @llvm.fabs.f32(float)
declare double @llvm.powi.f64(double, i32)
declare ptr @col6forge_fmt_e(i32, i32, i32, i32, i32, double)
declare i32 @llvm.abs.i32(i32, i1)
declare double @tanh(double)
declare float @llvm.sqrt.f32(float)
declare double @llvm.cos.f64(double)
declare ptr @col6forge_fmt_d(i32, i32, i32, i32, i32, double)
declare float @llvm.sin.f32(float)
declare void @exit(i32)
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare double @llvm.sin.f64(double)
declare double @cosh(double)
declare void @col6forge_csin_ptr(ptr, ptr)
declare void @col6forge_ccos_ptr(ptr, ptr)
declare float @tanf(float)
declare double @llvm.fabs.f64(double)
declare double @sinh(double)
declare ptr @col6forge_fmt_f(i32, i32, i32, double)
declare double @tan(double)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
