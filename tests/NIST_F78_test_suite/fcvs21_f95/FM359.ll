; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM359.f"
@fmt_fm359_16101 = private unnamed_addr constant [110 x i8] c" \0A\0A  XSIGN - (161) INTRINSIC FUNCTIONS-- \0A\0A            SIGN, ISIGN (TRANSFER OF SIGN)\0A\0A  SUBSET REF. - 15.3 \0A\00", align 1
@fmt_fm359_16102 = private unnamed_addr constant [23 x i8] c"\0A        TEST OF SIGN\0A\00", align 1
@fmt_fm359_16104 = private unnamed_addr constant [24 x i8] c"\0A        TEST OF ISIGN\0A\00", align 1
@fmt_fm359_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm359_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm359_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm359_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm359_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm359_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm359_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm359_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm359_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm359_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm359_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm359_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm359_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm359_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm359_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm359_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm359_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm359_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm359_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm359_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm359_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm359_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm359_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm359_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm359_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm359_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm359_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm359_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm359_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm359_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm359_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm359_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm359_() {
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
  %t21 = alloca float
  %t22 = alloca float
  %t23 = alloca float
  %t24 = alloca float
  %t25 = alloca float
  %t26 = alloca i32
  %t27 = alloca i32
  %t28 = alloca i32
  %t29 = alloca i32
  %t30 = alloca i32
  br label %bb0
bb0:
  %t31 = alloca i8, i32 13
  %t32 = getelementptr i8, ptr %t31, i32 0
  store i8 86, ptr %t32
  %t33 = getelementptr i8, ptr %t31, i32 1
  store i8 69, ptr %t33
  %t34 = getelementptr i8, ptr %t31, i32 2
  store i8 82, ptr %t34
  %t35 = getelementptr i8, ptr %t31, i32 3
  store i8 83, ptr %t35
  %t36 = getelementptr i8, ptr %t31, i32 4
  store i8 73, ptr %t36
  %t37 = getelementptr i8, ptr %t31, i32 5
  store i8 79, ptr %t37
  %t38 = getelementptr i8, ptr %t31, i32 6
  store i8 78, ptr %t38
  %t39 = getelementptr i8, ptr %t31, i32 7
  store i8 32, ptr %t39
  %t40 = getelementptr i8, ptr %t31, i32 8
  store i8 50, ptr %t40
  %t41 = getelementptr i8, ptr %t31, i32 9
  store i8 46, ptr %t41
  %t42 = getelementptr i8, ptr %t31, i32 10
  store i8 49, ptr %t42
  %t43 = getelementptr i8, ptr %t31, i32 11
  store i8 32, ptr %t43
  %t44 = getelementptr i8, ptr %t31, i32 12
  store i8 32, ptr %t44
  %t45 = alloca i32
  store i32 0, ptr %t45
  br label %str_loop_cond0
str_loop_cond0:
  %t46 = load i32, ptr %t45
  %t47 = icmp slt i32 %t46, 13
  br i1 %t47, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t48 = icmp slt i32 %t46, 13
  br i1 %t48, label %str_copy2, label %str_pad3
str_copy2:
  %t49 = getelementptr i8, ptr %t31, i32 %t46
  %t50 = load i8, ptr %t49
  %t51 = getelementptr i8, ptr %t0, i32 %t46
  store i8 %t50, ptr %t51
  br label %str_loop_inc4
str_pad3:
  %t52 = getelementptr i8, ptr %t0, i32 %t46
  store i8 32, ptr %t52
  br label %str_loop_inc4
str_loop_inc4:
  %t53 = add i32 %t46, 1
  store i32 %t53, ptr %t45
  br label %str_loop_cond0
str_loop_end5:
  %t54 = alloca i8, i32 17
  %t55 = getelementptr i8, ptr %t54, i32 0
  store i8 57, ptr %t55
  %t56 = getelementptr i8, ptr %t54, i32 1
  store i8 51, ptr %t56
  %t57 = getelementptr i8, ptr %t54, i32 2
  store i8 47, ptr %t57
  %t58 = getelementptr i8, ptr %t54, i32 3
  store i8 49, ptr %t58
  %t59 = getelementptr i8, ptr %t54, i32 4
  store i8 48, ptr %t59
  %t60 = getelementptr i8, ptr %t54, i32 5
  store i8 47, ptr %t60
  %t61 = getelementptr i8, ptr %t54, i32 6
  store i8 50, ptr %t61
  %t62 = getelementptr i8, ptr %t54, i32 7
  store i8 49, ptr %t62
  %t63 = getelementptr i8, ptr %t54, i32 8
  store i8 42, ptr %t63
  %t64 = getelementptr i8, ptr %t54, i32 9
  store i8 50, ptr %t64
  %t65 = getelementptr i8, ptr %t54, i32 10
  store i8 49, ptr %t65
  %t66 = getelementptr i8, ptr %t54, i32 11
  store i8 46, ptr %t66
  %t67 = getelementptr i8, ptr %t54, i32 12
  store i8 48, ptr %t67
  %t68 = getelementptr i8, ptr %t54, i32 13
  store i8 50, ptr %t68
  %t69 = getelementptr i8, ptr %t54, i32 14
  store i8 46, ptr %t69
  %t70 = getelementptr i8, ptr %t54, i32 15
  store i8 48, ptr %t70
  %t71 = getelementptr i8, ptr %t54, i32 16
  store i8 48, ptr %t71
  %t72 = alloca i32
  store i32 0, ptr %t72
  br label %str_loop_cond6
str_loop_cond6:
  %t73 = load i32, ptr %t72
  %t74 = icmp slt i32 %t73, 17
  br i1 %t74, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t75 = icmp slt i32 %t73, 17
  br i1 %t75, label %str_copy8, label %str_pad9
str_copy8:
  %t76 = getelementptr i8, ptr %t54, i32 %t73
  %t77 = load i8, ptr %t76
  %t78 = getelementptr i8, ptr %t1, i32 %t73
  store i8 %t77, ptr %t78
  br label %str_loop_inc10
str_pad9:
  %t79 = getelementptr i8, ptr %t1, i32 %t73
  store i8 32, ptr %t79
  br label %str_loop_inc10
str_loop_inc10:
  %t80 = add i32 %t73, 1
  store i32 %t80, ptr %t72
  br label %str_loop_cond6
str_loop_end11:
  %t81 = alloca i8, i32 13
  %t82 = getelementptr i8, ptr %t81, i32 0
  store i8 42, ptr %t82
  %t83 = getelementptr i8, ptr %t81, i32 1
  store i8 78, ptr %t83
  %t84 = getelementptr i8, ptr %t81, i32 2
  store i8 79, ptr %t84
  %t85 = getelementptr i8, ptr %t81, i32 3
  store i8 32, ptr %t85
  %t86 = getelementptr i8, ptr %t81, i32 4
  store i8 68, ptr %t86
  %t87 = getelementptr i8, ptr %t81, i32 5
  store i8 65, ptr %t87
  %t88 = getelementptr i8, ptr %t81, i32 6
  store i8 84, ptr %t88
  %t89 = getelementptr i8, ptr %t81, i32 7
  store i8 69, ptr %t89
  %t90 = getelementptr i8, ptr %t81, i32 8
  store i8 42, ptr %t90
  %t91 = getelementptr i8, ptr %t81, i32 9
  store i8 84, ptr %t91
  %t92 = getelementptr i8, ptr %t81, i32 10
  store i8 73, ptr %t92
  %t93 = getelementptr i8, ptr %t81, i32 11
  store i8 77, ptr %t93
  %t94 = getelementptr i8, ptr %t81, i32 12
  store i8 69, ptr %t94
  %t95 = alloca i32
  store i32 0, ptr %t95
  br label %str_loop_cond12
str_loop_cond12:
  %t96 = load i32, ptr %t95
  %t97 = icmp slt i32 %t96, 17
  br i1 %t97, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t98 = icmp slt i32 %t96, 13
  br i1 %t98, label %str_copy14, label %str_pad15
str_copy14:
  %t99 = getelementptr i8, ptr %t81, i32 %t96
  %t100 = load i8, ptr %t99
  %t101 = getelementptr i8, ptr %t2, i32 %t96
  store i8 %t100, ptr %t101
  br label %str_loop_inc16
str_pad15:
  %t102 = getelementptr i8, ptr %t2, i32 %t96
  store i8 32, ptr %t102
  br label %str_loop_inc16
str_loop_inc16:
  %t103 = add i32 %t96, 1
  store i32 %t103, ptr %t95
  br label %str_loop_cond12
str_loop_end17:
  %t104 = alloca i8, i32 16
  %t105 = getelementptr i8, ptr %t104, i32 0
  store i8 42, ptr %t105
  %t106 = getelementptr i8, ptr %t104, i32 1
  store i8 78, ptr %t106
  %t107 = getelementptr i8, ptr %t104, i32 2
  store i8 79, ptr %t107
  %t108 = getelementptr i8, ptr %t104, i32 3
  store i8 78, ptr %t108
  %t109 = getelementptr i8, ptr %t104, i32 4
  store i8 69, ptr %t109
  %t110 = getelementptr i8, ptr %t104, i32 5
  store i8 32, ptr %t110
  %t111 = getelementptr i8, ptr %t104, i32 6
  store i8 83, ptr %t111
  %t112 = getelementptr i8, ptr %t104, i32 7
  store i8 80, ptr %t112
  %t113 = getelementptr i8, ptr %t104, i32 8
  store i8 69, ptr %t113
  %t114 = getelementptr i8, ptr %t104, i32 9
  store i8 67, ptr %t114
  %t115 = getelementptr i8, ptr %t104, i32 10
  store i8 73, ptr %t115
  %t116 = getelementptr i8, ptr %t104, i32 11
  store i8 70, ptr %t116
  %t117 = getelementptr i8, ptr %t104, i32 12
  store i8 73, ptr %t117
  %t118 = getelementptr i8, ptr %t104, i32 13
  store i8 69, ptr %t118
  %t119 = getelementptr i8, ptr %t104, i32 14
  store i8 68, ptr %t119
  %t120 = getelementptr i8, ptr %t104, i32 15
  store i8 42, ptr %t120
  %t121 = alloca i32
  store i32 0, ptr %t121
  br label %str_loop_cond18
str_loop_cond18:
  %t122 = load i32, ptr %t121
  %t123 = icmp slt i32 %t122, 20
  br i1 %t123, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t124 = icmp slt i32 %t122, 16
  br i1 %t124, label %str_copy20, label %str_pad21
str_copy20:
  %t125 = getelementptr i8, ptr %t104, i32 %t122
  %t126 = load i8, ptr %t125
  %t127 = getelementptr i8, ptr %t4, i32 %t122
  store i8 %t126, ptr %t127
  br label %str_loop_inc22
str_pad21:
  %t128 = getelementptr i8, ptr %t4, i32 %t122
  store i8 32, ptr %t128
  br label %str_loop_inc22
str_loop_inc22:
  %t129 = add i32 %t122, 1
  store i32 %t129, ptr %t121
  br label %str_loop_cond18
str_loop_end23:
  %t130 = alloca i8, i32 17
  %t131 = getelementptr i8, ptr %t130, i32 0
  store i8 42, ptr %t131
  %t132 = getelementptr i8, ptr %t130, i32 1
  store i8 78, ptr %t132
  %t133 = getelementptr i8, ptr %t130, i32 2
  store i8 79, ptr %t133
  %t134 = getelementptr i8, ptr %t130, i32 3
  store i8 32, ptr %t134
  %t135 = getelementptr i8, ptr %t130, i32 4
  store i8 67, ptr %t135
  %t136 = getelementptr i8, ptr %t130, i32 5
  store i8 79, ptr %t136
  %t137 = getelementptr i8, ptr %t130, i32 6
  store i8 77, ptr %t137
  %t138 = getelementptr i8, ptr %t130, i32 7
  store i8 80, ptr %t138
  %t139 = getelementptr i8, ptr %t130, i32 8
  store i8 65, ptr %t139
  %t140 = getelementptr i8, ptr %t130, i32 9
  store i8 78, ptr %t140
  %t141 = getelementptr i8, ptr %t130, i32 10
  store i8 89, ptr %t141
  %t142 = getelementptr i8, ptr %t130, i32 11
  store i8 32, ptr %t142
  %t143 = getelementptr i8, ptr %t130, i32 12
  store i8 78, ptr %t143
  %t144 = getelementptr i8, ptr %t130, i32 13
  store i8 65, ptr %t144
  %t145 = getelementptr i8, ptr %t130, i32 14
  store i8 77, ptr %t145
  %t146 = getelementptr i8, ptr %t130, i32 15
  store i8 69, ptr %t146
  %t147 = getelementptr i8, ptr %t130, i32 16
  store i8 42, ptr %t147
  %t148 = alloca i32
  store i32 0, ptr %t148
  br label %str_loop_cond24
str_loop_cond24:
  %t149 = load i32, ptr %t148
  %t150 = icmp slt i32 %t149, 20
  br i1 %t150, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t151 = icmp slt i32 %t149, 17
  br i1 %t151, label %str_copy26, label %str_pad27
str_copy26:
  %t152 = getelementptr i8, ptr %t130, i32 %t149
  %t153 = load i8, ptr %t152
  %t154 = getelementptr i8, ptr %t5, i32 %t149
  store i8 %t153, ptr %t154
  br label %str_loop_inc28
str_pad27:
  %t155 = getelementptr i8, ptr %t5, i32 %t149
  store i8 32, ptr %t155
  br label %str_loop_inc28
str_loop_inc28:
  %t156 = add i32 %t149, 1
  store i32 %t156, ptr %t148
  br label %str_loop_cond24
str_loop_end29:
  %t157 = alloca i8, i32 9
  %t158 = getelementptr i8, ptr %t157, i32 0
  store i8 42, ptr %t158
  %t159 = getelementptr i8, ptr %t157, i32 1
  store i8 78, ptr %t159
  %t160 = getelementptr i8, ptr %t157, i32 2
  store i8 79, ptr %t160
  %t161 = getelementptr i8, ptr %t157, i32 3
  store i8 32, ptr %t161
  %t162 = getelementptr i8, ptr %t157, i32 4
  store i8 84, ptr %t162
  %t163 = getelementptr i8, ptr %t157, i32 5
  store i8 65, ptr %t163
  %t164 = getelementptr i8, ptr %t157, i32 6
  store i8 80, ptr %t164
  %t165 = getelementptr i8, ptr %t157, i32 7
  store i8 69, ptr %t165
  %t166 = getelementptr i8, ptr %t157, i32 8
  store i8 42, ptr %t166
  %t167 = alloca i32
  store i32 0, ptr %t167
  br label %str_loop_cond30
str_loop_cond30:
  %t168 = load i32, ptr %t167
  %t169 = icmp slt i32 %t168, 10
  br i1 %t169, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t170 = icmp slt i32 %t168, 9
  br i1 %t170, label %str_copy32, label %str_pad33
str_copy32:
  %t171 = getelementptr i8, ptr %t157, i32 %t168
  %t172 = load i8, ptr %t171
  %t173 = getelementptr i8, ptr %t6, i32 %t168
  store i8 %t172, ptr %t173
  br label %str_loop_inc34
str_pad33:
  %t174 = getelementptr i8, ptr %t6, i32 %t168
  store i8 32, ptr %t174
  br label %str_loop_inc34
str_loop_inc34:
  %t175 = add i32 %t168, 1
  store i32 %t175, ptr %t167
  br label %str_loop_cond30
str_loop_end35:
  %t176 = alloca i8, i32 12
  %t177 = getelementptr i8, ptr %t176, i32 0
  store i8 42, ptr %t177
  %t178 = getelementptr i8, ptr %t176, i32 1
  store i8 78, ptr %t178
  %t179 = getelementptr i8, ptr %t176, i32 2
  store i8 79, ptr %t179
  %t180 = getelementptr i8, ptr %t176, i32 3
  store i8 32, ptr %t180
  %t181 = getelementptr i8, ptr %t176, i32 4
  store i8 80, ptr %t181
  %t182 = getelementptr i8, ptr %t176, i32 5
  store i8 82, ptr %t182
  %t183 = getelementptr i8, ptr %t176, i32 6
  store i8 79, ptr %t183
  %t184 = getelementptr i8, ptr %t176, i32 7
  store i8 74, ptr %t184
  %t185 = getelementptr i8, ptr %t176, i32 8
  store i8 69, ptr %t185
  %t186 = getelementptr i8, ptr %t176, i32 9
  store i8 67, ptr %t186
  %t187 = getelementptr i8, ptr %t176, i32 10
  store i8 84, ptr %t187
  %t188 = getelementptr i8, ptr %t176, i32 11
  store i8 42, ptr %t188
  %t189 = alloca i32
  store i32 0, ptr %t189
  br label %str_loop_cond36
str_loop_cond36:
  %t190 = load i32, ptr %t189
  %t191 = icmp slt i32 %t190, 13
  br i1 %t191, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t192 = icmp slt i32 %t190, 12
  br i1 %t192, label %str_copy38, label %str_pad39
str_copy38:
  %t193 = getelementptr i8, ptr %t176, i32 %t190
  %t194 = load i8, ptr %t193
  %t195 = getelementptr i8, ptr %t7, i32 %t190
  store i8 %t194, ptr %t195
  br label %str_loop_inc40
str_pad39:
  %t196 = getelementptr i8, ptr %t7, i32 %t190
  store i8 32, ptr %t196
  br label %str_loop_inc40
str_loop_inc40:
  %t197 = add i32 %t190, 1
  store i32 %t197, ptr %t189
  br label %str_loop_cond36
str_loop_end41:
  %t198 = alloca i8, i32 13
  %t199 = getelementptr i8, ptr %t198, i32 0
  store i8 42, ptr %t199
  %t200 = getelementptr i8, ptr %t198, i32 1
  store i8 78, ptr %t200
  %t201 = getelementptr i8, ptr %t198, i32 2
  store i8 79, ptr %t201
  %t202 = getelementptr i8, ptr %t198, i32 3
  store i8 32, ptr %t202
  %t203 = getelementptr i8, ptr %t198, i32 4
  store i8 84, ptr %t203
  %t204 = getelementptr i8, ptr %t198, i32 5
  store i8 65, ptr %t204
  %t205 = getelementptr i8, ptr %t198, i32 6
  store i8 80, ptr %t205
  %t206 = getelementptr i8, ptr %t198, i32 7
  store i8 69, ptr %t206
  %t207 = getelementptr i8, ptr %t198, i32 8
  store i8 32, ptr %t207
  %t208 = getelementptr i8, ptr %t198, i32 9
  store i8 68, ptr %t208
  %t209 = getelementptr i8, ptr %t198, i32 10
  store i8 65, ptr %t209
  %t210 = getelementptr i8, ptr %t198, i32 11
  store i8 84, ptr %t210
  %t211 = getelementptr i8, ptr %t198, i32 12
  store i8 69, ptr %t211
  %t212 = alloca i32
  store i32 0, ptr %t212
  br label %str_loop_cond42
str_loop_cond42:
  %t213 = load i32, ptr %t212
  %t214 = icmp slt i32 %t213, 13
  br i1 %t214, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t215 = icmp slt i32 %t213, 13
  br i1 %t215, label %str_copy44, label %str_pad45
str_copy44:
  %t216 = getelementptr i8, ptr %t198, i32 %t213
  %t217 = load i8, ptr %t216
  %t218 = getelementptr i8, ptr %t9, i32 %t213
  store i8 %t217, ptr %t218
  br label %str_loop_inc46
str_pad45:
  %t219 = getelementptr i8, ptr %t9, i32 %t213
  store i8 32, ptr %t219
  br label %str_loop_inc46
str_loop_inc46:
  %t220 = add i32 %t213, 1
  store i32 %t220, ptr %t212
  br label %str_loop_cond42
str_loop_end47:
  %t221 = alloca i8, i32 5
  %t222 = getelementptr i8, ptr %t221, i32 0
  store i8 88, ptr %t222
  %t223 = getelementptr i8, ptr %t221, i32 1
  store i8 88, ptr %t223
  %t224 = getelementptr i8, ptr %t221, i32 2
  store i8 88, ptr %t224
  %t225 = getelementptr i8, ptr %t221, i32 3
  store i8 88, ptr %t225
  %t226 = getelementptr i8, ptr %t221, i32 4
  store i8 88, ptr %t226
  %t227 = alloca i32
  store i32 0, ptr %t227
  br label %str_loop_cond48
str_loop_cond48:
  %t228 = load i32, ptr %t227
  %t229 = icmp slt i32 %t228, 5
  br i1 %t229, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t230 = icmp slt i32 %t228, 5
  br i1 %t230, label %str_copy50, label %str_pad51
str_copy50:
  %t231 = getelementptr i8, ptr %t221, i32 %t228
  %t232 = load i8, ptr %t231
  %t233 = getelementptr i8, ptr %t3, i32 %t228
  store i8 %t232, ptr %t233
  br label %str_loop_inc52
str_pad51:
  %t234 = getelementptr i8, ptr %t3, i32 %t228
  store i8 32, ptr %t234
  br label %str_loop_inc52
str_loop_inc52:
  %t235 = add i32 %t228, 1
  store i32 %t235, ptr %t227
  br label %str_loop_cond48
str_loop_end53:
  %t236 = alloca i8, i32 31
  %t237 = getelementptr i8, ptr %t236, i32 0
  store i8 32, ptr %t237
  %t238 = getelementptr i8, ptr %t236, i32 1
  store i8 32, ptr %t238
  %t239 = getelementptr i8, ptr %t236, i32 2
  store i8 32, ptr %t239
  %t240 = getelementptr i8, ptr %t236, i32 3
  store i8 32, ptr %t240
  %t241 = getelementptr i8, ptr %t236, i32 4
  store i8 32, ptr %t241
  %t242 = getelementptr i8, ptr %t236, i32 5
  store i8 32, ptr %t242
  %t243 = getelementptr i8, ptr %t236, i32 6
  store i8 32, ptr %t243
  %t244 = getelementptr i8, ptr %t236, i32 7
  store i8 32, ptr %t244
  %t245 = getelementptr i8, ptr %t236, i32 8
  store i8 32, ptr %t245
  %t246 = getelementptr i8, ptr %t236, i32 9
  store i8 32, ptr %t246
  %t247 = getelementptr i8, ptr %t236, i32 10
  store i8 32, ptr %t247
  %t248 = getelementptr i8, ptr %t236, i32 11
  store i8 32, ptr %t248
  %t249 = getelementptr i8, ptr %t236, i32 12
  store i8 32, ptr %t249
  %t250 = getelementptr i8, ptr %t236, i32 13
  store i8 32, ptr %t250
  %t251 = getelementptr i8, ptr %t236, i32 14
  store i8 32, ptr %t251
  %t252 = getelementptr i8, ptr %t236, i32 15
  store i8 32, ptr %t252
  %t253 = getelementptr i8, ptr %t236, i32 16
  store i8 32, ptr %t253
  %t254 = getelementptr i8, ptr %t236, i32 17
  store i8 32, ptr %t254
  %t255 = getelementptr i8, ptr %t236, i32 18
  store i8 32, ptr %t255
  %t256 = getelementptr i8, ptr %t236, i32 19
  store i8 32, ptr %t256
  %t257 = getelementptr i8, ptr %t236, i32 20
  store i8 32, ptr %t257
  %t258 = getelementptr i8, ptr %t236, i32 21
  store i8 32, ptr %t258
  %t259 = getelementptr i8, ptr %t236, i32 22
  store i8 32, ptr %t259
  %t260 = getelementptr i8, ptr %t236, i32 23
  store i8 32, ptr %t260
  %t261 = getelementptr i8, ptr %t236, i32 24
  store i8 32, ptr %t261
  %t262 = getelementptr i8, ptr %t236, i32 25
  store i8 32, ptr %t262
  %t263 = getelementptr i8, ptr %t236, i32 26
  store i8 32, ptr %t263
  %t264 = getelementptr i8, ptr %t236, i32 27
  store i8 32, ptr %t264
  %t265 = getelementptr i8, ptr %t236, i32 28
  store i8 32, ptr %t265
  %t266 = getelementptr i8, ptr %t236, i32 29
  store i8 32, ptr %t266
  %t267 = getelementptr i8, ptr %t236, i32 30
  store i8 32, ptr %t267
  %t268 = alloca i32
  store i32 0, ptr %t268
  br label %str_loop_cond54
str_loop_cond54:
  %t269 = load i32, ptr %t268
  %t270 = icmp slt i32 %t269, 31
  br i1 %t270, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t271 = icmp slt i32 %t269, 31
  br i1 %t271, label %str_copy56, label %str_pad57
str_copy56:
  %t272 = getelementptr i8, ptr %t236, i32 %t269
  %t273 = load i8, ptr %t272
  %t274 = getelementptr i8, ptr %t8, i32 %t269
  store i8 %t273, ptr %t274
  br label %str_loop_inc58
str_pad57:
  %t275 = getelementptr i8, ptr %t8, i32 %t269
  store i8 32, ptr %t275
  br label %str_loop_inc58
str_loop_inc58:
  %t276 = add i32 %t269, 1
  store i32 %t276, ptr %t268
  br label %str_loop_cond54
str_loop_end59:
  store i32 0, ptr %t10
  store i32 0, ptr %t11
  store i32 0, ptr %t12
  store i32 0, ptr %t13
  store i32 0, ptr %t14
  store i32 0, ptr %t15
  store i32 0, ptr %t16
  store i32 05, ptr %t17
  store i32 06, ptr %t18
  %t277 = load i32, ptr %t18
  store i32 %t277, ptr %t19
  store i32 22, ptr %t14
  %t278 = alloca i8, i32 5
  %t279 = getelementptr i8, ptr %t278, i32 0
  store i8 70, ptr %t279
  %t280 = getelementptr i8, ptr %t278, i32 1
  store i8 77, ptr %t280
  %t281 = getelementptr i8, ptr %t278, i32 2
  store i8 51, ptr %t281
  %t282 = getelementptr i8, ptr %t278, i32 3
  store i8 53, ptr %t282
  %t283 = getelementptr i8, ptr %t278, i32 4
  store i8 57, ptr %t283
  %t284 = alloca i32
  store i32 0, ptr %t284
  br label %str_loop_cond60
str_loop_cond60:
  %t285 = load i32, ptr %t284
  %t286 = icmp slt i32 %t285, 5
  br i1 %t286, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t287 = icmp slt i32 %t285, 5
  br i1 %t287, label %str_copy62, label %str_pad63
str_copy62:
  %t288 = getelementptr i8, ptr %t278, i32 %t285
  %t289 = load i8, ptr %t288
  %t290 = getelementptr i8, ptr %t3, i32 %t285
  store i8 %t289, ptr %t290
  br label %str_loop_inc64
str_pad63:
  %t291 = getelementptr i8, ptr %t3, i32 %t285
  store i8 32, ptr %t291
  br label %str_loop_inc64
str_loop_inc64:
  %t292 = add i32 %t285, 1
  store i32 %t292, ptr %t284
  br label %str_loop_cond60
str_loop_end65:
  %t293 = load i32, ptr %t18
  %t294 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t293, ptr %t294, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t295 = load i32, ptr %t18
  %t296 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t295, ptr %t296, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t297 = load i32, ptr %t18
  %t298 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t297, ptr %t298, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t299 = load i32, ptr %t18
  %t300 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t301 = alloca i32, i32 4
  %t302 = getelementptr i32, ptr %t301, i32 0
  store i32 13, ptr %t302
  %t303 = getelementptr i32, ptr %t301, i32 1
  store i32 13, ptr %t303
  %t304 = getelementptr i32, ptr %t301, i32 2
  store i32 17, ptr %t304
  %t305 = getelementptr i32, ptr %t301, i32 3
  store i32 17, ptr %t305
  %t306 = alloca ptr, i32 6
  %t307 = getelementptr ptr, ptr %t306, i32 0
  store ptr %t302, ptr %t307
  %t308 = getelementptr ptr, ptr %t306, i32 1
  store ptr %t303, ptr %t308
  %t309 = getelementptr ptr, ptr %t306, i32 2
  store ptr %t0, ptr %t309
  %t310 = getelementptr ptr, ptr %t306, i32 3
  store ptr %t304, ptr %t310
  %t311 = getelementptr ptr, ptr %t306, i32 4
  store ptr %t305, ptr %t311
  %t312 = getelementptr ptr, ptr %t306, i32 5
  store ptr %t1, ptr %t312
  %t313 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t299, ptr %t300, ptr %t306, ptr %t313, i32 6, i32 0)
  br label %bb20
bb20:
  %t314 = load i32, ptr %t18
  %t315 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t316 = alloca i32, i32 4
  %t317 = getelementptr i32, ptr %t316, i32 0
  store i32 5, ptr %t317
  %t318 = getelementptr i32, ptr %t316, i32 1
  store i32 5, ptr %t318
  %t319 = getelementptr i32, ptr %t316, i32 2
  store i32 5, ptr %t319
  %t320 = getelementptr i32, ptr %t316, i32 3
  store i32 5, ptr %t320
  %t321 = alloca ptr, i32 6
  %t322 = getelementptr ptr, ptr %t321, i32 0
  store ptr %t317, ptr %t322
  %t323 = getelementptr ptr, ptr %t321, i32 1
  store ptr %t318, ptr %t323
  %t324 = getelementptr ptr, ptr %t321, i32 2
  store ptr %t3, ptr %t324
  %t325 = getelementptr ptr, ptr %t321, i32 3
  store ptr %t319, ptr %t325
  %t326 = getelementptr ptr, ptr %t321, i32 4
  store ptr %t320, ptr %t326
  %t327 = getelementptr ptr, ptr %t321, i32 5
  store ptr %t3, ptr %t327
  %t328 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t314, ptr %t315, ptr %t321, ptr %t328, i32 6, i32 0)
  br label %bb21
bb21:
  %t329 = load i32, ptr %t18
  %t330 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t331 = alloca i32, i32 4
  %t332 = getelementptr i32, ptr %t331, i32 0
  store i32 17, ptr %t332
  %t333 = getelementptr i32, ptr %t331, i32 1
  store i32 17, ptr %t333
  %t334 = getelementptr i32, ptr %t331, i32 2
  store i32 20, ptr %t334
  %t335 = getelementptr i32, ptr %t331, i32 3
  store i32 20, ptr %t335
  %t336 = alloca ptr, i32 6
  %t337 = getelementptr ptr, ptr %t336, i32 0
  store ptr %t332, ptr %t337
  %t338 = getelementptr ptr, ptr %t336, i32 1
  store ptr %t333, ptr %t338
  %t339 = getelementptr ptr, ptr %t336, i32 2
  store ptr %t2, ptr %t339
  %t340 = getelementptr ptr, ptr %t336, i32 3
  store ptr %t334, ptr %t340
  %t341 = getelementptr ptr, ptr %t336, i32 4
  store ptr %t335, ptr %t341
  %t342 = getelementptr ptr, ptr %t336, i32 5
  store ptr %t4, ptr %t342
  %t343 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t329, ptr %t330, ptr %t336, ptr %t343, i32 6, i32 0)
  br label %bb22
bb22:
  %t344 = load i32, ptr %t19
  %t345 = getelementptr [110 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t344, ptr %t345, ptr null, ptr null, i32 0, i32 0)
  br label %L16101
L16101:
  br label %bb24
bb24:
  %t346 = load i32, ptr %t18
  %t347 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t346, ptr %t347, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t348 = load i32, ptr %t18
  %t349 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t348, ptr %t349, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t350 = load i32, ptr %t18
  %t351 = getelementptr [58 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t350, ptr %t351, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t352 = load i32, ptr %t18
  %t353 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t352, ptr %t353, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t354 = load i32, ptr %t18
  %t355 = load i32, ptr %t14
  %t356 = getelementptr [78 x i8], ptr @str11, i32 0, i32 0
  %t357 = alloca i32, i32 1
  %t358 = getelementptr i32, ptr %t357, i32 0
  store i32 %t355, ptr %t358
  %t359 = alloca ptr, i32 1
  %t360 = getelementptr ptr, ptr %t359, i32 0
  store ptr %t358, ptr %t360
  %t361 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t354, ptr %t356, ptr %t359, ptr %t361, i32 1, i32 0)
  br label %bb29
bb29:
  %t362 = load i32, ptr %t19
  %t363 = getelementptr [23 x i8], ptr @str13, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t362, ptr %t363, ptr null, ptr null, i32 0, i32 0)
  br label %L16102
L16102:
  br label %bb31
bb31:
  store i32 1, ptr %t20
  store float 0.0, ptr %t21
  %t364 = load float, ptr %t21
  %t365 = load float, ptr %t21
  %t366 = call float @llvm.fabs.f32(float %t364)
  %t368 = bitcast float %t365 to i32
  %t369 = and i32 %t368, -2147483648
  %t367 = icmp ne i32 %t369, 0
  %t370 = fsub float 0.0, %t366
  %t371 = select i1 %t367, float %t370, float %t366
  store float %t371, ptr %t22
  %t372 = load float, ptr %t22
  %t373 = fadd float %t372, 4.999999873689376e-5
  %t374 = fcmp olt float %t373, 0.0
  br i1 %t374, label %L20010, label %arith_if_zero66
arith_if_zero66:
  %t375 = fcmp oeq float %t373, 0.0
  br i1 %t375, label %L10010, label %L40010
L40010:
  %t376 = load float, ptr %t22
  %t377 = fsub float %t376, 4.999999873689376e-5
  %t378 = fcmp olt float %t377, 0.0
  br i1 %t378, label %L10010, label %arith_if_zero67
arith_if_zero67:
  %t379 = fcmp oeq float %t377, 0.0
  br i1 %t379, label %L10010, label %L20010
L10010:
  %t380 = load i32, ptr %t10
  %t381 = add i32 %t380, 1
  store i32 %t381, ptr %t10
  br label %bb37
bb37:
  %t382 = load i32, ptr %t19
  %t383 = load i32, ptr %t20
  %t384 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t385 = alloca i32, i32 1
  %t386 = getelementptr i32, ptr %t385, i32 0
  store i32 %t383, ptr %t386
  %t387 = alloca ptr, i32 1
  %t388 = getelementptr ptr, ptr %t387, i32 0
  store ptr %t386, ptr %t388
  %t389 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t382, ptr %t384, ptr %t387, ptr %t389, i32 1, i32 0)
  br label %bb38
bb38:
  br label %L11
L20010:
  %t390 = load i32, ptr %t11
  %t391 = add i32 %t390, 1
  store i32 %t391, ptr %t11
  br label %bb40
bb40:
  store float 0.0, ptr %t23
  %t392 = load i32, ptr %t19
  %t393 = load i32, ptr %t20
  %t394 = load float, ptr %t22
  %t395 = load float, ptr %t23
  %t396 = fpext float %t394 to double
  %t397 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t396)
  %t398 = fpext float %t395 to double
  %t399 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t398)
  %t400 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t401 = alloca i32, i32 1
  %t402 = getelementptr i32, ptr %t401, i32 0
  store i32 %t393, ptr %t402
  %t403 = alloca ptr, i32 3
  %t404 = getelementptr ptr, ptr %t403, i32 0
  store ptr %t402, ptr %t404
  %t405 = getelementptr ptr, ptr %t403, i32 1
  store ptr %t397, ptr %t405
  %t406 = getelementptr ptr, ptr %t403, i32 2
  store ptr %t399, ptr %t406
  %t407 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t392, ptr %t400, ptr %t403, ptr %t407, i32 3, i32 0)
  br label %L11
L11:
  br label %bb43
bb43:
  store i32 2, ptr %t20
  store float 1.5e0, ptr %t21
  store float 0.0, ptr %t24
  %t408 = load float, ptr %t21
  %t409 = load float, ptr %t24
  %t410 = call float @llvm.fabs.f32(float %t408)
  %t412 = bitcast float %t409 to i32
  %t413 = and i32 %t412, -2147483648
  %t411 = icmp ne i32 %t413, 0
  %t414 = fsub float 0.0, %t410
  %t415 = select i1 %t411, float %t414, float %t410
  store float %t415, ptr %t22
  %t416 = load float, ptr %t22
  %t417 = fsub float %t416, 1.499899983406067e0
  %t418 = fcmp olt float %t417, 0.0
  br i1 %t418, label %L20020, label %arith_if_zero68
arith_if_zero68:
  %t419 = fcmp oeq float %t417, 0.0
  br i1 %t419, label %L10020, label %L40020
L40020:
  %t420 = load float, ptr %t22
  %t421 = fsub float %t420, 1.500100016593933e0
  %t422 = fcmp olt float %t421, 0.0
  br i1 %t422, label %L10020, label %arith_if_zero69
arith_if_zero69:
  %t423 = fcmp oeq float %t421, 0.0
  br i1 %t423, label %L10020, label %L20020
L10020:
  %t424 = load i32, ptr %t10
  %t425 = add i32 %t424, 1
  store i32 %t425, ptr %t10
  br label %bb50
bb50:
  %t426 = load i32, ptr %t19
  %t427 = load i32, ptr %t20
  %t428 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t429 = alloca i32, i32 1
  %t430 = getelementptr i32, ptr %t429, i32 0
  store i32 %t427, ptr %t430
  %t431 = alloca ptr, i32 1
  %t432 = getelementptr ptr, ptr %t431, i32 0
  store ptr %t430, ptr %t432
  %t433 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t426, ptr %t428, ptr %t431, ptr %t433, i32 1, i32 0)
  br label %bb51
bb51:
  br label %L21
L20020:
  %t434 = load i32, ptr %t11
  %t435 = add i32 %t434, 1
  store i32 %t435, ptr %t11
  br label %bb53
bb53:
  store float 1.5e0, ptr %t23
  %t436 = load i32, ptr %t19
  %t437 = load i32, ptr %t20
  %t438 = load float, ptr %t22
  %t439 = load float, ptr %t23
  %t440 = fpext float %t438 to double
  %t441 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t440)
  %t442 = fpext float %t439 to double
  %t443 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t442)
  %t444 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t445 = alloca i32, i32 1
  %t446 = getelementptr i32, ptr %t445, i32 0
  store i32 %t437, ptr %t446
  %t447 = alloca ptr, i32 3
  %t448 = getelementptr ptr, ptr %t447, i32 0
  store ptr %t446, ptr %t448
  %t449 = getelementptr ptr, ptr %t447, i32 1
  store ptr %t441, ptr %t449
  %t450 = getelementptr ptr, ptr %t447, i32 2
  store ptr %t443, ptr %t450
  %t451 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t436, ptr %t444, ptr %t447, ptr %t451, i32 3, i32 0)
  br label %L21
L21:
  br label %bb56
bb56:
  store i32 3, ptr %t20
  %t452 = fsub float 0.0, 1.5e0
  store float %t452, ptr %t21
  store float 0.0, ptr %t24
  %t453 = load float, ptr %t21
  %t454 = load float, ptr %t24
  %t455 = call float @llvm.fabs.f32(float %t453)
  %t457 = bitcast float %t454 to i32
  %t458 = and i32 %t457, -2147483648
  %t456 = icmp ne i32 %t458, 0
  %t459 = fsub float 0.0, %t455
  %t460 = select i1 %t456, float %t459, float %t455
  store float %t460, ptr %t22
  %t461 = load float, ptr %t22
  %t462 = fsub float %t461, 1.499899983406067e0
  %t463 = fcmp olt float %t462, 0.0
  br i1 %t463, label %L20030, label %arith_if_zero70
arith_if_zero70:
  %t464 = fcmp oeq float %t462, 0.0
  br i1 %t464, label %L10030, label %L40030
L40030:
  %t465 = load float, ptr %t22
  %t466 = fsub float %t465, 1.500100016593933e0
  %t467 = fcmp olt float %t466, 0.0
  br i1 %t467, label %L10030, label %arith_if_zero71
arith_if_zero71:
  %t468 = fcmp oeq float %t466, 0.0
  br i1 %t468, label %L10030, label %L20030
L10030:
  %t469 = load i32, ptr %t10
  %t470 = add i32 %t469, 1
  store i32 %t470, ptr %t10
  br label %bb63
bb63:
  %t471 = load i32, ptr %t19
  %t472 = load i32, ptr %t20
  %t473 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t474 = alloca i32, i32 1
  %t475 = getelementptr i32, ptr %t474, i32 0
  store i32 %t472, ptr %t475
  %t476 = alloca ptr, i32 1
  %t477 = getelementptr ptr, ptr %t476, i32 0
  store ptr %t475, ptr %t477
  %t478 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t471, ptr %t473, ptr %t476, ptr %t478, i32 1, i32 0)
  br label %bb64
bb64:
  br label %L31
L20030:
  %t479 = load i32, ptr %t11
  %t480 = add i32 %t479, 1
  store i32 %t480, ptr %t11
  br label %bb66
bb66:
  store float 1.5e0, ptr %t23
  %t481 = load i32, ptr %t19
  %t482 = load i32, ptr %t20
  %t483 = load float, ptr %t22
  %t484 = load float, ptr %t23
  %t485 = fpext float %t483 to double
  %t486 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t485)
  %t487 = fpext float %t484 to double
  %t488 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t487)
  %t489 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t490 = alloca i32, i32 1
  %t491 = getelementptr i32, ptr %t490, i32 0
  store i32 %t482, ptr %t491
  %t492 = alloca ptr, i32 3
  %t493 = getelementptr ptr, ptr %t492, i32 0
  store ptr %t491, ptr %t493
  %t494 = getelementptr ptr, ptr %t492, i32 1
  store ptr %t486, ptr %t494
  %t495 = getelementptr ptr, ptr %t492, i32 2
  store ptr %t488, ptr %t495
  %t496 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t481, ptr %t489, ptr %t492, ptr %t496, i32 3, i32 0)
  br label %L31
L31:
  br label %bb69
bb69:
  store i32 4, ptr %t20
  store float 0.0, ptr %t21
  store float 2.5e0, ptr %t24
  %t497 = load float, ptr %t21
  %t498 = load float, ptr %t24
  %t499 = call float @llvm.fabs.f32(float %t497)
  %t501 = bitcast float %t498 to i32
  %t502 = and i32 %t501, -2147483648
  %t500 = icmp ne i32 %t502, 0
  %t503 = fsub float 0.0, %t499
  %t504 = select i1 %t500, float %t503, float %t499
  store float %t504, ptr %t22
  %t505 = load float, ptr %t22
  %t506 = fadd float %t505, 4.999999873689376e-5
  %t507 = fcmp olt float %t506, 0.0
  br i1 %t507, label %L20040, label %arith_if_zero72
arith_if_zero72:
  %t508 = fcmp oeq float %t506, 0.0
  br i1 %t508, label %L10040, label %L40040
L40040:
  %t509 = load float, ptr %t22
  %t510 = fsub float %t509, 4.999999873689376e-5
  %t511 = fcmp olt float %t510, 0.0
  br i1 %t511, label %L10040, label %arith_if_zero73
arith_if_zero73:
  %t512 = fcmp oeq float %t510, 0.0
  br i1 %t512, label %L10040, label %L20040
L10040:
  %t513 = load i32, ptr %t10
  %t514 = add i32 %t513, 1
  store i32 %t514, ptr %t10
  br label %bb76
bb76:
  %t515 = load i32, ptr %t19
  %t516 = load i32, ptr %t20
  %t517 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t518 = alloca i32, i32 1
  %t519 = getelementptr i32, ptr %t518, i32 0
  store i32 %t516, ptr %t519
  %t520 = alloca ptr, i32 1
  %t521 = getelementptr ptr, ptr %t520, i32 0
  store ptr %t519, ptr %t521
  %t522 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t515, ptr %t517, ptr %t520, ptr %t522, i32 1, i32 0)
  br label %bb77
bb77:
  br label %L41
L20040:
  %t523 = load i32, ptr %t11
  %t524 = add i32 %t523, 1
  store i32 %t524, ptr %t11
  br label %bb79
bb79:
  store float 0.0, ptr %t23
  %t525 = load i32, ptr %t19
  %t526 = load i32, ptr %t20
  %t527 = load float, ptr %t22
  %t528 = load float, ptr %t23
  %t529 = fpext float %t527 to double
  %t530 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t529)
  %t531 = fpext float %t528 to double
  %t532 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t531)
  %t533 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t534 = alloca i32, i32 1
  %t535 = getelementptr i32, ptr %t534, i32 0
  store i32 %t526, ptr %t535
  %t536 = alloca ptr, i32 3
  %t537 = getelementptr ptr, ptr %t536, i32 0
  store ptr %t535, ptr %t537
  %t538 = getelementptr ptr, ptr %t536, i32 1
  store ptr %t530, ptr %t538
  %t539 = getelementptr ptr, ptr %t536, i32 2
  store ptr %t532, ptr %t539
  %t540 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t525, ptr %t533, ptr %t536, ptr %t540, i32 3, i32 0)
  br label %L41
L41:
  br label %bb82
bb82:
  store i32 5, ptr %t20
  store float 1.5e0, ptr %t21
  store float 2.5e0, ptr %t24
  %t541 = load float, ptr %t21
  %t542 = load float, ptr %t24
  %t543 = call float @llvm.fabs.f32(float %t541)
  %t545 = bitcast float %t542 to i32
  %t546 = and i32 %t545, -2147483648
  %t544 = icmp ne i32 %t546, 0
  %t547 = fsub float 0.0, %t543
  %t548 = select i1 %t544, float %t547, float %t543
  store float %t548, ptr %t22
  %t549 = load float, ptr %t22
  %t550 = fsub float %t549, 1.499899983406067e0
  %t551 = fcmp olt float %t550, 0.0
  br i1 %t551, label %L20050, label %arith_if_zero74
arith_if_zero74:
  %t552 = fcmp oeq float %t550, 0.0
  br i1 %t552, label %L10050, label %L40050
L40050:
  %t553 = load float, ptr %t22
  %t554 = fsub float %t553, 1.500100016593933e0
  %t555 = fcmp olt float %t554, 0.0
  br i1 %t555, label %L10050, label %arith_if_zero75
arith_if_zero75:
  %t556 = fcmp oeq float %t554, 0.0
  br i1 %t556, label %L10050, label %L20050
L10050:
  %t557 = load i32, ptr %t10
  %t558 = add i32 %t557, 1
  store i32 %t558, ptr %t10
  br label %bb89
bb89:
  %t559 = load i32, ptr %t19
  %t560 = load i32, ptr %t20
  %t561 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t562 = alloca i32, i32 1
  %t563 = getelementptr i32, ptr %t562, i32 0
  store i32 %t560, ptr %t563
  %t564 = alloca ptr, i32 1
  %t565 = getelementptr ptr, ptr %t564, i32 0
  store ptr %t563, ptr %t565
  %t566 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t559, ptr %t561, ptr %t564, ptr %t566, i32 1, i32 0)
  br label %bb90
bb90:
  br label %L51
L20050:
  %t567 = load i32, ptr %t11
  %t568 = add i32 %t567, 1
  store i32 %t568, ptr %t11
  br label %bb92
bb92:
  store float 1.5e0, ptr %t23
  %t569 = load i32, ptr %t19
  %t570 = load i32, ptr %t20
  %t571 = load float, ptr %t22
  %t572 = load float, ptr %t23
  %t573 = fpext float %t571 to double
  %t574 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t573)
  %t575 = fpext float %t572 to double
  %t576 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t575)
  %t577 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t578 = alloca i32, i32 1
  %t579 = getelementptr i32, ptr %t578, i32 0
  store i32 %t570, ptr %t579
  %t580 = alloca ptr, i32 3
  %t581 = getelementptr ptr, ptr %t580, i32 0
  store ptr %t579, ptr %t581
  %t582 = getelementptr ptr, ptr %t580, i32 1
  store ptr %t574, ptr %t582
  %t583 = getelementptr ptr, ptr %t580, i32 2
  store ptr %t576, ptr %t583
  %t584 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t569, ptr %t577, ptr %t580, ptr %t584, i32 3, i32 0)
  br label %L51
L51:
  br label %bb95
bb95:
  store i32 6, ptr %t20
  %t585 = fsub float 0.0, 1.5e0
  store float %t585, ptr %t21
  store float 2.5e0, ptr %t24
  %t586 = load float, ptr %t21
  %t587 = load float, ptr %t24
  %t588 = call float @llvm.fabs.f32(float %t586)
  %t590 = bitcast float %t587 to i32
  %t591 = and i32 %t590, -2147483648
  %t589 = icmp ne i32 %t591, 0
  %t592 = fsub float 0.0, %t588
  %t593 = select i1 %t589, float %t592, float %t588
  store float %t593, ptr %t22
  %t594 = load float, ptr %t22
  %t595 = fsub float %t594, 1.499899983406067e0
  %t596 = fcmp olt float %t595, 0.0
  br i1 %t596, label %L20060, label %arith_if_zero76
arith_if_zero76:
  %t597 = fcmp oeq float %t595, 0.0
  br i1 %t597, label %L10060, label %L40060
L40060:
  %t598 = load float, ptr %t22
  %t599 = fsub float %t598, 1.500100016593933e0
  %t600 = fcmp olt float %t599, 0.0
  br i1 %t600, label %L10060, label %arith_if_zero77
arith_if_zero77:
  %t601 = fcmp oeq float %t599, 0.0
  br i1 %t601, label %L10060, label %L20060
L10060:
  %t602 = load i32, ptr %t10
  %t603 = add i32 %t602, 1
  store i32 %t603, ptr %t10
  br label %bb102
bb102:
  %t604 = load i32, ptr %t19
  %t605 = load i32, ptr %t20
  %t606 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t607 = alloca i32, i32 1
  %t608 = getelementptr i32, ptr %t607, i32 0
  store i32 %t605, ptr %t608
  %t609 = alloca ptr, i32 1
  %t610 = getelementptr ptr, ptr %t609, i32 0
  store ptr %t608, ptr %t610
  %t611 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t604, ptr %t606, ptr %t609, ptr %t611, i32 1, i32 0)
  br label %bb103
bb103:
  br label %L61
L20060:
  %t612 = load i32, ptr %t11
  %t613 = add i32 %t612, 1
  store i32 %t613, ptr %t11
  br label %bb105
bb105:
  store float 1.5e0, ptr %t23
  %t614 = load i32, ptr %t19
  %t615 = load i32, ptr %t20
  %t616 = load float, ptr %t22
  %t617 = load float, ptr %t23
  %t618 = fpext float %t616 to double
  %t619 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t618)
  %t620 = fpext float %t617 to double
  %t621 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t620)
  %t622 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t623 = alloca i32, i32 1
  %t624 = getelementptr i32, ptr %t623, i32 0
  store i32 %t615, ptr %t624
  %t625 = alloca ptr, i32 3
  %t626 = getelementptr ptr, ptr %t625, i32 0
  store ptr %t624, ptr %t626
  %t627 = getelementptr ptr, ptr %t625, i32 1
  store ptr %t619, ptr %t627
  %t628 = getelementptr ptr, ptr %t625, i32 2
  store ptr %t621, ptr %t628
  %t629 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t614, ptr %t622, ptr %t625, ptr %t629, i32 3, i32 0)
  br label %L61
L61:
  br label %bb108
bb108:
  store i32 7, ptr %t20
  store float 0.0, ptr %t21
  %t630 = fsub float 0.0, 2.5e0
  store float %t630, ptr %t24
  %t631 = load float, ptr %t21
  %t632 = load float, ptr %t24
  %t633 = call float @llvm.fabs.f32(float %t631)
  %t635 = bitcast float %t632 to i32
  %t636 = and i32 %t635, -2147483648
  %t634 = icmp ne i32 %t636, 0
  %t637 = fsub float 0.0, %t633
  %t638 = select i1 %t634, float %t637, float %t633
  store float %t638, ptr %t22
  %t639 = load float, ptr %t22
  %t640 = fadd float %t639, 4.999999873689376e-5
  %t641 = fcmp olt float %t640, 0.0
  br i1 %t641, label %L20070, label %arith_if_zero78
arith_if_zero78:
  %t642 = fcmp oeq float %t640, 0.0
  br i1 %t642, label %L10070, label %L40070
L40070:
  %t643 = load float, ptr %t22
  %t644 = fsub float %t643, 4.999999873689376e-5
  %t645 = fcmp olt float %t644, 0.0
  br i1 %t645, label %L10070, label %arith_if_zero79
arith_if_zero79:
  %t646 = fcmp oeq float %t644, 0.0
  br i1 %t646, label %L10070, label %L20070
L10070:
  %t647 = load i32, ptr %t10
  %t648 = add i32 %t647, 1
  store i32 %t648, ptr %t10
  br label %bb115
bb115:
  %t649 = load i32, ptr %t19
  %t650 = load i32, ptr %t20
  %t651 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t652 = alloca i32, i32 1
  %t653 = getelementptr i32, ptr %t652, i32 0
  store i32 %t650, ptr %t653
  %t654 = alloca ptr, i32 1
  %t655 = getelementptr ptr, ptr %t654, i32 0
  store ptr %t653, ptr %t655
  %t656 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t649, ptr %t651, ptr %t654, ptr %t656, i32 1, i32 0)
  br label %bb116
bb116:
  br label %L71
L20070:
  %t657 = load i32, ptr %t11
  %t658 = add i32 %t657, 1
  store i32 %t658, ptr %t11
  br label %bb118
bb118:
  store float 0.0, ptr %t23
  %t659 = load i32, ptr %t19
  %t660 = load i32, ptr %t20
  %t661 = load float, ptr %t22
  %t662 = load float, ptr %t23
  %t663 = fpext float %t661 to double
  %t664 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t663)
  %t665 = fpext float %t662 to double
  %t666 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t665)
  %t667 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t668 = alloca i32, i32 1
  %t669 = getelementptr i32, ptr %t668, i32 0
  store i32 %t660, ptr %t669
  %t670 = alloca ptr, i32 3
  %t671 = getelementptr ptr, ptr %t670, i32 0
  store ptr %t669, ptr %t671
  %t672 = getelementptr ptr, ptr %t670, i32 1
  store ptr %t664, ptr %t672
  %t673 = getelementptr ptr, ptr %t670, i32 2
  store ptr %t666, ptr %t673
  %t674 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t659, ptr %t667, ptr %t670, ptr %t674, i32 3, i32 0)
  br label %L71
L71:
  br label %bb121
bb121:
  store i32 8, ptr %t20
  %t675 = fsub float 0.0, 1.5e0
  store float %t675, ptr %t21
  %t676 = fsub float 0.0, 2.5e0
  store float %t676, ptr %t24
  %t677 = load float, ptr %t21
  %t678 = load float, ptr %t24
  %t679 = call float @llvm.fabs.f32(float %t677)
  %t681 = bitcast float %t678 to i32
  %t682 = and i32 %t681, -2147483648
  %t680 = icmp ne i32 %t682, 0
  %t683 = fsub float 0.0, %t679
  %t684 = select i1 %t680, float %t683, float %t679
  store float %t684, ptr %t22
  %t685 = load float, ptr %t22
  %t686 = fadd float %t685, 1.500100016593933e0
  %t687 = fcmp olt float %t686, 0.0
  br i1 %t687, label %L20080, label %arith_if_zero80
arith_if_zero80:
  %t688 = fcmp oeq float %t686, 0.0
  br i1 %t688, label %L10080, label %L40080
L40080:
  %t689 = load float, ptr %t22
  %t690 = fadd float %t689, 1.499899983406067e0
  %t691 = fcmp olt float %t690, 0.0
  br i1 %t691, label %L10080, label %arith_if_zero81
arith_if_zero81:
  %t692 = fcmp oeq float %t690, 0.0
  br i1 %t692, label %L10080, label %L20080
L10080:
  %t693 = load i32, ptr %t10
  %t694 = add i32 %t693, 1
  store i32 %t694, ptr %t10
  br label %bb128
bb128:
  %t695 = load i32, ptr %t19
  %t696 = load i32, ptr %t20
  %t697 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t698 = alloca i32, i32 1
  %t699 = getelementptr i32, ptr %t698, i32 0
  store i32 %t696, ptr %t699
  %t700 = alloca ptr, i32 1
  %t701 = getelementptr ptr, ptr %t700, i32 0
  store ptr %t699, ptr %t701
  %t702 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t695, ptr %t697, ptr %t700, ptr %t702, i32 1, i32 0)
  br label %bb129
bb129:
  br label %L81
L20080:
  %t703 = load i32, ptr %t11
  %t704 = add i32 %t703, 1
  store i32 %t704, ptr %t11
  br label %bb131
bb131:
  %t705 = fsub float 0.0, 1.5e0
  store float %t705, ptr %t23
  %t706 = load i32, ptr %t19
  %t707 = load i32, ptr %t20
  %t708 = load float, ptr %t22
  %t709 = load float, ptr %t23
  %t710 = fpext float %t708 to double
  %t711 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t710)
  %t712 = fpext float %t709 to double
  %t713 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t712)
  %t714 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t715 = alloca i32, i32 1
  %t716 = getelementptr i32, ptr %t715, i32 0
  store i32 %t707, ptr %t716
  %t717 = alloca ptr, i32 3
  %t718 = getelementptr ptr, ptr %t717, i32 0
  store ptr %t716, ptr %t718
  %t719 = getelementptr ptr, ptr %t717, i32 1
  store ptr %t711, ptr %t719
  %t720 = getelementptr ptr, ptr %t717, i32 2
  store ptr %t713, ptr %t720
  %t721 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t706, ptr %t714, ptr %t717, ptr %t721, i32 3, i32 0)
  br label %L81
L81:
  br label %bb134
bb134:
  store i32 9, ptr %t20
  store float 1.5e0, ptr %t21
  %t722 = fsub float 0.0, 2.5e0
  store float %t722, ptr %t24
  %t723 = load float, ptr %t21
  %t724 = load float, ptr %t24
  %t725 = call float @llvm.fabs.f32(float %t723)
  %t727 = bitcast float %t724 to i32
  %t728 = and i32 %t727, -2147483648
  %t726 = icmp ne i32 %t728, 0
  %t729 = fsub float 0.0, %t725
  %t730 = select i1 %t726, float %t729, float %t725
  store float %t730, ptr %t22
  %t731 = load float, ptr %t22
  %t732 = fadd float %t731, 1.500100016593933e0
  %t733 = fcmp olt float %t732, 0.0
  br i1 %t733, label %L20090, label %arith_if_zero82
arith_if_zero82:
  %t734 = fcmp oeq float %t732, 0.0
  br i1 %t734, label %L10090, label %L40090
L40090:
  %t735 = load float, ptr %t22
  %t736 = fadd float %t735, 1.499899983406067e0
  %t737 = fcmp olt float %t736, 0.0
  br i1 %t737, label %L10090, label %arith_if_zero83
arith_if_zero83:
  %t738 = fcmp oeq float %t736, 0.0
  br i1 %t738, label %L10090, label %L20090
L10090:
  %t739 = load i32, ptr %t10
  %t740 = add i32 %t739, 1
  store i32 %t740, ptr %t10
  br label %bb141
bb141:
  %t741 = load i32, ptr %t19
  %t742 = load i32, ptr %t20
  %t743 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t744 = alloca i32, i32 1
  %t745 = getelementptr i32, ptr %t744, i32 0
  store i32 %t742, ptr %t745
  %t746 = alloca ptr, i32 1
  %t747 = getelementptr ptr, ptr %t746, i32 0
  store ptr %t745, ptr %t747
  %t748 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t741, ptr %t743, ptr %t746, ptr %t748, i32 1, i32 0)
  br label %bb142
bb142:
  br label %L91
L20090:
  %t749 = load i32, ptr %t11
  %t750 = add i32 %t749, 1
  store i32 %t750, ptr %t11
  br label %bb144
bb144:
  %t751 = fsub float 0.0, 1.5e0
  store float %t751, ptr %t23
  %t752 = load i32, ptr %t19
  %t753 = load i32, ptr %t20
  %t754 = load float, ptr %t22
  %t755 = load float, ptr %t23
  %t756 = fpext float %t754 to double
  %t757 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t756)
  %t758 = fpext float %t755 to double
  %t759 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t758)
  %t760 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t761 = alloca i32, i32 1
  %t762 = getelementptr i32, ptr %t761, i32 0
  store i32 %t753, ptr %t762
  %t763 = alloca ptr, i32 3
  %t764 = getelementptr ptr, ptr %t763, i32 0
  store ptr %t762, ptr %t764
  %t765 = getelementptr ptr, ptr %t763, i32 1
  store ptr %t757, ptr %t765
  %t766 = getelementptr ptr, ptr %t763, i32 2
  store ptr %t759, ptr %t766
  %t767 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t752, ptr %t760, ptr %t763, ptr %t767, i32 3, i32 0)
  br label %L91
L91:
  br label %bb147
bb147:
  store i32 10, ptr %t20
  store float 0.0, ptr %t24
  store float 0.0, ptr %t25
  %t768 = load float, ptr %t24
  %t769 = fsub float 0.0, %t768
  %t770 = load float, ptr %t25
  %t771 = call float @llvm.fabs.f32(float %t769)
  %t773 = bitcast float %t770 to i32
  %t774 = and i32 %t773, -2147483648
  %t772 = icmp ne i32 %t774, 0
  %t775 = fsub float 0.0, %t771
  %t776 = select i1 %t772, float %t775, float %t771
  store float %t776, ptr %t22
  %t777 = load float, ptr %t22
  %t778 = fadd float %t777, 5.000000237487257e-4
  %t779 = fcmp olt float %t778, 0.0
  br i1 %t779, label %L20100, label %arith_if_zero84
arith_if_zero84:
  %t780 = fcmp oeq float %t778, 0.0
  br i1 %t780, label %L10100, label %L40100
L40100:
  %t781 = load float, ptr %t22
  %t782 = fsub float %t781, 4.999999873689376e-5
  %t783 = fcmp olt float %t782, 0.0
  br i1 %t783, label %L10100, label %arith_if_zero85
arith_if_zero85:
  %t784 = fcmp oeq float %t782, 0.0
  br i1 %t784, label %L10100, label %L20100
L10100:
  %t785 = load i32, ptr %t10
  %t786 = add i32 %t785, 1
  store i32 %t786, ptr %t10
  br label %bb154
bb154:
  %t787 = load i32, ptr %t19
  %t788 = load i32, ptr %t20
  %t789 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t790 = alloca i32, i32 1
  %t791 = getelementptr i32, ptr %t790, i32 0
  store i32 %t788, ptr %t791
  %t792 = alloca ptr, i32 1
  %t793 = getelementptr ptr, ptr %t792, i32 0
  store ptr %t791, ptr %t793
  %t794 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t787, ptr %t789, ptr %t792, ptr %t794, i32 1, i32 0)
  br label %bb155
bb155:
  br label %L101
L20100:
  %t795 = load i32, ptr %t11
  %t796 = add i32 %t795, 1
  store i32 %t796, ptr %t11
  br label %bb157
bb157:
  store float 0.0, ptr %t23
  %t797 = load i32, ptr %t19
  %t798 = load i32, ptr %t20
  %t799 = load float, ptr %t22
  %t800 = load float, ptr %t23
  %t801 = fpext float %t799 to double
  %t802 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t801)
  %t803 = fpext float %t800 to double
  %t804 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t803)
  %t805 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t806 = alloca i32, i32 1
  %t807 = getelementptr i32, ptr %t806, i32 0
  store i32 %t798, ptr %t807
  %t808 = alloca ptr, i32 3
  %t809 = getelementptr ptr, ptr %t808, i32 0
  store ptr %t807, ptr %t809
  %t810 = getelementptr ptr, ptr %t808, i32 1
  store ptr %t802, ptr %t810
  %t811 = getelementptr ptr, ptr %t808, i32 2
  store ptr %t804, ptr %t811
  %t812 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t797, ptr %t805, ptr %t808, ptr %t812, i32 3, i32 0)
  br label %L101
L101:
  br label %bb160
bb160:
  store i32 11, ptr %t20
  store float 1.5e0, ptr %t24
  store float 2.0e0, ptr %t25
  %t813 = load float, ptr %t24
  %t814 = load float, ptr %t25
  %t815 = fadd float %t813, %t814
  %t816 = load float, ptr %t24
  %t817 = load float, ptr %t25
  %t818 = fsub float %t816, %t817
  %t819 = call float @llvm.fabs.f32(float %t815)
  %t821 = bitcast float %t818 to i32
  %t822 = and i32 %t821, -2147483648
  %t820 = icmp ne i32 %t822, 0
  %t823 = fsub float 0.0, %t819
  %t824 = select i1 %t820, float %t823, float %t819
  store float %t824, ptr %t22
  %t825 = load float, ptr %t22
  %t826 = fadd float %t825, 3.500200033187866e0
  %t827 = fcmp olt float %t826, 0.0
  br i1 %t827, label %L20110, label %arith_if_zero86
arith_if_zero86:
  %t828 = fcmp oeq float %t826, 0.0
  br i1 %t828, label %L10110, label %L40110
L40110:
  %t829 = load float, ptr %t22
  %t830 = fadd float %t829, 3.499799966812134e0
  %t831 = fcmp olt float %t830, 0.0
  br i1 %t831, label %L10110, label %arith_if_zero87
arith_if_zero87:
  %t832 = fcmp oeq float %t830, 0.0
  br i1 %t832, label %L10110, label %L20110
L10110:
  %t833 = load i32, ptr %t10
  %t834 = add i32 %t833, 1
  store i32 %t834, ptr %t10
  br label %bb167
bb167:
  %t835 = load i32, ptr %t19
  %t836 = load i32, ptr %t20
  %t837 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t838 = alloca i32, i32 1
  %t839 = getelementptr i32, ptr %t838, i32 0
  store i32 %t836, ptr %t839
  %t840 = alloca ptr, i32 1
  %t841 = getelementptr ptr, ptr %t840, i32 0
  store ptr %t839, ptr %t841
  %t842 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t835, ptr %t837, ptr %t840, ptr %t842, i32 1, i32 0)
  br label %bb168
bb168:
  br label %L111
L20110:
  %t843 = load i32, ptr %t11
  %t844 = add i32 %t843, 1
  store i32 %t844, ptr %t11
  br label %bb170
bb170:
  %t845 = fsub float 0.0, 3.5e0
  store float %t845, ptr %t23
  %t846 = load i32, ptr %t19
  %t847 = load i32, ptr %t20
  %t848 = load float, ptr %t22
  %t849 = load float, ptr %t23
  %t850 = fpext float %t848 to double
  %t851 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t850)
  %t852 = fpext float %t849 to double
  %t853 = call ptr @col6forge_fmt_e(i32 12, i32 5, i32 0, i32 0, i32 0, double %t852)
  %t854 = getelementptr [79 x i8], ptr @str15, i32 0, i32 0
  %t855 = alloca i32, i32 1
  %t856 = getelementptr i32, ptr %t855, i32 0
  store i32 %t847, ptr %t856
  %t857 = alloca ptr, i32 3
  %t858 = getelementptr ptr, ptr %t857, i32 0
  store ptr %t856, ptr %t858
  %t859 = getelementptr ptr, ptr %t857, i32 1
  store ptr %t851, ptr %t859
  %t860 = getelementptr ptr, ptr %t857, i32 2
  store ptr %t853, ptr %t860
  %t861 = getelementptr [4 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t846, ptr %t854, ptr %t857, ptr %t861, i32 3, i32 0)
  br label %L111
L111:
  br label %bb173
bb173:
  %t862 = load i32, ptr %t19
  %t863 = getelementptr [24 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t862, ptr %t863, ptr null, ptr null, i32 0, i32 0)
  br label %L16104
L16104:
  br label %bb175
bb175:
  store i32 12, ptr %t20
  store i32 0, ptr %t26
  store i32 0, ptr %t27
  %t864 = load i32, ptr %t26
  %t865 = load i32, ptr %t27
  %t866 = call i32 @llvm.abs.i32(i32 %t864, i1 0)
  %t867 = icmp slt i32 %t865, 0
  %t868 = sub i32 0, %t866
  %t869 = select i1 %t867, i32 %t868, i32 %t866
  store i32 %t869, ptr %t28
  %t870 = load i32, ptr %t28
  %t871 = sub i32 %t870, 0
  %t872 = icmp slt i32 %t871, 0
  br i1 %t872, label %L20120, label %arith_if_zero88
arith_if_zero88:
  %t873 = icmp eq i32 %t871, 0
  br i1 %t873, label %L10120, label %L20120
L10120:
  %t874 = load i32, ptr %t10
  %t875 = add i32 %t874, 1
  store i32 %t875, ptr %t10
  br label %bb181
bb181:
  %t876 = load i32, ptr %t19
  %t877 = load i32, ptr %t20
  %t878 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t879 = alloca i32, i32 1
  %t880 = getelementptr i32, ptr %t879, i32 0
  store i32 %t877, ptr %t880
  %t881 = alloca ptr, i32 1
  %t882 = getelementptr ptr, ptr %t881, i32 0
  store ptr %t880, ptr %t882
  %t883 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t876, ptr %t878, ptr %t881, ptr %t883, i32 1, i32 0)
  br label %bb182
bb182:
  br label %L121
L20120:
  %t884 = load i32, ptr %t11
  %t885 = add i32 %t884, 1
  store i32 %t885, ptr %t11
  br label %bb184
bb184:
  store i32 0, ptr %t29
  %t886 = load i32, ptr %t19
  %t887 = load i32, ptr %t20
  %t888 = load i32, ptr %t28
  %t889 = load i32, ptr %t29
  %t890 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t891 = alloca i32, i32 3
  %t892 = getelementptr i32, ptr %t891, i32 0
  store i32 %t887, ptr %t892
  %t893 = getelementptr i32, ptr %t891, i32 1
  store i32 %t888, ptr %t893
  %t894 = getelementptr i32, ptr %t891, i32 2
  store i32 %t889, ptr %t894
  %t895 = alloca ptr, i32 3
  %t896 = getelementptr ptr, ptr %t895, i32 0
  store ptr %t892, ptr %t896
  %t897 = getelementptr ptr, ptr %t895, i32 1
  store ptr %t893, ptr %t897
  %t898 = getelementptr ptr, ptr %t895, i32 2
  store ptr %t894, ptr %t898
  %t899 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t886, ptr %t890, ptr %t895, ptr %t899, i32 3, i32 0)
  br label %L121
L121:
  br label %bb187
bb187:
  store i32 13, ptr %t20
  store i32 2, ptr %t26
  store i32 0, ptr %t27
  %t900 = load i32, ptr %t26
  %t901 = load i32, ptr %t27
  %t902 = call i32 @llvm.abs.i32(i32 %t900, i1 0)
  %t903 = icmp slt i32 %t901, 0
  %t904 = sub i32 0, %t902
  %t905 = select i1 %t903, i32 %t904, i32 %t902
  store i32 %t905, ptr %t28
  %t906 = load i32, ptr %t28
  %t907 = sub i32 %t906, 2
  %t908 = icmp slt i32 %t907, 0
  br i1 %t908, label %L20130, label %arith_if_zero89
arith_if_zero89:
  %t909 = icmp eq i32 %t907, 0
  br i1 %t909, label %L10130, label %L20130
L10130:
  %t910 = load i32, ptr %t10
  %t911 = add i32 %t910, 1
  store i32 %t911, ptr %t10
  br label %bb193
bb193:
  %t912 = load i32, ptr %t19
  %t913 = load i32, ptr %t20
  %t914 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t915 = alloca i32, i32 1
  %t916 = getelementptr i32, ptr %t915, i32 0
  store i32 %t913, ptr %t916
  %t917 = alloca ptr, i32 1
  %t918 = getelementptr ptr, ptr %t917, i32 0
  store ptr %t916, ptr %t918
  %t919 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t912, ptr %t914, ptr %t917, ptr %t919, i32 1, i32 0)
  br label %bb194
bb194:
  br label %L131
L20130:
  %t920 = load i32, ptr %t11
  %t921 = add i32 %t920, 1
  store i32 %t921, ptr %t11
  br label %bb196
bb196:
  store i32 2, ptr %t29
  %t922 = load i32, ptr %t19
  %t923 = load i32, ptr %t20
  %t924 = load i32, ptr %t28
  %t925 = load i32, ptr %t29
  %t926 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t927 = alloca i32, i32 3
  %t928 = getelementptr i32, ptr %t927, i32 0
  store i32 %t923, ptr %t928
  %t929 = getelementptr i32, ptr %t927, i32 1
  store i32 %t924, ptr %t929
  %t930 = getelementptr i32, ptr %t927, i32 2
  store i32 %t925, ptr %t930
  %t931 = alloca ptr, i32 3
  %t932 = getelementptr ptr, ptr %t931, i32 0
  store ptr %t928, ptr %t932
  %t933 = getelementptr ptr, ptr %t931, i32 1
  store ptr %t929, ptr %t933
  %t934 = getelementptr ptr, ptr %t931, i32 2
  store ptr %t930, ptr %t934
  %t935 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t922, ptr %t926, ptr %t931, ptr %t935, i32 3, i32 0)
  br label %L131
L131:
  br label %bb199
bb199:
  store i32 14, ptr %t20
  %t936 = sub i32 0, 2
  store i32 %t936, ptr %t26
  store i32 0, ptr %t27
  %t937 = load i32, ptr %t26
  %t938 = load i32, ptr %t27
  %t939 = call i32 @llvm.abs.i32(i32 %t937, i1 0)
  %t940 = icmp slt i32 %t938, 0
  %t941 = sub i32 0, %t939
  %t942 = select i1 %t940, i32 %t941, i32 %t939
  store i32 %t942, ptr %t28
  %t943 = load i32, ptr %t28
  %t944 = sub i32 %t943, 2
  %t945 = icmp slt i32 %t944, 0
  br i1 %t945, label %L20140, label %arith_if_zero90
arith_if_zero90:
  %t946 = icmp eq i32 %t944, 0
  br i1 %t946, label %L10140, label %L20140
L10140:
  %t947 = load i32, ptr %t10
  %t948 = add i32 %t947, 1
  store i32 %t948, ptr %t10
  br label %bb205
bb205:
  %t949 = load i32, ptr %t19
  %t950 = load i32, ptr %t20
  %t951 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t952 = alloca i32, i32 1
  %t953 = getelementptr i32, ptr %t952, i32 0
  store i32 %t950, ptr %t953
  %t954 = alloca ptr, i32 1
  %t955 = getelementptr ptr, ptr %t954, i32 0
  store ptr %t953, ptr %t955
  %t956 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t949, ptr %t951, ptr %t954, ptr %t956, i32 1, i32 0)
  br label %bb206
bb206:
  br label %L141
L20140:
  %t957 = load i32, ptr %t11
  %t958 = add i32 %t957, 1
  store i32 %t958, ptr %t11
  br label %bb208
bb208:
  store i32 2, ptr %t29
  %t959 = load i32, ptr %t19
  %t960 = load i32, ptr %t20
  %t961 = load i32, ptr %t28
  %t962 = load i32, ptr %t29
  %t963 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t964 = alloca i32, i32 3
  %t965 = getelementptr i32, ptr %t964, i32 0
  store i32 %t960, ptr %t965
  %t966 = getelementptr i32, ptr %t964, i32 1
  store i32 %t961, ptr %t966
  %t967 = getelementptr i32, ptr %t964, i32 2
  store i32 %t962, ptr %t967
  %t968 = alloca ptr, i32 3
  %t969 = getelementptr ptr, ptr %t968, i32 0
  store ptr %t965, ptr %t969
  %t970 = getelementptr ptr, ptr %t968, i32 1
  store ptr %t966, ptr %t970
  %t971 = getelementptr ptr, ptr %t968, i32 2
  store ptr %t967, ptr %t971
  %t972 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t959, ptr %t963, ptr %t968, ptr %t972, i32 3, i32 0)
  br label %L141
L141:
  br label %bb211
bb211:
  store i32 15, ptr %t20
  store i32 0, ptr %t26
  store i32 5, ptr %t27
  %t973 = load i32, ptr %t26
  %t974 = load i32, ptr %t27
  %t975 = call i32 @llvm.abs.i32(i32 %t973, i1 0)
  %t976 = icmp slt i32 %t974, 0
  %t977 = sub i32 0, %t975
  %t978 = select i1 %t976, i32 %t977, i32 %t975
  store i32 %t978, ptr %t28
  %t979 = load i32, ptr %t28
  %t980 = sub i32 %t979, 0
  %t981 = icmp slt i32 %t980, 0
  br i1 %t981, label %L20150, label %arith_if_zero91
arith_if_zero91:
  %t982 = icmp eq i32 %t980, 0
  br i1 %t982, label %L10150, label %L20150
L10150:
  %t983 = load i32, ptr %t10
  %t984 = add i32 %t983, 1
  store i32 %t984, ptr %t10
  br label %bb217
bb217:
  %t985 = load i32, ptr %t19
  %t986 = load i32, ptr %t20
  %t987 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t988 = alloca i32, i32 1
  %t989 = getelementptr i32, ptr %t988, i32 0
  store i32 %t986, ptr %t989
  %t990 = alloca ptr, i32 1
  %t991 = getelementptr ptr, ptr %t990, i32 0
  store ptr %t989, ptr %t991
  %t992 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t985, ptr %t987, ptr %t990, ptr %t992, i32 1, i32 0)
  br label %bb218
bb218:
  br label %L151
L20150:
  %t993 = load i32, ptr %t11
  %t994 = add i32 %t993, 1
  store i32 %t994, ptr %t11
  br label %bb220
bb220:
  store i32 0, ptr %t29
  %t995 = load i32, ptr %t19
  %t996 = load i32, ptr %t20
  %t997 = load i32, ptr %t28
  %t998 = load i32, ptr %t29
  %t999 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1000 = alloca i32, i32 3
  %t1001 = getelementptr i32, ptr %t1000, i32 0
  store i32 %t996, ptr %t1001
  %t1002 = getelementptr i32, ptr %t1000, i32 1
  store i32 %t997, ptr %t1002
  %t1003 = getelementptr i32, ptr %t1000, i32 2
  store i32 %t998, ptr %t1003
  %t1004 = alloca ptr, i32 3
  %t1005 = getelementptr ptr, ptr %t1004, i32 0
  store ptr %t1001, ptr %t1005
  %t1006 = getelementptr ptr, ptr %t1004, i32 1
  store ptr %t1002, ptr %t1006
  %t1007 = getelementptr ptr, ptr %t1004, i32 2
  store ptr %t1003, ptr %t1007
  %t1008 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t995, ptr %t999, ptr %t1004, ptr %t1008, i32 3, i32 0)
  br label %L151
L151:
  br label %bb223
bb223:
  store i32 16, ptr %t20
  store i32 2, ptr %t26
  store i32 5, ptr %t27
  %t1009 = load i32, ptr %t26
  %t1010 = load i32, ptr %t27
  %t1011 = call i32 @llvm.abs.i32(i32 %t1009, i1 0)
  %t1012 = icmp slt i32 %t1010, 0
  %t1013 = sub i32 0, %t1011
  %t1014 = select i1 %t1012, i32 %t1013, i32 %t1011
  store i32 %t1014, ptr %t28
  %t1015 = load i32, ptr %t28
  %t1016 = sub i32 %t1015, 2
  %t1017 = icmp slt i32 %t1016, 0
  br i1 %t1017, label %L20160, label %arith_if_zero92
arith_if_zero92:
  %t1018 = icmp eq i32 %t1016, 0
  br i1 %t1018, label %L10160, label %L20160
L10160:
  %t1019 = load i32, ptr %t10
  %t1020 = add i32 %t1019, 1
  store i32 %t1020, ptr %t10
  br label %bb229
bb229:
  %t1021 = load i32, ptr %t19
  %t1022 = load i32, ptr %t20
  %t1023 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t1024 = alloca i32, i32 1
  %t1025 = getelementptr i32, ptr %t1024, i32 0
  store i32 %t1022, ptr %t1025
  %t1026 = alloca ptr, i32 1
  %t1027 = getelementptr ptr, ptr %t1026, i32 0
  store ptr %t1025, ptr %t1027
  %t1028 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1021, ptr %t1023, ptr %t1026, ptr %t1028, i32 1, i32 0)
  br label %bb230
bb230:
  br label %L161
L20160:
  %t1029 = load i32, ptr %t11
  %t1030 = add i32 %t1029, 1
  store i32 %t1030, ptr %t11
  br label %bb232
bb232:
  store i32 2, ptr %t29
  %t1031 = load i32, ptr %t19
  %t1032 = load i32, ptr %t20
  %t1033 = load i32, ptr %t28
  %t1034 = load i32, ptr %t29
  %t1035 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1036 = alloca i32, i32 3
  %t1037 = getelementptr i32, ptr %t1036, i32 0
  store i32 %t1032, ptr %t1037
  %t1038 = getelementptr i32, ptr %t1036, i32 1
  store i32 %t1033, ptr %t1038
  %t1039 = getelementptr i32, ptr %t1036, i32 2
  store i32 %t1034, ptr %t1039
  %t1040 = alloca ptr, i32 3
  %t1041 = getelementptr ptr, ptr %t1040, i32 0
  store ptr %t1037, ptr %t1041
  %t1042 = getelementptr ptr, ptr %t1040, i32 1
  store ptr %t1038, ptr %t1042
  %t1043 = getelementptr ptr, ptr %t1040, i32 2
  store ptr %t1039, ptr %t1043
  %t1044 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1031, ptr %t1035, ptr %t1040, ptr %t1044, i32 3, i32 0)
  br label %L161
L161:
  br label %bb235
bb235:
  store i32 17, ptr %t20
  %t1045 = sub i32 0, 2
  store i32 %t1045, ptr %t26
  store i32 5, ptr %t27
  %t1046 = load i32, ptr %t26
  %t1047 = load i32, ptr %t27
  %t1048 = call i32 @llvm.abs.i32(i32 %t1046, i1 0)
  %t1049 = icmp slt i32 %t1047, 0
  %t1050 = sub i32 0, %t1048
  %t1051 = select i1 %t1049, i32 %t1050, i32 %t1048
  store i32 %t1051, ptr %t28
  %t1052 = load i32, ptr %t28
  %t1053 = sub i32 %t1052, 2
  %t1054 = icmp slt i32 %t1053, 0
  br i1 %t1054, label %L20170, label %arith_if_zero93
arith_if_zero93:
  %t1055 = icmp eq i32 %t1053, 0
  br i1 %t1055, label %L10170, label %L20170
L10170:
  %t1056 = load i32, ptr %t10
  %t1057 = add i32 %t1056, 1
  store i32 %t1057, ptr %t10
  br label %bb241
bb241:
  %t1058 = load i32, ptr %t19
  %t1059 = load i32, ptr %t20
  %t1060 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t1061 = alloca i32, i32 1
  %t1062 = getelementptr i32, ptr %t1061, i32 0
  store i32 %t1059, ptr %t1062
  %t1063 = alloca ptr, i32 1
  %t1064 = getelementptr ptr, ptr %t1063, i32 0
  store ptr %t1062, ptr %t1064
  %t1065 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1058, ptr %t1060, ptr %t1063, ptr %t1065, i32 1, i32 0)
  br label %bb242
bb242:
  br label %L171
L20170:
  %t1066 = load i32, ptr %t11
  %t1067 = add i32 %t1066, 1
  store i32 %t1067, ptr %t11
  br label %bb244
bb244:
  store i32 2, ptr %t29
  %t1068 = load i32, ptr %t19
  %t1069 = load i32, ptr %t20
  %t1070 = load i32, ptr %t28
  %t1071 = load i32, ptr %t29
  %t1072 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1073 = alloca i32, i32 3
  %t1074 = getelementptr i32, ptr %t1073, i32 0
  store i32 %t1069, ptr %t1074
  %t1075 = getelementptr i32, ptr %t1073, i32 1
  store i32 %t1070, ptr %t1075
  %t1076 = getelementptr i32, ptr %t1073, i32 2
  store i32 %t1071, ptr %t1076
  %t1077 = alloca ptr, i32 3
  %t1078 = getelementptr ptr, ptr %t1077, i32 0
  store ptr %t1074, ptr %t1078
  %t1079 = getelementptr ptr, ptr %t1077, i32 1
  store ptr %t1075, ptr %t1079
  %t1080 = getelementptr ptr, ptr %t1077, i32 2
  store ptr %t1076, ptr %t1080
  %t1081 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1068, ptr %t1072, ptr %t1077, ptr %t1081, i32 3, i32 0)
  br label %L171
L171:
  br label %bb247
bb247:
  store i32 18, ptr %t20
  store i32 0, ptr %t26
  %t1082 = sub i32 0, 5
  store i32 %t1082, ptr %t27
  %t1083 = load i32, ptr %t26
  %t1084 = load i32, ptr %t27
  %t1085 = call i32 @llvm.abs.i32(i32 %t1083, i1 0)
  %t1086 = icmp slt i32 %t1084, 0
  %t1087 = sub i32 0, %t1085
  %t1088 = select i1 %t1086, i32 %t1087, i32 %t1085
  store i32 %t1088, ptr %t28
  %t1089 = load i32, ptr %t28
  %t1090 = sub i32 %t1089, 0
  %t1091 = icmp slt i32 %t1090, 0
  br i1 %t1091, label %L20180, label %arith_if_zero94
arith_if_zero94:
  %t1092 = icmp eq i32 %t1090, 0
  br i1 %t1092, label %L10180, label %L20180
L10180:
  %t1093 = load i32, ptr %t10
  %t1094 = add i32 %t1093, 1
  store i32 %t1094, ptr %t10
  br label %bb253
bb253:
  %t1095 = load i32, ptr %t19
  %t1096 = load i32, ptr %t20
  %t1097 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t1098 = alloca i32, i32 1
  %t1099 = getelementptr i32, ptr %t1098, i32 0
  store i32 %t1096, ptr %t1099
  %t1100 = alloca ptr, i32 1
  %t1101 = getelementptr ptr, ptr %t1100, i32 0
  store ptr %t1099, ptr %t1101
  %t1102 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1095, ptr %t1097, ptr %t1100, ptr %t1102, i32 1, i32 0)
  br label %bb254
bb254:
  br label %L181
L20180:
  %t1103 = load i32, ptr %t11
  %t1104 = add i32 %t1103, 1
  store i32 %t1104, ptr %t11
  br label %bb256
bb256:
  store i32 0, ptr %t29
  %t1105 = load i32, ptr %t19
  %t1106 = load i32, ptr %t20
  %t1107 = load i32, ptr %t28
  %t1108 = load i32, ptr %t29
  %t1109 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1110 = alloca i32, i32 3
  %t1111 = getelementptr i32, ptr %t1110, i32 0
  store i32 %t1106, ptr %t1111
  %t1112 = getelementptr i32, ptr %t1110, i32 1
  store i32 %t1107, ptr %t1112
  %t1113 = getelementptr i32, ptr %t1110, i32 2
  store i32 %t1108, ptr %t1113
  %t1114 = alloca ptr, i32 3
  %t1115 = getelementptr ptr, ptr %t1114, i32 0
  store ptr %t1111, ptr %t1115
  %t1116 = getelementptr ptr, ptr %t1114, i32 1
  store ptr %t1112, ptr %t1116
  %t1117 = getelementptr ptr, ptr %t1114, i32 2
  store ptr %t1113, ptr %t1117
  %t1118 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1105, ptr %t1109, ptr %t1114, ptr %t1118, i32 3, i32 0)
  br label %L181
L181:
  br label %bb259
bb259:
  store i32 19, ptr %t20
  %t1119 = sub i32 0, 2
  store i32 %t1119, ptr %t26
  %t1120 = sub i32 0, 5
  store i32 %t1120, ptr %t27
  %t1121 = load i32, ptr %t26
  %t1122 = load i32, ptr %t27
  %t1123 = call i32 @llvm.abs.i32(i32 %t1121, i1 0)
  %t1124 = icmp slt i32 %t1122, 0
  %t1125 = sub i32 0, %t1123
  %t1126 = select i1 %t1124, i32 %t1125, i32 %t1123
  store i32 %t1126, ptr %t28
  %t1127 = load i32, ptr %t28
  %t1128 = add i32 %t1127, 2
  %t1129 = icmp slt i32 %t1128, 0
  br i1 %t1129, label %L20190, label %arith_if_zero95
arith_if_zero95:
  %t1130 = icmp eq i32 %t1128, 0
  br i1 %t1130, label %L10190, label %L20190
L10190:
  %t1131 = load i32, ptr %t10
  %t1132 = add i32 %t1131, 1
  store i32 %t1132, ptr %t10
  br label %bb265
bb265:
  %t1133 = load i32, ptr %t19
  %t1134 = load i32, ptr %t20
  %t1135 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t1136 = alloca i32, i32 1
  %t1137 = getelementptr i32, ptr %t1136, i32 0
  store i32 %t1134, ptr %t1137
  %t1138 = alloca ptr, i32 1
  %t1139 = getelementptr ptr, ptr %t1138, i32 0
  store ptr %t1137, ptr %t1139
  %t1140 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1133, ptr %t1135, ptr %t1138, ptr %t1140, i32 1, i32 0)
  br label %bb266
bb266:
  br label %L191
L20190:
  %t1141 = load i32, ptr %t11
  %t1142 = add i32 %t1141, 1
  store i32 %t1142, ptr %t11
  br label %bb268
bb268:
  %t1143 = sub i32 0, 2
  store i32 %t1143, ptr %t29
  %t1144 = load i32, ptr %t19
  %t1145 = load i32, ptr %t20
  %t1146 = load i32, ptr %t28
  %t1147 = load i32, ptr %t29
  %t1148 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1149 = alloca i32, i32 3
  %t1150 = getelementptr i32, ptr %t1149, i32 0
  store i32 %t1145, ptr %t1150
  %t1151 = getelementptr i32, ptr %t1149, i32 1
  store i32 %t1146, ptr %t1151
  %t1152 = getelementptr i32, ptr %t1149, i32 2
  store i32 %t1147, ptr %t1152
  %t1153 = alloca ptr, i32 3
  %t1154 = getelementptr ptr, ptr %t1153, i32 0
  store ptr %t1150, ptr %t1154
  %t1155 = getelementptr ptr, ptr %t1153, i32 1
  store ptr %t1151, ptr %t1155
  %t1156 = getelementptr ptr, ptr %t1153, i32 2
  store ptr %t1152, ptr %t1156
  %t1157 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1144, ptr %t1148, ptr %t1153, ptr %t1157, i32 3, i32 0)
  br label %L191
L191:
  br label %bb271
bb271:
  store i32 20, ptr %t20
  store i32 2, ptr %t26
  %t1158 = sub i32 0, 5
  store i32 %t1158, ptr %t27
  %t1159 = load i32, ptr %t26
  %t1160 = load i32, ptr %t27
  %t1161 = call i32 @llvm.abs.i32(i32 %t1159, i1 0)
  %t1162 = icmp slt i32 %t1160, 0
  %t1163 = sub i32 0, %t1161
  %t1164 = select i1 %t1162, i32 %t1163, i32 %t1161
  store i32 %t1164, ptr %t28
  %t1165 = load i32, ptr %t28
  %t1166 = add i32 %t1165, 2
  %t1167 = icmp slt i32 %t1166, 0
  br i1 %t1167, label %L20200, label %arith_if_zero96
arith_if_zero96:
  %t1168 = icmp eq i32 %t1166, 0
  br i1 %t1168, label %L10200, label %L20200
L10200:
  %t1169 = load i32, ptr %t10
  %t1170 = add i32 %t1169, 1
  store i32 %t1170, ptr %t10
  br label %bb277
bb277:
  %t1171 = load i32, ptr %t19
  %t1172 = load i32, ptr %t20
  %t1173 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t1174 = alloca i32, i32 1
  %t1175 = getelementptr i32, ptr %t1174, i32 0
  store i32 %t1172, ptr %t1175
  %t1176 = alloca ptr, i32 1
  %t1177 = getelementptr ptr, ptr %t1176, i32 0
  store ptr %t1175, ptr %t1177
  %t1178 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1171, ptr %t1173, ptr %t1176, ptr %t1178, i32 1, i32 0)
  br label %bb278
bb278:
  br label %L201
L20200:
  %t1179 = load i32, ptr %t11
  %t1180 = add i32 %t1179, 1
  store i32 %t1180, ptr %t11
  br label %bb280
bb280:
  %t1181 = sub i32 0, 2
  store i32 %t1181, ptr %t29
  %t1182 = load i32, ptr %t19
  %t1183 = load i32, ptr %t20
  %t1184 = load i32, ptr %t28
  %t1185 = load i32, ptr %t29
  %t1186 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1187 = alloca i32, i32 3
  %t1188 = getelementptr i32, ptr %t1187, i32 0
  store i32 %t1183, ptr %t1188
  %t1189 = getelementptr i32, ptr %t1187, i32 1
  store i32 %t1184, ptr %t1189
  %t1190 = getelementptr i32, ptr %t1187, i32 2
  store i32 %t1185, ptr %t1190
  %t1191 = alloca ptr, i32 3
  %t1192 = getelementptr ptr, ptr %t1191, i32 0
  store ptr %t1188, ptr %t1192
  %t1193 = getelementptr ptr, ptr %t1191, i32 1
  store ptr %t1189, ptr %t1193
  %t1194 = getelementptr ptr, ptr %t1191, i32 2
  store ptr %t1190, ptr %t1194
  %t1195 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1182, ptr %t1186, ptr %t1191, ptr %t1195, i32 3, i32 0)
  br label %L201
L201:
  br label %bb283
bb283:
  store i32 21, ptr %t20
  store i32 0, ptr %t27
  store i32 0, ptr %t30
  %t1196 = load i32, ptr %t27
  %t1197 = sub i32 0, %t1196
  %t1198 = load i32, ptr %t30
  %t1199 = call i32 @llvm.abs.i32(i32 %t1197, i1 0)
  %t1200 = icmp slt i32 %t1198, 0
  %t1201 = sub i32 0, %t1199
  %t1202 = select i1 %t1200, i32 %t1201, i32 %t1199
  store i32 %t1202, ptr %t28
  %t1203 = load i32, ptr %t28
  %t1204 = sub i32 %t1203, 0
  %t1205 = icmp slt i32 %t1204, 0
  br i1 %t1205, label %L20210, label %arith_if_zero97
arith_if_zero97:
  %t1206 = icmp eq i32 %t1204, 0
  br i1 %t1206, label %L10210, label %L20210
L10210:
  %t1207 = load i32, ptr %t10
  %t1208 = add i32 %t1207, 1
  store i32 %t1208, ptr %t10
  br label %bb289
bb289:
  %t1209 = load i32, ptr %t19
  %t1210 = load i32, ptr %t20
  %t1211 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t1212 = alloca i32, i32 1
  %t1213 = getelementptr i32, ptr %t1212, i32 0
  store i32 %t1210, ptr %t1213
  %t1214 = alloca ptr, i32 1
  %t1215 = getelementptr ptr, ptr %t1214, i32 0
  store ptr %t1213, ptr %t1215
  %t1216 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1209, ptr %t1211, ptr %t1214, ptr %t1216, i32 1, i32 0)
  br label %bb290
bb290:
  br label %L211
L20210:
  %t1217 = load i32, ptr %t11
  %t1218 = add i32 %t1217, 1
  store i32 %t1218, ptr %t11
  br label %bb292
bb292:
  store i32 0, ptr %t29
  %t1219 = load i32, ptr %t19
  %t1220 = load i32, ptr %t20
  %t1221 = load i32, ptr %t28
  %t1222 = load i32, ptr %t29
  %t1223 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1224 = alloca i32, i32 3
  %t1225 = getelementptr i32, ptr %t1224, i32 0
  store i32 %t1220, ptr %t1225
  %t1226 = getelementptr i32, ptr %t1224, i32 1
  store i32 %t1221, ptr %t1226
  %t1227 = getelementptr i32, ptr %t1224, i32 2
  store i32 %t1222, ptr %t1227
  %t1228 = alloca ptr, i32 3
  %t1229 = getelementptr ptr, ptr %t1228, i32 0
  store ptr %t1225, ptr %t1229
  %t1230 = getelementptr ptr, ptr %t1228, i32 1
  store ptr %t1226, ptr %t1230
  %t1231 = getelementptr ptr, ptr %t1228, i32 2
  store ptr %t1227, ptr %t1231
  %t1232 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1219, ptr %t1223, ptr %t1228, ptr %t1232, i32 3, i32 0)
  br label %L211
L211:
  br label %bb295
bb295:
  store i32 22, ptr %t20
  store i32 2, ptr %t27
  store i32 3, ptr %t30
  %t1233 = load i32, ptr %t27
  %t1234 = load i32, ptr %t30
  %t1235 = add i32 %t1233, %t1234
  %t1236 = load i32, ptr %t27
  %t1237 = load i32, ptr %t30
  %t1238 = sub i32 %t1236, %t1237
  %t1239 = call i32 @llvm.abs.i32(i32 %t1235, i1 0)
  %t1240 = icmp slt i32 %t1238, 0
  %t1241 = sub i32 0, %t1239
  %t1242 = select i1 %t1240, i32 %t1241, i32 %t1239
  store i32 %t1242, ptr %t28
  %t1243 = load i32, ptr %t28
  %t1244 = add i32 %t1243, 5
  %t1245 = icmp slt i32 %t1244, 0
  br i1 %t1245, label %L20220, label %arith_if_zero98
arith_if_zero98:
  %t1246 = icmp eq i32 %t1244, 0
  br i1 %t1246, label %L10220, label %L20220
L10220:
  %t1247 = load i32, ptr %t10
  %t1248 = add i32 %t1247, 1
  store i32 %t1248, ptr %t10
  br label %bb301
bb301:
  %t1249 = load i32, ptr %t19
  %t1250 = load i32, ptr %t20
  %t1251 = getelementptr [19 x i8], ptr @str14, i32 0, i32 0
  %t1252 = alloca i32, i32 1
  %t1253 = getelementptr i32, ptr %t1252, i32 0
  store i32 %t1250, ptr %t1253
  %t1254 = alloca ptr, i32 1
  %t1255 = getelementptr ptr, ptr %t1254, i32 0
  store ptr %t1253, ptr %t1255
  %t1256 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1249, ptr %t1251, ptr %t1254, ptr %t1256, i32 1, i32 0)
  br label %bb302
bb302:
  br label %L221
L20220:
  %t1257 = load i32, ptr %t11
  %t1258 = add i32 %t1257, 1
  store i32 %t1258, ptr %t11
  br label %bb304
bb304:
  %t1259 = sub i32 0, 5
  store i32 %t1259, ptr %t29
  %t1260 = load i32, ptr %t19
  %t1261 = load i32, ptr %t20
  %t1262 = load i32, ptr %t28
  %t1263 = load i32, ptr %t29
  %t1264 = getelementptr [79 x i8], ptr @str18, i32 0, i32 0
  %t1265 = alloca i32, i32 3
  %t1266 = getelementptr i32, ptr %t1265, i32 0
  store i32 %t1261, ptr %t1266
  %t1267 = getelementptr i32, ptr %t1265, i32 1
  store i32 %t1262, ptr %t1267
  %t1268 = getelementptr i32, ptr %t1265, i32 2
  store i32 %t1263, ptr %t1268
  %t1269 = alloca ptr, i32 3
  %t1270 = getelementptr ptr, ptr %t1269, i32 0
  store ptr %t1266, ptr %t1270
  %t1271 = getelementptr ptr, ptr %t1269, i32 1
  store ptr %t1267, ptr %t1271
  %t1272 = getelementptr ptr, ptr %t1269, i32 2
  store ptr %t1268, ptr %t1272
  %t1273 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1260, ptr %t1264, ptr %t1269, ptr %t1273, i32 3, i32 0)
  br label %L221
L221:
  br label %bb307
bb307:
  %t1274 = load i32, ptr %t10
  %t1275 = load i32, ptr %t11
  %t1276 = add i32 %t1274, %t1275
  %t1277 = load i32, ptr %t12
  %t1278 = add i32 %t1276, %t1277
  %t1279 = load i32, ptr %t13
  %t1280 = add i32 %t1278, %t1279
  store i32 %t1280, ptr %t15
  %t1281 = load i32, ptr %t18
  %t1282 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1281, ptr %t1282, ptr null, ptr null, i32 0, i32 0)
  br label %bb309
bb309:
  %t1283 = load i32, ptr %t18
  %t1284 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1283, ptr %t1284, ptr null, ptr null, i32 0, i32 0)
  br label %bb310
bb310:
  %t1285 = load i32, ptr %t18
  %t1286 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1285, ptr %t1286, ptr null, ptr null, i32 0, i32 0)
  br label %bb311
bb311:
  %t1287 = load i32, ptr %t18
  %t1288 = load i32, ptr %t10
  %t1289 = getelementptr [40 x i8], ptr @str20, i32 0, i32 0
  %t1290 = alloca i32, i32 1
  %t1291 = getelementptr i32, ptr %t1290, i32 0
  store i32 %t1288, ptr %t1291
  %t1292 = alloca ptr, i32 1
  %t1293 = getelementptr ptr, ptr %t1292, i32 0
  store ptr %t1291, ptr %t1293
  %t1294 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1287, ptr %t1289, ptr %t1292, ptr %t1294, i32 1, i32 0)
  br label %bb312
bb312:
  %t1295 = load i32, ptr %t18
  %t1296 = load i32, ptr %t11
  %t1297 = getelementptr [40 x i8], ptr @str21, i32 0, i32 0
  %t1298 = alloca i32, i32 1
  %t1299 = getelementptr i32, ptr %t1298, i32 0
  store i32 %t1296, ptr %t1299
  %t1300 = alloca ptr, i32 1
  %t1301 = getelementptr ptr, ptr %t1300, i32 0
  store ptr %t1299, ptr %t1301
  %t1302 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1295, ptr %t1297, ptr %t1300, ptr %t1302, i32 1, i32 0)
  br label %bb313
bb313:
  %t1303 = load i32, ptr %t18
  %t1304 = load i32, ptr %t12
  %t1305 = getelementptr [41 x i8], ptr @str22, i32 0, i32 0
  %t1306 = alloca i32, i32 1
  %t1307 = getelementptr i32, ptr %t1306, i32 0
  store i32 %t1304, ptr %t1307
  %t1308 = alloca ptr, i32 1
  %t1309 = getelementptr ptr, ptr %t1308, i32 0
  store ptr %t1307, ptr %t1309
  %t1310 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1303, ptr %t1305, ptr %t1308, ptr %t1310, i32 1, i32 0)
  br label %bb314
bb314:
  %t1311 = load i32, ptr %t18
  %t1312 = load i32, ptr %t13
  %t1313 = getelementptr [52 x i8], ptr @str23, i32 0, i32 0
  %t1314 = alloca i32, i32 1
  %t1315 = getelementptr i32, ptr %t1314, i32 0
  store i32 %t1312, ptr %t1315
  %t1316 = alloca ptr, i32 1
  %t1317 = getelementptr ptr, ptr %t1316, i32 0
  store ptr %t1315, ptr %t1317
  %t1318 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1311, ptr %t1313, ptr %t1316, ptr %t1318, i32 1, i32 0)
  br label %bb315
bb315:
  %t1319 = load i32, ptr %t18
  %t1320 = load i32, ptr %t15
  %t1321 = load i32, ptr %t15
  %t1322 = load i32, ptr %t14
  %t1323 = getelementptr [49 x i8], ptr @str24, i32 0, i32 0
  %t1324 = alloca i32, i32 2
  %t1325 = getelementptr i32, ptr %t1324, i32 0
  store i32 %t1321, ptr %t1325
  %t1326 = getelementptr i32, ptr %t1324, i32 1
  store i32 %t1322, ptr %t1326
  %t1327 = alloca ptr, i32 2
  %t1328 = getelementptr ptr, ptr %t1327, i32 0
  store ptr %t1325, ptr %t1328
  %t1329 = getelementptr ptr, ptr %t1327, i32 1
  store ptr %t1326, ptr %t1329
  %t1330 = getelementptr [3 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1319, ptr %t1323, ptr %t1327, ptr %t1330, i32 2, i32 0)
  br label %bb316
bb316:
  %t1331 = load i32, ptr %t18
  %t1332 = getelementptr [49 x i8], ptr @str26, i32 0, i32 0
  %t1333 = alloca i32, i32 4
  %t1334 = getelementptr i32, ptr %t1333, i32 0
  store i32 5, ptr %t1334
  %t1335 = getelementptr i32, ptr %t1333, i32 1
  store i32 5, ptr %t1335
  %t1336 = getelementptr i32, ptr %t1333, i32 2
  store i32 5, ptr %t1336
  %t1337 = getelementptr i32, ptr %t1333, i32 3
  store i32 5, ptr %t1337
  %t1338 = alloca ptr, i32 6
  %t1339 = getelementptr ptr, ptr %t1338, i32 0
  store ptr %t1334, ptr %t1339
  %t1340 = getelementptr ptr, ptr %t1338, i32 1
  store ptr %t1335, ptr %t1340
  %t1341 = getelementptr ptr, ptr %t1338, i32 2
  store ptr %t3, ptr %t1341
  %t1342 = getelementptr ptr, ptr %t1338, i32 3
  store ptr %t1336, ptr %t1342
  %t1343 = getelementptr ptr, ptr %t1338, i32 4
  store ptr %t1337, ptr %t1343
  %t1344 = getelementptr ptr, ptr %t1338, i32 5
  store ptr %t3, ptr %t1344
  %t1345 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1331, ptr %t1332, ptr %t1338, ptr %t1345, i32 6, i32 0)
  br label %bb317
bb317:
  %t1346 = load i32, ptr %t18
  %t1347 = getelementptr [44 x i8], ptr @str27, i32 0, i32 0
  %t1348 = alloca i32, i32 8
  %t1349 = getelementptr i32, ptr %t1348, i32 0
  store i32 13, ptr %t1349
  %t1350 = getelementptr i32, ptr %t1348, i32 1
  store i32 13, ptr %t1350
  %t1351 = getelementptr i32, ptr %t1348, i32 2
  store i32 20, ptr %t1351
  %t1352 = getelementptr i32, ptr %t1348, i32 3
  store i32 20, ptr %t1352
  %t1353 = getelementptr i32, ptr %t1348, i32 4
  store i32 10, ptr %t1353
  %t1354 = getelementptr i32, ptr %t1348, i32 5
  store i32 10, ptr %t1354
  %t1355 = getelementptr i32, ptr %t1348, i32 6
  store i32 13, ptr %t1355
  %t1356 = getelementptr i32, ptr %t1348, i32 7
  store i32 13, ptr %t1356
  %t1357 = alloca ptr, i32 12
  %t1358 = getelementptr ptr, ptr %t1357, i32 0
  store ptr %t1349, ptr %t1358
  %t1359 = getelementptr ptr, ptr %t1357, i32 1
  store ptr %t1350, ptr %t1359
  %t1360 = getelementptr ptr, ptr %t1357, i32 2
  store ptr %t7, ptr %t1360
  %t1361 = getelementptr ptr, ptr %t1357, i32 3
  store ptr %t1351, ptr %t1361
  %t1362 = getelementptr ptr, ptr %t1357, i32 4
  store ptr %t1352, ptr %t1362
  %t1363 = getelementptr ptr, ptr %t1357, i32 5
  store ptr %t5, ptr %t1363
  %t1364 = getelementptr ptr, ptr %t1357, i32 6
  store ptr %t1353, ptr %t1364
  %t1365 = getelementptr ptr, ptr %t1357, i32 7
  store ptr %t1354, ptr %t1365
  %t1366 = getelementptr ptr, ptr %t1357, i32 8
  store ptr %t6, ptr %t1366
  %t1367 = getelementptr ptr, ptr %t1357, i32 9
  store ptr %t1355, ptr %t1367
  %t1368 = getelementptr ptr, ptr %t1357, i32 10
  store ptr %t1356, ptr %t1368
  %t1369 = getelementptr ptr, ptr %t1357, i32 11
  store ptr %t9, ptr %t1369
  %t1370 = getelementptr [13 x i8], ptr @str28, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1346, ptr %t1347, ptr %t1357, ptr %t1370, i32 12, i32 0)
  br label %bb318
bb318:
  %t1371 = load i32, ptr %t18
  %t1372 = getelementptr [79 x i8], ptr @str29, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1371, ptr %t1372, ptr null, ptr null, i32 0, i32 0)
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
  br label %bb351
bb351:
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
@str7 = private unnamed_addr constant [110 x i8] c" \0A\0A  XSIGN - (161) INTRINSIC FUNCTIONS-- \0A\0A            SIGN, ISIGN (TRANSFER OF SIGN)\0A\0A  SUBSET REF. - 15.3 \0A\00", align 1
@str8 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str9 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str10 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str11 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [23 x i8] c"\0A        TEST OF SIGN\0A\00", align 1
@str14 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str15 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %s\0A                 CORRECT=  %s\0A\00", align 1
@str16 = private unnamed_addr constant [4 x i8] c"iss\00", align 1
@str17 = private unnamed_addr constant [24 x i8] c"\0A        TEST OF ISIGN\0A\00", align 1
@str18 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@str19 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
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
  call void @fm359_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare void @exit(i32)
declare float @llvm.fabs.f32(float)
declare ptr @col6forge_fmt_e(i32, i32, i32, i32, i32, double)
declare i32 @llvm.abs.i32(i32, i1)
