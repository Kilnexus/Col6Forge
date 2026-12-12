; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM406.f"
@fmt_fm406_39100 = private unnamed_addr constant [72 x i8] c" \0A INTER2 - (391) INTERNAL FILES -- USING WRITE\0A\0A SUBSET REF. - 12.2.5\0A\00", align 1
@fmt_fm406_39199 = private unnamed_addr constant [568 x i8] c"                                                 NOTE 1: OPTIONAL LEADING ZERO  \0A                                                    MAY BE BLANK FOR ABSOLUTE   \0A                                                    VALUE < 1                   \0A                                                 NOTE 2: LEADING PLUS SIGN IS   \0A                                                    OPTIONAL                    \0A                                                 NOTE 3: E EXPONENT MAY BE E+   \0A                                                    OR +0 BEFORE VALUE          \0A\00", align 1
@fmt_fm406_39101 = private unnamed_addr constant [5 x i8] c"%2d\0A\00", align 1
@fmt_fm406_39103 = private unnamed_addr constant [7 x i8] c"%3.1f\0A\00", align 1
@fmt_fm406_39104 = private unnamed_addr constant [7 x i8] c"%4.1f\0A\00", align 1
@fmt_fm406_39105 = private unnamed_addr constant [7 x i8] c"%4.2f\0A\00", align 1
@fmt_fm406_39106 = private unnamed_addr constant [8 x i8] c" %9.4E\0A\00", align 1
@fmt_fm406_39107 = private unnamed_addr constant [8 x i8] c" %8.4E\0A\00", align 1
@fmt_fm406_39108 = private unnamed_addr constant [5 x i8] c"%6c\0A\00", align 1
@fmt_fm406_39109 = private unnamed_addr constant [5 x i8] c"%4s\0A\00", align 1
@fmt_fm406_39110 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@fmt_fm406_39111 = private unnamed_addr constant [19 x i8] c"%5d %8.3f %5c %4s\0A\00", align 1
@fmt_fm406_39112 = private unnamed_addr constant [32 x i8] c"%7.3f %5c %5d %5s PROGRAMS ONE\0A\00", align 1
@fmt_fm406_39113 = private unnamed_addr constant [29 x i8] c"%9.4f %4d BVS %9.4f %1c %3s\0A\00", align 1
@fmt_fm406_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm406_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm406_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm406_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm406_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm406_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm406_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm406_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm406_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm406_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm406_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm406_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm406_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm406_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm406_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm406_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm406_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm406_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm406_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm406_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm406_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm406_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm406_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm406_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm406_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm406_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm406_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm406_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm406_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm406_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm406_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm406_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm406_() {
entry:
  %t0 = alloca i32
  %t1 = alloca i8, i32 4
  %t2 = alloca i8, i32 5
  %t3 = alloca i8, i32 10
  %t4 = alloca i8, i32 38
  %t5 = alloca i8, i32 38
  %t6 = alloca i8, i32 304
  %t7 = alloca i8, i32 13
  %t8 = alloca i8, i32 17
  %t9 = alloca i8, i32 17
  %t10 = alloca i8, i32 5
  %t11 = alloca i8, i32 20
  %t12 = alloca i8, i32 20
  %t13 = alloca i8, i32 10
  %t14 = alloca i8, i32 13
  %t15 = alloca i8, i32 31
  %t16 = alloca i8, i32 13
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
  %t29 = alloca i32
  %t30 = alloca i32
  %t31 = alloca float
  %t32 = alloca float
  br label %bb0
bb0:
  %t33 = alloca i8, i32 13
  %t34 = getelementptr i8, ptr %t33, i32 0
  store i8 86, ptr %t34
  %t35 = getelementptr i8, ptr %t33, i32 1
  store i8 69, ptr %t35
  %t36 = getelementptr i8, ptr %t33, i32 2
  store i8 82, ptr %t36
  %t37 = getelementptr i8, ptr %t33, i32 3
  store i8 83, ptr %t37
  %t38 = getelementptr i8, ptr %t33, i32 4
  store i8 73, ptr %t38
  %t39 = getelementptr i8, ptr %t33, i32 5
  store i8 79, ptr %t39
  %t40 = getelementptr i8, ptr %t33, i32 6
  store i8 78, ptr %t40
  %t41 = getelementptr i8, ptr %t33, i32 7
  store i8 32, ptr %t41
  %t42 = getelementptr i8, ptr %t33, i32 8
  store i8 50, ptr %t42
  %t43 = getelementptr i8, ptr %t33, i32 9
  store i8 46, ptr %t43
  %t44 = getelementptr i8, ptr %t33, i32 10
  store i8 49, ptr %t44
  %t45 = getelementptr i8, ptr %t33, i32 11
  store i8 32, ptr %t45
  %t46 = getelementptr i8, ptr %t33, i32 12
  store i8 32, ptr %t46
  %t47 = alloca i32
  store i32 0, ptr %t47
  br label %str_loop_cond0
str_loop_cond0:
  %t48 = load i32, ptr %t47
  %t49 = icmp slt i32 %t48, 13
  br i1 %t49, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t50 = icmp slt i32 %t48, 13
  br i1 %t50, label %str_copy2, label %str_pad3
str_copy2:
  %t51 = getelementptr i8, ptr %t33, i32 %t48
  %t52 = load i8, ptr %t51
  %t53 = getelementptr i8, ptr %t7, i32 %t48
  store i8 %t52, ptr %t53
  br label %str_loop_inc4
str_pad3:
  %t54 = getelementptr i8, ptr %t7, i32 %t48
  store i8 32, ptr %t54
  br label %str_loop_inc4
str_loop_inc4:
  %t55 = add i32 %t48, 1
  store i32 %t55, ptr %t47
  br label %str_loop_cond0
str_loop_end5:
  %t56 = alloca i8, i32 17
  %t57 = getelementptr i8, ptr %t56, i32 0
  store i8 57, ptr %t57
  %t58 = getelementptr i8, ptr %t56, i32 1
  store i8 51, ptr %t58
  %t59 = getelementptr i8, ptr %t56, i32 2
  store i8 47, ptr %t59
  %t60 = getelementptr i8, ptr %t56, i32 3
  store i8 49, ptr %t60
  %t61 = getelementptr i8, ptr %t56, i32 4
  store i8 48, ptr %t61
  %t62 = getelementptr i8, ptr %t56, i32 5
  store i8 47, ptr %t62
  %t63 = getelementptr i8, ptr %t56, i32 6
  store i8 50, ptr %t63
  %t64 = getelementptr i8, ptr %t56, i32 7
  store i8 49, ptr %t64
  %t65 = getelementptr i8, ptr %t56, i32 8
  store i8 42, ptr %t65
  %t66 = getelementptr i8, ptr %t56, i32 9
  store i8 50, ptr %t66
  %t67 = getelementptr i8, ptr %t56, i32 10
  store i8 49, ptr %t67
  %t68 = getelementptr i8, ptr %t56, i32 11
  store i8 46, ptr %t68
  %t69 = getelementptr i8, ptr %t56, i32 12
  store i8 48, ptr %t69
  %t70 = getelementptr i8, ptr %t56, i32 13
  store i8 50, ptr %t70
  %t71 = getelementptr i8, ptr %t56, i32 14
  store i8 46, ptr %t71
  %t72 = getelementptr i8, ptr %t56, i32 15
  store i8 48, ptr %t72
  %t73 = getelementptr i8, ptr %t56, i32 16
  store i8 48, ptr %t73
  %t74 = alloca i32
  store i32 0, ptr %t74
  br label %str_loop_cond6
str_loop_cond6:
  %t75 = load i32, ptr %t74
  %t76 = icmp slt i32 %t75, 17
  br i1 %t76, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t77 = icmp slt i32 %t75, 17
  br i1 %t77, label %str_copy8, label %str_pad9
str_copy8:
  %t78 = getelementptr i8, ptr %t56, i32 %t75
  %t79 = load i8, ptr %t78
  %t80 = getelementptr i8, ptr %t8, i32 %t75
  store i8 %t79, ptr %t80
  br label %str_loop_inc10
str_pad9:
  %t81 = getelementptr i8, ptr %t8, i32 %t75
  store i8 32, ptr %t81
  br label %str_loop_inc10
str_loop_inc10:
  %t82 = add i32 %t75, 1
  store i32 %t82, ptr %t74
  br label %str_loop_cond6
str_loop_end11:
  %t83 = alloca i8, i32 13
  %t84 = getelementptr i8, ptr %t83, i32 0
  store i8 42, ptr %t84
  %t85 = getelementptr i8, ptr %t83, i32 1
  store i8 78, ptr %t85
  %t86 = getelementptr i8, ptr %t83, i32 2
  store i8 79, ptr %t86
  %t87 = getelementptr i8, ptr %t83, i32 3
  store i8 32, ptr %t87
  %t88 = getelementptr i8, ptr %t83, i32 4
  store i8 68, ptr %t88
  %t89 = getelementptr i8, ptr %t83, i32 5
  store i8 65, ptr %t89
  %t90 = getelementptr i8, ptr %t83, i32 6
  store i8 84, ptr %t90
  %t91 = getelementptr i8, ptr %t83, i32 7
  store i8 69, ptr %t91
  %t92 = getelementptr i8, ptr %t83, i32 8
  store i8 42, ptr %t92
  %t93 = getelementptr i8, ptr %t83, i32 9
  store i8 84, ptr %t93
  %t94 = getelementptr i8, ptr %t83, i32 10
  store i8 73, ptr %t94
  %t95 = getelementptr i8, ptr %t83, i32 11
  store i8 77, ptr %t95
  %t96 = getelementptr i8, ptr %t83, i32 12
  store i8 69, ptr %t96
  %t97 = alloca i32
  store i32 0, ptr %t97
  br label %str_loop_cond12
str_loop_cond12:
  %t98 = load i32, ptr %t97
  %t99 = icmp slt i32 %t98, 17
  br i1 %t99, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t100 = icmp slt i32 %t98, 13
  br i1 %t100, label %str_copy14, label %str_pad15
str_copy14:
  %t101 = getelementptr i8, ptr %t83, i32 %t98
  %t102 = load i8, ptr %t101
  %t103 = getelementptr i8, ptr %t9, i32 %t98
  store i8 %t102, ptr %t103
  br label %str_loop_inc16
str_pad15:
  %t104 = getelementptr i8, ptr %t9, i32 %t98
  store i8 32, ptr %t104
  br label %str_loop_inc16
str_loop_inc16:
  %t105 = add i32 %t98, 1
  store i32 %t105, ptr %t97
  br label %str_loop_cond12
str_loop_end17:
  %t106 = alloca i8, i32 16
  %t107 = getelementptr i8, ptr %t106, i32 0
  store i8 42, ptr %t107
  %t108 = getelementptr i8, ptr %t106, i32 1
  store i8 78, ptr %t108
  %t109 = getelementptr i8, ptr %t106, i32 2
  store i8 79, ptr %t109
  %t110 = getelementptr i8, ptr %t106, i32 3
  store i8 78, ptr %t110
  %t111 = getelementptr i8, ptr %t106, i32 4
  store i8 69, ptr %t111
  %t112 = getelementptr i8, ptr %t106, i32 5
  store i8 32, ptr %t112
  %t113 = getelementptr i8, ptr %t106, i32 6
  store i8 83, ptr %t113
  %t114 = getelementptr i8, ptr %t106, i32 7
  store i8 80, ptr %t114
  %t115 = getelementptr i8, ptr %t106, i32 8
  store i8 69, ptr %t115
  %t116 = getelementptr i8, ptr %t106, i32 9
  store i8 67, ptr %t116
  %t117 = getelementptr i8, ptr %t106, i32 10
  store i8 73, ptr %t117
  %t118 = getelementptr i8, ptr %t106, i32 11
  store i8 70, ptr %t118
  %t119 = getelementptr i8, ptr %t106, i32 12
  store i8 73, ptr %t119
  %t120 = getelementptr i8, ptr %t106, i32 13
  store i8 69, ptr %t120
  %t121 = getelementptr i8, ptr %t106, i32 14
  store i8 68, ptr %t121
  %t122 = getelementptr i8, ptr %t106, i32 15
  store i8 42, ptr %t122
  %t123 = alloca i32
  store i32 0, ptr %t123
  br label %str_loop_cond18
str_loop_cond18:
  %t124 = load i32, ptr %t123
  %t125 = icmp slt i32 %t124, 20
  br i1 %t125, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t126 = icmp slt i32 %t124, 16
  br i1 %t126, label %str_copy20, label %str_pad21
str_copy20:
  %t127 = getelementptr i8, ptr %t106, i32 %t124
  %t128 = load i8, ptr %t127
  %t129 = getelementptr i8, ptr %t11, i32 %t124
  store i8 %t128, ptr %t129
  br label %str_loop_inc22
str_pad21:
  %t130 = getelementptr i8, ptr %t11, i32 %t124
  store i8 32, ptr %t130
  br label %str_loop_inc22
str_loop_inc22:
  %t131 = add i32 %t124, 1
  store i32 %t131, ptr %t123
  br label %str_loop_cond18
str_loop_end23:
  %t132 = alloca i8, i32 17
  %t133 = getelementptr i8, ptr %t132, i32 0
  store i8 42, ptr %t133
  %t134 = getelementptr i8, ptr %t132, i32 1
  store i8 78, ptr %t134
  %t135 = getelementptr i8, ptr %t132, i32 2
  store i8 79, ptr %t135
  %t136 = getelementptr i8, ptr %t132, i32 3
  store i8 32, ptr %t136
  %t137 = getelementptr i8, ptr %t132, i32 4
  store i8 67, ptr %t137
  %t138 = getelementptr i8, ptr %t132, i32 5
  store i8 79, ptr %t138
  %t139 = getelementptr i8, ptr %t132, i32 6
  store i8 77, ptr %t139
  %t140 = getelementptr i8, ptr %t132, i32 7
  store i8 80, ptr %t140
  %t141 = getelementptr i8, ptr %t132, i32 8
  store i8 65, ptr %t141
  %t142 = getelementptr i8, ptr %t132, i32 9
  store i8 78, ptr %t142
  %t143 = getelementptr i8, ptr %t132, i32 10
  store i8 89, ptr %t143
  %t144 = getelementptr i8, ptr %t132, i32 11
  store i8 32, ptr %t144
  %t145 = getelementptr i8, ptr %t132, i32 12
  store i8 78, ptr %t145
  %t146 = getelementptr i8, ptr %t132, i32 13
  store i8 65, ptr %t146
  %t147 = getelementptr i8, ptr %t132, i32 14
  store i8 77, ptr %t147
  %t148 = getelementptr i8, ptr %t132, i32 15
  store i8 69, ptr %t148
  %t149 = getelementptr i8, ptr %t132, i32 16
  store i8 42, ptr %t149
  %t150 = alloca i32
  store i32 0, ptr %t150
  br label %str_loop_cond24
str_loop_cond24:
  %t151 = load i32, ptr %t150
  %t152 = icmp slt i32 %t151, 20
  br i1 %t152, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t153 = icmp slt i32 %t151, 17
  br i1 %t153, label %str_copy26, label %str_pad27
str_copy26:
  %t154 = getelementptr i8, ptr %t132, i32 %t151
  %t155 = load i8, ptr %t154
  %t156 = getelementptr i8, ptr %t12, i32 %t151
  store i8 %t155, ptr %t156
  br label %str_loop_inc28
str_pad27:
  %t157 = getelementptr i8, ptr %t12, i32 %t151
  store i8 32, ptr %t157
  br label %str_loop_inc28
str_loop_inc28:
  %t158 = add i32 %t151, 1
  store i32 %t158, ptr %t150
  br label %str_loop_cond24
str_loop_end29:
  %t159 = alloca i8, i32 9
  %t160 = getelementptr i8, ptr %t159, i32 0
  store i8 42, ptr %t160
  %t161 = getelementptr i8, ptr %t159, i32 1
  store i8 78, ptr %t161
  %t162 = getelementptr i8, ptr %t159, i32 2
  store i8 79, ptr %t162
  %t163 = getelementptr i8, ptr %t159, i32 3
  store i8 32, ptr %t163
  %t164 = getelementptr i8, ptr %t159, i32 4
  store i8 84, ptr %t164
  %t165 = getelementptr i8, ptr %t159, i32 5
  store i8 65, ptr %t165
  %t166 = getelementptr i8, ptr %t159, i32 6
  store i8 80, ptr %t166
  %t167 = getelementptr i8, ptr %t159, i32 7
  store i8 69, ptr %t167
  %t168 = getelementptr i8, ptr %t159, i32 8
  store i8 42, ptr %t168
  %t169 = alloca i32
  store i32 0, ptr %t169
  br label %str_loop_cond30
str_loop_cond30:
  %t170 = load i32, ptr %t169
  %t171 = icmp slt i32 %t170, 10
  br i1 %t171, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t172 = icmp slt i32 %t170, 9
  br i1 %t172, label %str_copy32, label %str_pad33
str_copy32:
  %t173 = getelementptr i8, ptr %t159, i32 %t170
  %t174 = load i8, ptr %t173
  %t175 = getelementptr i8, ptr %t13, i32 %t170
  store i8 %t174, ptr %t175
  br label %str_loop_inc34
str_pad33:
  %t176 = getelementptr i8, ptr %t13, i32 %t170
  store i8 32, ptr %t176
  br label %str_loop_inc34
str_loop_inc34:
  %t177 = add i32 %t170, 1
  store i32 %t177, ptr %t169
  br label %str_loop_cond30
str_loop_end35:
  %t178 = alloca i8, i32 12
  %t179 = getelementptr i8, ptr %t178, i32 0
  store i8 42, ptr %t179
  %t180 = getelementptr i8, ptr %t178, i32 1
  store i8 78, ptr %t180
  %t181 = getelementptr i8, ptr %t178, i32 2
  store i8 79, ptr %t181
  %t182 = getelementptr i8, ptr %t178, i32 3
  store i8 32, ptr %t182
  %t183 = getelementptr i8, ptr %t178, i32 4
  store i8 80, ptr %t183
  %t184 = getelementptr i8, ptr %t178, i32 5
  store i8 82, ptr %t184
  %t185 = getelementptr i8, ptr %t178, i32 6
  store i8 79, ptr %t185
  %t186 = getelementptr i8, ptr %t178, i32 7
  store i8 74, ptr %t186
  %t187 = getelementptr i8, ptr %t178, i32 8
  store i8 69, ptr %t187
  %t188 = getelementptr i8, ptr %t178, i32 9
  store i8 67, ptr %t188
  %t189 = getelementptr i8, ptr %t178, i32 10
  store i8 84, ptr %t189
  %t190 = getelementptr i8, ptr %t178, i32 11
  store i8 42, ptr %t190
  %t191 = alloca i32
  store i32 0, ptr %t191
  br label %str_loop_cond36
str_loop_cond36:
  %t192 = load i32, ptr %t191
  %t193 = icmp slt i32 %t192, 13
  br i1 %t193, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t194 = icmp slt i32 %t192, 12
  br i1 %t194, label %str_copy38, label %str_pad39
str_copy38:
  %t195 = getelementptr i8, ptr %t178, i32 %t192
  %t196 = load i8, ptr %t195
  %t197 = getelementptr i8, ptr %t14, i32 %t192
  store i8 %t196, ptr %t197
  br label %str_loop_inc40
str_pad39:
  %t198 = getelementptr i8, ptr %t14, i32 %t192
  store i8 32, ptr %t198
  br label %str_loop_inc40
str_loop_inc40:
  %t199 = add i32 %t192, 1
  store i32 %t199, ptr %t191
  br label %str_loop_cond36
str_loop_end41:
  %t200 = alloca i8, i32 13
  %t201 = getelementptr i8, ptr %t200, i32 0
  store i8 42, ptr %t201
  %t202 = getelementptr i8, ptr %t200, i32 1
  store i8 78, ptr %t202
  %t203 = getelementptr i8, ptr %t200, i32 2
  store i8 79, ptr %t203
  %t204 = getelementptr i8, ptr %t200, i32 3
  store i8 32, ptr %t204
  %t205 = getelementptr i8, ptr %t200, i32 4
  store i8 84, ptr %t205
  %t206 = getelementptr i8, ptr %t200, i32 5
  store i8 65, ptr %t206
  %t207 = getelementptr i8, ptr %t200, i32 6
  store i8 80, ptr %t207
  %t208 = getelementptr i8, ptr %t200, i32 7
  store i8 69, ptr %t208
  %t209 = getelementptr i8, ptr %t200, i32 8
  store i8 32, ptr %t209
  %t210 = getelementptr i8, ptr %t200, i32 9
  store i8 68, ptr %t210
  %t211 = getelementptr i8, ptr %t200, i32 10
  store i8 65, ptr %t211
  %t212 = getelementptr i8, ptr %t200, i32 11
  store i8 84, ptr %t212
  %t213 = getelementptr i8, ptr %t200, i32 12
  store i8 69, ptr %t213
  %t214 = alloca i32
  store i32 0, ptr %t214
  br label %str_loop_cond42
str_loop_cond42:
  %t215 = load i32, ptr %t214
  %t216 = icmp slt i32 %t215, 13
  br i1 %t216, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t217 = icmp slt i32 %t215, 13
  br i1 %t217, label %str_copy44, label %str_pad45
str_copy44:
  %t218 = getelementptr i8, ptr %t200, i32 %t215
  %t219 = load i8, ptr %t218
  %t220 = getelementptr i8, ptr %t16, i32 %t215
  store i8 %t219, ptr %t220
  br label %str_loop_inc46
str_pad45:
  %t221 = getelementptr i8, ptr %t16, i32 %t215
  store i8 32, ptr %t221
  br label %str_loop_inc46
str_loop_inc46:
  %t222 = add i32 %t215, 1
  store i32 %t222, ptr %t214
  br label %str_loop_cond42
str_loop_end47:
  %t223 = alloca i8, i32 5
  %t224 = getelementptr i8, ptr %t223, i32 0
  store i8 88, ptr %t224
  %t225 = getelementptr i8, ptr %t223, i32 1
  store i8 88, ptr %t225
  %t226 = getelementptr i8, ptr %t223, i32 2
  store i8 88, ptr %t226
  %t227 = getelementptr i8, ptr %t223, i32 3
  store i8 88, ptr %t227
  %t228 = getelementptr i8, ptr %t223, i32 4
  store i8 88, ptr %t228
  %t229 = alloca i32
  store i32 0, ptr %t229
  br label %str_loop_cond48
str_loop_cond48:
  %t230 = load i32, ptr %t229
  %t231 = icmp slt i32 %t230, 5
  br i1 %t231, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t232 = icmp slt i32 %t230, 5
  br i1 %t232, label %str_copy50, label %str_pad51
str_copy50:
  %t233 = getelementptr i8, ptr %t223, i32 %t230
  %t234 = load i8, ptr %t233
  %t235 = getelementptr i8, ptr %t10, i32 %t230
  store i8 %t234, ptr %t235
  br label %str_loop_inc52
str_pad51:
  %t236 = getelementptr i8, ptr %t10, i32 %t230
  store i8 32, ptr %t236
  br label %str_loop_inc52
str_loop_inc52:
  %t237 = add i32 %t230, 1
  store i32 %t237, ptr %t229
  br label %str_loop_cond48
str_loop_end53:
  %t238 = alloca i8, i32 31
  %t239 = getelementptr i8, ptr %t238, i32 0
  store i8 32, ptr %t239
  %t240 = getelementptr i8, ptr %t238, i32 1
  store i8 32, ptr %t240
  %t241 = getelementptr i8, ptr %t238, i32 2
  store i8 32, ptr %t241
  %t242 = getelementptr i8, ptr %t238, i32 3
  store i8 32, ptr %t242
  %t243 = getelementptr i8, ptr %t238, i32 4
  store i8 32, ptr %t243
  %t244 = getelementptr i8, ptr %t238, i32 5
  store i8 32, ptr %t244
  %t245 = getelementptr i8, ptr %t238, i32 6
  store i8 32, ptr %t245
  %t246 = getelementptr i8, ptr %t238, i32 7
  store i8 32, ptr %t246
  %t247 = getelementptr i8, ptr %t238, i32 8
  store i8 32, ptr %t247
  %t248 = getelementptr i8, ptr %t238, i32 9
  store i8 32, ptr %t248
  %t249 = getelementptr i8, ptr %t238, i32 10
  store i8 32, ptr %t249
  %t250 = getelementptr i8, ptr %t238, i32 11
  store i8 32, ptr %t250
  %t251 = getelementptr i8, ptr %t238, i32 12
  store i8 32, ptr %t251
  %t252 = getelementptr i8, ptr %t238, i32 13
  store i8 32, ptr %t252
  %t253 = getelementptr i8, ptr %t238, i32 14
  store i8 32, ptr %t253
  %t254 = getelementptr i8, ptr %t238, i32 15
  store i8 32, ptr %t254
  %t255 = getelementptr i8, ptr %t238, i32 16
  store i8 32, ptr %t255
  %t256 = getelementptr i8, ptr %t238, i32 17
  store i8 32, ptr %t256
  %t257 = getelementptr i8, ptr %t238, i32 18
  store i8 32, ptr %t257
  %t258 = getelementptr i8, ptr %t238, i32 19
  store i8 32, ptr %t258
  %t259 = getelementptr i8, ptr %t238, i32 20
  store i8 32, ptr %t259
  %t260 = getelementptr i8, ptr %t238, i32 21
  store i8 32, ptr %t260
  %t261 = getelementptr i8, ptr %t238, i32 22
  store i8 32, ptr %t261
  %t262 = getelementptr i8, ptr %t238, i32 23
  store i8 32, ptr %t262
  %t263 = getelementptr i8, ptr %t238, i32 24
  store i8 32, ptr %t263
  %t264 = getelementptr i8, ptr %t238, i32 25
  store i8 32, ptr %t264
  %t265 = getelementptr i8, ptr %t238, i32 26
  store i8 32, ptr %t265
  %t266 = getelementptr i8, ptr %t238, i32 27
  store i8 32, ptr %t266
  %t267 = getelementptr i8, ptr %t238, i32 28
  store i8 32, ptr %t267
  %t268 = getelementptr i8, ptr %t238, i32 29
  store i8 32, ptr %t268
  %t269 = getelementptr i8, ptr %t238, i32 30
  store i8 32, ptr %t269
  %t270 = alloca i32
  store i32 0, ptr %t270
  br label %str_loop_cond54
str_loop_cond54:
  %t271 = load i32, ptr %t270
  %t272 = icmp slt i32 %t271, 31
  br i1 %t272, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t273 = icmp slt i32 %t271, 31
  br i1 %t273, label %str_copy56, label %str_pad57
str_copy56:
  %t274 = getelementptr i8, ptr %t238, i32 %t271
  %t275 = load i8, ptr %t274
  %t276 = getelementptr i8, ptr %t15, i32 %t271
  store i8 %t275, ptr %t276
  br label %str_loop_inc58
str_pad57:
  %t277 = getelementptr i8, ptr %t15, i32 %t271
  store i8 32, ptr %t277
  br label %str_loop_inc58
str_loop_inc58:
  %t278 = add i32 %t271, 1
  store i32 %t278, ptr %t270
  br label %str_loop_cond54
str_loop_end59:
  store i32 0, ptr %t17
  store i32 0, ptr %t18
  store i32 0, ptr %t19
  store i32 0, ptr %t20
  store i32 0, ptr %t21
  store i32 0, ptr %t22
  store i32 0, ptr %t23
  store i32 05, ptr %t24
  store i32 06, ptr %t25
  %t279 = load i32, ptr %t25
  store i32 %t279, ptr %t26
  store i32 12, ptr %t21
  %t280 = alloca i8, i32 5
  %t281 = getelementptr i8, ptr %t280, i32 0
  store i8 70, ptr %t281
  %t282 = getelementptr i8, ptr %t280, i32 1
  store i8 77, ptr %t282
  %t283 = getelementptr i8, ptr %t280, i32 2
  store i8 52, ptr %t283
  %t284 = getelementptr i8, ptr %t280, i32 3
  store i8 48, ptr %t284
  %t285 = getelementptr i8, ptr %t280, i32 4
  store i8 54, ptr %t285
  %t286 = alloca i32
  store i32 0, ptr %t286
  br label %str_loop_cond60
str_loop_cond60:
  %t287 = load i32, ptr %t286
  %t288 = icmp slt i32 %t287, 5
  br i1 %t288, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t289 = icmp slt i32 %t287, 5
  br i1 %t289, label %str_copy62, label %str_pad63
str_copy62:
  %t290 = getelementptr i8, ptr %t280, i32 %t287
  %t291 = load i8, ptr %t290
  %t292 = getelementptr i8, ptr %t10, i32 %t287
  store i8 %t291, ptr %t292
  br label %str_loop_inc64
str_pad63:
  %t293 = getelementptr i8, ptr %t10, i32 %t287
  store i8 32, ptr %t293
  br label %str_loop_inc64
str_loop_inc64:
  %t294 = add i32 %t287, 1
  store i32 %t294, ptr %t286
  br label %str_loop_cond60
str_loop_end65:
  %t295 = load i32, ptr %t25
  %t296 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t295, ptr %t296, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t297 = load i32, ptr %t25
  %t298 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t297, ptr %t298, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t299 = load i32, ptr %t25
  %t300 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t299, ptr %t300, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t301 = load i32, ptr %t25
  %t302 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t303 = alloca i32, i32 4
  %t304 = getelementptr i32, ptr %t303, i32 0
  store i32 13, ptr %t304
  %t305 = getelementptr i32, ptr %t303, i32 1
  store i32 13, ptr %t305
  %t306 = getelementptr i32, ptr %t303, i32 2
  store i32 17, ptr %t306
  %t307 = getelementptr i32, ptr %t303, i32 3
  store i32 17, ptr %t307
  %t308 = alloca ptr, i32 6
  %t309 = getelementptr ptr, ptr %t308, i32 0
  store ptr %t304, ptr %t309
  %t310 = getelementptr ptr, ptr %t308, i32 1
  store ptr %t305, ptr %t310
  %t311 = getelementptr ptr, ptr %t308, i32 2
  store ptr %t7, ptr %t311
  %t312 = getelementptr ptr, ptr %t308, i32 3
  store ptr %t306, ptr %t312
  %t313 = getelementptr ptr, ptr %t308, i32 4
  store ptr %t307, ptr %t313
  %t314 = getelementptr ptr, ptr %t308, i32 5
  store ptr %t8, ptr %t314
  %t315 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t301, ptr %t302, ptr %t308, ptr %t315, i32 6, i32 0)
  br label %bb20
bb20:
  %t316 = load i32, ptr %t25
  %t317 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t318 = alloca i32, i32 4
  %t319 = getelementptr i32, ptr %t318, i32 0
  store i32 5, ptr %t319
  %t320 = getelementptr i32, ptr %t318, i32 1
  store i32 5, ptr %t320
  %t321 = getelementptr i32, ptr %t318, i32 2
  store i32 5, ptr %t321
  %t322 = getelementptr i32, ptr %t318, i32 3
  store i32 5, ptr %t322
  %t323 = alloca ptr, i32 6
  %t324 = getelementptr ptr, ptr %t323, i32 0
  store ptr %t319, ptr %t324
  %t325 = getelementptr ptr, ptr %t323, i32 1
  store ptr %t320, ptr %t325
  %t326 = getelementptr ptr, ptr %t323, i32 2
  store ptr %t10, ptr %t326
  %t327 = getelementptr ptr, ptr %t323, i32 3
  store ptr %t321, ptr %t327
  %t328 = getelementptr ptr, ptr %t323, i32 4
  store ptr %t322, ptr %t328
  %t329 = getelementptr ptr, ptr %t323, i32 5
  store ptr %t10, ptr %t329
  %t330 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t316, ptr %t317, ptr %t323, ptr %t330, i32 6, i32 0)
  br label %bb21
bb21:
  %t331 = load i32, ptr %t25
  %t332 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t333 = alloca i32, i32 4
  %t334 = getelementptr i32, ptr %t333, i32 0
  store i32 17, ptr %t334
  %t335 = getelementptr i32, ptr %t333, i32 1
  store i32 17, ptr %t335
  %t336 = getelementptr i32, ptr %t333, i32 2
  store i32 20, ptr %t336
  %t337 = getelementptr i32, ptr %t333, i32 3
  store i32 20, ptr %t337
  %t338 = alloca ptr, i32 6
  %t339 = getelementptr ptr, ptr %t338, i32 0
  store ptr %t334, ptr %t339
  %t340 = getelementptr ptr, ptr %t338, i32 1
  store ptr %t335, ptr %t340
  %t341 = getelementptr ptr, ptr %t338, i32 2
  store ptr %t9, ptr %t341
  %t342 = getelementptr ptr, ptr %t338, i32 3
  store ptr %t336, ptr %t342
  %t343 = getelementptr ptr, ptr %t338, i32 4
  store ptr %t337, ptr %t343
  %t344 = getelementptr ptr, ptr %t338, i32 5
  store ptr %t11, ptr %t344
  %t345 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t331, ptr %t332, ptr %t338, ptr %t345, i32 6, i32 0)
  br label %bb22
bb22:
  %t346 = load i32, ptr %t26
  %t347 = getelementptr [72 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t346, ptr %t347, ptr null, ptr null, i32 0, i32 0)
  br label %L39100
L39100:
  br label %bb24
bb24:
  %t348 = load i32, ptr %t25
  %t349 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t348, ptr %t349, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t350 = load i32, ptr %t25
  %t351 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t350, ptr %t351, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t352 = load i32, ptr %t25
  %t353 = getelementptr [58 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t352, ptr %t353, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t354 = load i32, ptr %t25
  %t355 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t354, ptr %t355, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t356 = load i32, ptr %t25
  %t357 = load i32, ptr %t21
  %t358 = getelementptr [78 x i8], ptr @str11, i32 0, i32 0
  %t359 = alloca i32, i32 1
  %t360 = getelementptr i32, ptr %t359, i32 0
  store i32 %t357, ptr %t360
  %t361 = alloca ptr, i32 1
  %t362 = getelementptr ptr, ptr %t361, i32 0
  store ptr %t360, ptr %t362
  %t363 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t356, ptr %t358, ptr %t361, ptr %t363, i32 1, i32 0)
  br label %bb29
bb29:
  %t364 = load i32, ptr %t26
  %t365 = getelementptr [568 x i8], ptr @str13, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t364, ptr %t365, ptr null, ptr null, i32 0, i32 0)
  br label %L39199
L39199:
  br label %bb31
bb31:
  store i32 1, ptr %t27
  %t366 = alloca i8, i32 10
  %t367 = getelementptr i8, ptr %t366, i32 0
  store i8 88, ptr %t367
  %t368 = getelementptr i8, ptr %t366, i32 1
  store i8 88, ptr %t368
  %t369 = getelementptr i8, ptr %t366, i32 2
  store i8 88, ptr %t369
  %t370 = getelementptr i8, ptr %t366, i32 3
  store i8 88, ptr %t370
  %t371 = getelementptr i8, ptr %t366, i32 4
  store i8 88, ptr %t371
  %t372 = getelementptr i8, ptr %t366, i32 5
  store i8 88, ptr %t372
  %t373 = getelementptr i8, ptr %t366, i32 6
  store i8 88, ptr %t373
  %t374 = getelementptr i8, ptr %t366, i32 7
  store i8 88, ptr %t374
  %t375 = getelementptr i8, ptr %t366, i32 8
  store i8 88, ptr %t375
  %t376 = getelementptr i8, ptr %t366, i32 9
  store i8 88, ptr %t376
  %t377 = alloca i32
  store i32 0, ptr %t377
  br label %str_loop_cond66
str_loop_cond66:
  %t378 = load i32, ptr %t377
  %t379 = icmp slt i32 %t378, 10
  br i1 %t379, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t380 = icmp slt i32 %t378, 10
  br i1 %t380, label %str_copy68, label %str_pad69
str_copy68:
  %t381 = getelementptr i8, ptr %t366, i32 %t378
  %t382 = load i8, ptr %t381
  %t383 = getelementptr i8, ptr %t3, i32 %t378
  store i8 %t382, ptr %t383
  br label %str_loop_inc70
str_pad69:
  %t384 = getelementptr i8, ptr %t3, i32 %t378
  store i8 32, ptr %t384
  br label %str_loop_inc70
str_loop_inc70:
  %t385 = add i32 %t378, 1
  store i32 %t385, ptr %t377
  br label %str_loop_cond66
str_loop_end71:
  store i32 3, ptr %t28
  %t386 = load i32, ptr %t28
  %t387 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  %t388 = alloca i32, i32 1
  %t389 = getelementptr i32, ptr %t388, i32 0
  store i32 %t386, ptr %t389
  %t390 = alloca ptr, i32 1
  %t391 = getelementptr ptr, ptr %t390, i32 0
  store ptr %t389, ptr %t391
  %t392 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t387, ptr %t390, ptr %t392, i32 1)
  br label %L39101
L39101:
  br label %bb36
bb36:
  store i32 0, ptr %t29
  %t393 = sext i32 1 to i64
  %t394 = sub i64 %t393, 1
  %t395 = mul i64 %t394, 1
  %t396 = add i64 0, %t395
  %t397 = mul i64 %t396, 38
  %t398 = getelementptr i8, ptr %t6, i64 %t397
  %t399 = alloca i8, i32 10
  %t400 = getelementptr i8, ptr %t399, i32 0
  store i8 32, ptr %t400
  %t401 = getelementptr i8, ptr %t399, i32 1
  store i8 51, ptr %t401
  %t402 = getelementptr i8, ptr %t399, i32 2
  store i8 32, ptr %t402
  %t403 = getelementptr i8, ptr %t399, i32 3
  store i8 32, ptr %t403
  %t404 = getelementptr i8, ptr %t399, i32 4
  store i8 32, ptr %t404
  %t405 = getelementptr i8, ptr %t399, i32 5
  store i8 32, ptr %t405
  %t406 = getelementptr i8, ptr %t399, i32 6
  store i8 32, ptr %t406
  %t407 = getelementptr i8, ptr %t399, i32 7
  store i8 32, ptr %t407
  %t408 = getelementptr i8, ptr %t399, i32 8
  store i8 32, ptr %t408
  %t409 = getelementptr i8, ptr %t399, i32 9
  store i8 32, ptr %t409
  %t410 = alloca i32
  store i32 0, ptr %t410
  br label %str_loop_cond72
str_loop_cond72:
  %t411 = load i32, ptr %t410
  %t412 = icmp slt i32 %t411, 38
  br i1 %t412, label %str_loop_body73, label %str_loop_end77
str_loop_body73:
  %t413 = icmp slt i32 %t411, 10
  br i1 %t413, label %str_copy74, label %str_pad75
str_copy74:
  %t414 = getelementptr i8, ptr %t399, i32 %t411
  %t415 = load i8, ptr %t414
  %t416 = getelementptr i8, ptr %t398, i32 %t411
  store i8 %t415, ptr %t416
  br label %str_loop_inc76
str_pad75:
  %t417 = getelementptr i8, ptr %t398, i32 %t411
  store i8 32, ptr %t417
  br label %str_loop_inc76
str_loop_inc76:
  %t418 = add i32 %t411, 1
  store i32 %t418, ptr %t410
  br label %str_loop_cond72
str_loop_end77:
  %t419 = sext i32 2 to i64
  %t420 = sub i64 %t419, 1
  %t421 = mul i64 %t420, 1
  %t422 = add i64 0, %t421
  %t423 = mul i64 %t422, 38
  %t424 = getelementptr i8, ptr %t6, i64 %t423
  %t425 = alloca i8, i32 10
  %t426 = getelementptr i8, ptr %t425, i32 0
  store i8 43, ptr %t426
  %t427 = getelementptr i8, ptr %t425, i32 1
  store i8 51, ptr %t427
  %t428 = getelementptr i8, ptr %t425, i32 2
  store i8 32, ptr %t428
  %t429 = getelementptr i8, ptr %t425, i32 3
  store i8 32, ptr %t429
  %t430 = getelementptr i8, ptr %t425, i32 4
  store i8 32, ptr %t430
  %t431 = getelementptr i8, ptr %t425, i32 5
  store i8 32, ptr %t431
  %t432 = getelementptr i8, ptr %t425, i32 6
  store i8 32, ptr %t432
  %t433 = getelementptr i8, ptr %t425, i32 7
  store i8 32, ptr %t433
  %t434 = getelementptr i8, ptr %t425, i32 8
  store i8 32, ptr %t434
  %t435 = getelementptr i8, ptr %t425, i32 9
  store i8 32, ptr %t435
  %t436 = alloca i32
  store i32 0, ptr %t436
  br label %str_loop_cond78
str_loop_cond78:
  %t437 = load i32, ptr %t436
  %t438 = icmp slt i32 %t437, 38
  br i1 %t438, label %str_loop_body79, label %str_loop_end83
str_loop_body79:
  %t439 = icmp slt i32 %t437, 10
  br i1 %t439, label %str_copy80, label %str_pad81
str_copy80:
  %t440 = getelementptr i8, ptr %t425, i32 %t437
  %t441 = load i8, ptr %t440
  %t442 = getelementptr i8, ptr %t424, i32 %t437
  store i8 %t441, ptr %t442
  br label %str_loop_inc82
str_pad81:
  %t443 = getelementptr i8, ptr %t424, i32 %t437
  store i8 32, ptr %t443
  br label %str_loop_inc82
str_loop_inc82:
  %t444 = add i32 %t437, 1
  store i32 %t444, ptr %t436
  br label %str_loop_cond78
str_loop_end83:
  br label %do_prelude84
do_prelude84:
  store i32 1, ptr %t30
  %t445 = icmp sle i32 1, 2
  %t446 = icmp ne i32 1, 0
  br i1 %t446, label %do_trip_range87, label %do_trip_zero_step88
do_trip_zero_step88:
  %t447 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t447, i32 133, i32 7)
  %t448 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t448)
  call void @llvm.trap()
  unreachable
do_trip_range87:
  br i1 %t445, label %do_trip_calc85, label %do_trip_empty86
do_trip_calc85:
  %t449 = sub i32 2, 1
  %t450 = add i32 %t449, 1
  %t451 = sdiv i32 %t450, 1
  %t452 = sext i32 %t451 to i64
  br label %do_trip_done89
do_trip_empty86:
  br label %do_trip_done89
do_trip_done89:
  %t453 = phi i64 [ %t452, %do_trip_calc85 ], [ 0, %do_trip_empty86 ]
  br label %do_test90
do_test90:
  %t454 = phi i64 [ 0, %do_trip_done89 ], [ %t455, %do_inc91 ]
  %t456 = icmp slt i64 %t454, %t453
  br i1 %t456, label %bb40, label %bb43
bb40:
  %t457 = load i32, ptr %t30
  %t458 = sext i32 %t457 to i64
  %t459 = sub i64 %t458, 1
  %t460 = mul i64 %t459, 1
  %t461 = add i64 0, %t460
  %t462 = mul i64 %t461, 38
  %t463 = getelementptr i8, ptr %t6, i64 %t462
  %t464 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t463, i32 38)
  %t465 = icmp eq i32 %t464, 0
  br i1 %t465, label %if_then92, label %bb41
if_then92:
  store i32 1, ptr %t29
  br label %bb41
bb41:
  %t466 = load i32, ptr %t29
  %t467 = sub i32 %t466, 1
  %t468 = icmp slt i32 %t467, 0
  br i1 %t468, label %L40011, label %arith_if_zero93
arith_if_zero93:
  %t469 = icmp eq i32 %t467, 0
  br i1 %t469, label %L10010, label %L40011
L40011:
  br label %do_inc91
do_inc91:
  %t470 = load i32, ptr %t30
  %t471 = add i32 %t470, 1
  store i32 %t471, ptr %t30
  %t455 = add i64 %t454, 1
  br label %do_test90
bb43:
  br label %L20010
L10010:
  %t472 = load i32, ptr %t17
  %t473 = add i32 %t472, 1
  store i32 %t473, ptr %t17
  br label %bb45
bb45:
  %t474 = load i32, ptr %t26
  %t475 = load i32, ptr %t27
  %t476 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t477 = alloca i32, i32 1
  %t478 = getelementptr i32, ptr %t477, i32 0
  store i32 %t475, ptr %t478
  %t479 = alloca ptr, i32 1
  %t480 = getelementptr ptr, ptr %t479, i32 0
  store ptr %t478, ptr %t480
  %t481 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t474, ptr %t476, ptr %t479, ptr %t481, i32 1, i32 0)
  br label %bb46
bb46:
  br label %L11
L20010:
  %t482 = load i32, ptr %t18
  %t483 = add i32 %t482, 1
  store i32 %t483, ptr %t18
  br label %bb48
bb48:
  %t484 = alloca i8, i32 10
  %t485 = getelementptr i8, ptr %t484, i32 0
  store i8 32, ptr %t485
  %t486 = getelementptr i8, ptr %t484, i32 1
  store i8 51, ptr %t486
  %t487 = getelementptr i8, ptr %t484, i32 2
  store i8 32, ptr %t487
  %t488 = getelementptr i8, ptr %t484, i32 3
  store i8 32, ptr %t488
  %t489 = getelementptr i8, ptr %t484, i32 4
  store i8 32, ptr %t489
  %t490 = getelementptr i8, ptr %t484, i32 5
  store i8 32, ptr %t490
  %t491 = getelementptr i8, ptr %t484, i32 6
  store i8 32, ptr %t491
  %t492 = getelementptr i8, ptr %t484, i32 7
  store i8 32, ptr %t492
  %t493 = getelementptr i8, ptr %t484, i32 8
  store i8 32, ptr %t493
  %t494 = getelementptr i8, ptr %t484, i32 9
  store i8 32, ptr %t494
  %t495 = alloca i32
  store i32 0, ptr %t495
  br label %str_loop_cond94
str_loop_cond94:
  %t496 = load i32, ptr %t495
  %t497 = icmp slt i32 %t496, 38
  br i1 %t497, label %str_loop_body95, label %str_loop_end99
str_loop_body95:
  %t498 = icmp slt i32 %t496, 10
  br i1 %t498, label %str_copy96, label %str_pad97
str_copy96:
  %t499 = getelementptr i8, ptr %t484, i32 %t496
  %t500 = load i8, ptr %t499
  %t501 = getelementptr i8, ptr %t5, i32 %t496
  store i8 %t500, ptr %t501
  br label %str_loop_inc98
str_pad97:
  %t502 = getelementptr i8, ptr %t5, i32 %t496
  store i8 32, ptr %t502
  br label %str_loop_inc98
str_loop_inc98:
  %t503 = add i32 %t496, 1
  store i32 %t503, ptr %t495
  br label %str_loop_cond94
str_loop_end99:
  %t504 = alloca i8, i32 29
  %t505 = getelementptr i8, ptr %t504, i32 0
  store i8 67, ptr %t505
  %t506 = getelementptr i8, ptr %t504, i32 1
  store i8 79, ptr %t506
  %t507 = getelementptr i8, ptr %t504, i32 2
  store i8 77, ptr %t507
  %t508 = getelementptr i8, ptr %t504, i32 3
  store i8 80, ptr %t508
  %t509 = getelementptr i8, ptr %t504, i32 4
  store i8 85, ptr %t509
  %t510 = getelementptr i8, ptr %t504, i32 5
  store i8 84, ptr %t510
  %t511 = getelementptr i8, ptr %t504, i32 6
  store i8 69, ptr %t511
  %t512 = getelementptr i8, ptr %t504, i32 7
  store i8 68, ptr %t512
  %t513 = getelementptr i8, ptr %t504, i32 8
  store i8 32, ptr %t513
  %t514 = getelementptr i8, ptr %t504, i32 9
  store i8 86, ptr %t514
  %t515 = getelementptr i8, ptr %t504, i32 10
  store i8 65, ptr %t515
  %t516 = getelementptr i8, ptr %t504, i32 11
  store i8 76, ptr %t516
  %t517 = getelementptr i8, ptr %t504, i32 12
  store i8 85, ptr %t517
  %t518 = getelementptr i8, ptr %t504, i32 13
  store i8 69, ptr %t518
  %t519 = getelementptr i8, ptr %t504, i32 14
  store i8 32, ptr %t519
  %t520 = getelementptr i8, ptr %t504, i32 15
  store i8 78, ptr %t520
  %t521 = getelementptr i8, ptr %t504, i32 16
  store i8 79, ptr %t521
  %t522 = getelementptr i8, ptr %t504, i32 17
  store i8 84, ptr %t522
  %t523 = getelementptr i8, ptr %t504, i32 18
  store i8 32, ptr %t523
  %t524 = getelementptr i8, ptr %t504, i32 19
  store i8 67, ptr %t524
  %t525 = getelementptr i8, ptr %t504, i32 20
  store i8 79, ptr %t525
  %t526 = getelementptr i8, ptr %t504, i32 21
  store i8 78, ptr %t526
  %t527 = getelementptr i8, ptr %t504, i32 22
  store i8 83, ptr %t527
  %t528 = getelementptr i8, ptr %t504, i32 23
  store i8 73, ptr %t528
  %t529 = getelementptr i8, ptr %t504, i32 24
  store i8 83, ptr %t529
  %t530 = getelementptr i8, ptr %t504, i32 25
  store i8 84, ptr %t530
  %t531 = getelementptr i8, ptr %t504, i32 26
  store i8 69, ptr %t531
  %t532 = getelementptr i8, ptr %t504, i32 27
  store i8 78, ptr %t532
  %t533 = getelementptr i8, ptr %t504, i32 28
  store i8 84, ptr %t533
  %t534 = alloca i32
  store i32 0, ptr %t534
  br label %str_loop_cond100
str_loop_cond100:
  %t535 = load i32, ptr %t534
  %t536 = icmp slt i32 %t535, 31
  br i1 %t536, label %str_loop_body101, label %str_loop_end105
str_loop_body101:
  %t537 = icmp slt i32 %t535, 29
  br i1 %t537, label %str_copy102, label %str_pad103
str_copy102:
  %t538 = getelementptr i8, ptr %t504, i32 %t535
  %t539 = load i8, ptr %t538
  %t540 = getelementptr i8, ptr %t15, i32 %t535
  store i8 %t539, ptr %t540
  br label %str_loop_inc104
str_pad103:
  %t541 = getelementptr i8, ptr %t15, i32 %t535
  store i8 32, ptr %t541
  br label %str_loop_inc104
str_loop_inc104:
  %t542 = add i32 %t535, 1
  store i32 %t542, ptr %t534
  br label %str_loop_cond100
str_loop_end105:
  %t543 = load i32, ptr %t26
  %t544 = load i32, ptr %t27
  %t545 = load i32, ptr %t27
  %t546 = getelementptr [56 x i8], ptr @str18, i32 0, i32 0
  %t547 = alloca i32, i32 3
  %t548 = getelementptr i32, ptr %t547, i32 0
  store i32 %t545, ptr %t548
  %t549 = getelementptr i32, ptr %t547, i32 1
  store i32 31, ptr %t549
  %t550 = getelementptr i32, ptr %t547, i32 2
  store i32 31, ptr %t550
  %t551 = alloca ptr, i32 4
  %t552 = getelementptr ptr, ptr %t551, i32 0
  store ptr %t548, ptr %t552
  %t553 = getelementptr ptr, ptr %t551, i32 1
  store ptr %t549, ptr %t553
  %t554 = getelementptr ptr, ptr %t551, i32 2
  store ptr %t550, ptr %t554
  %t555 = getelementptr ptr, ptr %t551, i32 3
  store ptr %t15, ptr %t555
  %t556 = getelementptr [5 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t543, ptr %t546, ptr %t551, ptr %t556, i32 4, i32 0)
  br label %bb51
bb51:
  %t557 = alloca i8, i32 30
  %t558 = getelementptr i8, ptr %t557, i32 0
  store i8 87, ptr %t558
  %t559 = getelementptr i8, ptr %t557, i32 1
  store i8 73, ptr %t559
  %t560 = getelementptr i8, ptr %t557, i32 2
  store i8 84, ptr %t560
  %t561 = getelementptr i8, ptr %t557, i32 3
  store i8 72, ptr %t561
  %t562 = getelementptr i8, ptr %t557, i32 4
  store i8 32, ptr %t562
  %t563 = getelementptr i8, ptr %t557, i32 5
  store i8 80, ptr %t563
  %t564 = getelementptr i8, ptr %t557, i32 6
  store i8 69, ptr %t564
  %t565 = getelementptr i8, ptr %t557, i32 7
  store i8 82, ptr %t565
  %t566 = getelementptr i8, ptr %t557, i32 8
  store i8 77, ptr %t566
  %t567 = getelementptr i8, ptr %t557, i32 9
  store i8 73, ptr %t567
  %t568 = getelementptr i8, ptr %t557, i32 10
  store i8 83, ptr %t568
  %t569 = getelementptr i8, ptr %t557, i32 11
  store i8 83, ptr %t569
  %t570 = getelementptr i8, ptr %t557, i32 12
  store i8 73, ptr %t570
  %t571 = getelementptr i8, ptr %t557, i32 13
  store i8 66, ptr %t571
  %t572 = getelementptr i8, ptr %t557, i32 14
  store i8 76, ptr %t572
  %t573 = getelementptr i8, ptr %t557, i32 15
  store i8 69, ptr %t573
  %t574 = getelementptr i8, ptr %t557, i32 16
  store i8 32, ptr %t574
  %t575 = getelementptr i8, ptr %t557, i32 17
  store i8 79, ptr %t575
  %t576 = getelementptr i8, ptr %t557, i32 18
  store i8 80, ptr %t576
  %t577 = getelementptr i8, ptr %t557, i32 19
  store i8 84, ptr %t577
  %t578 = getelementptr i8, ptr %t557, i32 20
  store i8 73, ptr %t578
  %t579 = getelementptr i8, ptr %t557, i32 21
  store i8 79, ptr %t579
  %t580 = getelementptr i8, ptr %t557, i32 22
  store i8 78, ptr %t580
  %t581 = getelementptr i8, ptr %t557, i32 23
  store i8 83, ptr %t581
  %t582 = getelementptr i8, ptr %t557, i32 24
  store i8 32, ptr %t582
  %t583 = getelementptr i8, ptr %t557, i32 25
  store i8 65, ptr %t583
  %t584 = getelementptr i8, ptr %t557, i32 26
  store i8 66, ptr %t584
  %t585 = getelementptr i8, ptr %t557, i32 27
  store i8 79, ptr %t585
  %t586 = getelementptr i8, ptr %t557, i32 28
  store i8 86, ptr %t586
  %t587 = getelementptr i8, ptr %t557, i32 29
  store i8 69, ptr %t587
  %t588 = alloca i32
  store i32 0, ptr %t588
  br label %str_loop_cond106
str_loop_cond106:
  %t589 = load i32, ptr %t588
  %t590 = icmp slt i32 %t589, 31
  br i1 %t590, label %str_loop_body107, label %str_loop_end111
str_loop_body107:
  %t591 = icmp slt i32 %t589, 30
  br i1 %t591, label %str_copy108, label %str_pad109
str_copy108:
  %t592 = getelementptr i8, ptr %t557, i32 %t589
  %t593 = load i8, ptr %t592
  %t594 = getelementptr i8, ptr %t15, i32 %t589
  store i8 %t593, ptr %t594
  br label %str_loop_inc110
str_pad109:
  %t595 = getelementptr i8, ptr %t15, i32 %t589
  store i8 32, ptr %t595
  br label %str_loop_inc110
str_loop_inc110:
  %t596 = add i32 %t589, 1
  store i32 %t596, ptr %t588
  br label %str_loop_cond106
str_loop_end111:
  %t597 = load i32, ptr %t26
  %t598 = getelementptr [56 x i8], ptr @str20, i32 0, i32 0
  %t599 = alloca i32, i32 2
  %t600 = getelementptr i32, ptr %t599, i32 0
  store i32 31, ptr %t600
  %t601 = getelementptr i32, ptr %t599, i32 1
  store i32 31, ptr %t601
  %t602 = alloca ptr, i32 3
  %t603 = getelementptr ptr, ptr %t602, i32 0
  store ptr %t600, ptr %t603
  %t604 = getelementptr ptr, ptr %t602, i32 1
  store ptr %t601, ptr %t604
  %t605 = getelementptr ptr, ptr %t602, i32 2
  store ptr %t15, ptr %t605
  %t606 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t597, ptr %t598, ptr %t602, ptr %t606, i32 3, i32 0)
  br label %bb53
bb53:
  %t607 = load i32, ptr %t26
  %t608 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t609 = alloca i32, i32 2
  %t610 = getelementptr i32, ptr %t609, i32 0
  store i32 21, ptr %t610
  %t611 = getelementptr i32, ptr %t609, i32 1
  store i32 10, ptr %t611
  %t612 = alloca ptr, i32 3
  %t613 = getelementptr ptr, ptr %t612, i32 0
  store ptr %t610, ptr %t613
  %t614 = getelementptr ptr, ptr %t612, i32 1
  store ptr %t611, ptr %t614
  %t615 = getelementptr ptr, ptr %t612, i32 2
  store ptr %t3, ptr %t615
  %t616 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t607, ptr %t608, ptr %t612, ptr %t616, i32 3, i32 0)
  br label %bb54
bb54:
  %t617 = load i32, ptr %t26
  %t618 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t619 = alloca i32, i32 2
  %t620 = getelementptr i32, ptr %t619, i32 0
  store i32 21, ptr %t620
  %t621 = getelementptr i32, ptr %t619, i32 1
  store i32 21, ptr %t621
  %t622 = alloca ptr, i32 3
  %t623 = getelementptr ptr, ptr %t622, i32 0
  store ptr %t620, ptr %t623
  %t624 = getelementptr ptr, ptr %t622, i32 1
  store ptr %t621, ptr %t624
  %t625 = getelementptr ptr, ptr %t622, i32 2
  store ptr %t5, ptr %t625
  %t626 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t617, ptr %t618, ptr %t622, ptr %t626, i32 3, i32 0)
  br label %L11
L11:
  br label %bb56
bb56:
  store i32 2, ptr %t27
  %t627 = alloca i8, i32 10
  %t628 = getelementptr i8, ptr %t627, i32 0
  store i8 88, ptr %t628
  %t629 = getelementptr i8, ptr %t627, i32 1
  store i8 88, ptr %t629
  %t630 = getelementptr i8, ptr %t627, i32 2
  store i8 88, ptr %t630
  %t631 = getelementptr i8, ptr %t627, i32 3
  store i8 88, ptr %t631
  %t632 = getelementptr i8, ptr %t627, i32 4
  store i8 88, ptr %t632
  %t633 = getelementptr i8, ptr %t627, i32 5
  store i8 88, ptr %t633
  %t634 = getelementptr i8, ptr %t627, i32 6
  store i8 88, ptr %t634
  %t635 = getelementptr i8, ptr %t627, i32 7
  store i8 88, ptr %t635
  %t636 = getelementptr i8, ptr %t627, i32 8
  store i8 88, ptr %t636
  %t637 = getelementptr i8, ptr %t627, i32 9
  store i8 88, ptr %t637
  %t638 = alloca i32
  store i32 0, ptr %t638
  br label %str_loop_cond112
str_loop_cond112:
  %t639 = load i32, ptr %t638
  %t640 = icmp slt i32 %t639, 10
  br i1 %t640, label %str_loop_body113, label %str_loop_end117
str_loop_body113:
  %t641 = icmp slt i32 %t639, 10
  br i1 %t641, label %str_copy114, label %str_pad115
str_copy114:
  %t642 = getelementptr i8, ptr %t627, i32 %t639
  %t643 = load i8, ptr %t642
  %t644 = getelementptr i8, ptr %t3, i32 %t639
  store i8 %t643, ptr %t644
  br label %str_loop_inc116
str_pad115:
  %t645 = getelementptr i8, ptr %t3, i32 %t639
  store i8 32, ptr %t645
  br label %str_loop_inc116
str_loop_inc116:
  %t646 = add i32 %t639, 1
  store i32 %t646, ptr %t638
  br label %str_loop_cond112
str_loop_end117:
  store float 2.0999999046325684e0, ptr %t31
  %t647 = load float, ptr %t31
  %t648 = fpext float %t647 to double
  %t649 = call ptr @col6forge_fmt_f(i32 3, i32 1, i32 0, double %t648)
  %t650 = getelementptr [3 x i8], ptr @str24, i32 0, i32 0
  %t651 = alloca ptr, i32 1
  %t652 = getelementptr ptr, ptr %t651, i32 0
  store ptr %t649, ptr %t652
  %t653 = getelementptr [2 x i8], ptr @str25, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t650, ptr %t651, ptr %t653, i32 1)
  br label %L39103
L39103:
  br label %bb61
bb61:
  store i32 0, ptr %t29
  %t654 = alloca i8, i32 10
  %t655 = getelementptr i8, ptr %t654, i32 0
  store i8 50, ptr %t655
  %t656 = getelementptr i8, ptr %t654, i32 1
  store i8 46, ptr %t656
  %t657 = getelementptr i8, ptr %t654, i32 2
  store i8 49, ptr %t657
  %t658 = getelementptr i8, ptr %t654, i32 3
  store i8 32, ptr %t658
  %t659 = getelementptr i8, ptr %t654, i32 4
  store i8 32, ptr %t659
  %t660 = getelementptr i8, ptr %t654, i32 5
  store i8 32, ptr %t660
  %t661 = getelementptr i8, ptr %t654, i32 6
  store i8 32, ptr %t661
  %t662 = getelementptr i8, ptr %t654, i32 7
  store i8 32, ptr %t662
  %t663 = getelementptr i8, ptr %t654, i32 8
  store i8 32, ptr %t663
  %t664 = getelementptr i8, ptr %t654, i32 9
  store i8 32, ptr %t664
  %t665 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t654, i32 10)
  %t666 = icmp eq i32 %t665, 0
  br i1 %t666, label %if_then118, label %bb63
if_then118:
  store i32 1, ptr %t29
  br label %bb63
bb63:
  %t667 = load i32, ptr %t29
  %t668 = sub i32 %t667, 1
  %t669 = icmp slt i32 %t668, 0
  br i1 %t669, label %L20020, label %arith_if_zero119
arith_if_zero119:
  %t670 = icmp eq i32 %t668, 0
  br i1 %t670, label %L10020, label %L20020
L10020:
  %t671 = load i32, ptr %t17
  %t672 = add i32 %t671, 1
  store i32 %t672, ptr %t17
  br label %bb65
bb65:
  %t673 = load i32, ptr %t26
  %t674 = load i32, ptr %t27
  %t675 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t676 = alloca i32, i32 1
  %t677 = getelementptr i32, ptr %t676, i32 0
  store i32 %t674, ptr %t677
  %t678 = alloca ptr, i32 1
  %t679 = getelementptr ptr, ptr %t678, i32 0
  store ptr %t677, ptr %t679
  %t680 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t673, ptr %t675, ptr %t678, ptr %t680, i32 1, i32 0)
  br label %bb66
bb66:
  br label %L21
L20020:
  %t681 = load i32, ptr %t18
  %t682 = add i32 %t681, 1
  store i32 %t682, ptr %t18
  br label %bb68
bb68:
  %t683 = alloca i8, i32 10
  %t684 = getelementptr i8, ptr %t683, i32 0
  store i8 50, ptr %t684
  %t685 = getelementptr i8, ptr %t683, i32 1
  store i8 46, ptr %t685
  %t686 = getelementptr i8, ptr %t683, i32 2
  store i8 49, ptr %t686
  %t687 = getelementptr i8, ptr %t683, i32 3
  store i8 32, ptr %t687
  %t688 = getelementptr i8, ptr %t683, i32 4
  store i8 32, ptr %t688
  %t689 = getelementptr i8, ptr %t683, i32 5
  store i8 32, ptr %t689
  %t690 = getelementptr i8, ptr %t683, i32 6
  store i8 32, ptr %t690
  %t691 = getelementptr i8, ptr %t683, i32 7
  store i8 32, ptr %t691
  %t692 = getelementptr i8, ptr %t683, i32 8
  store i8 32, ptr %t692
  %t693 = getelementptr i8, ptr %t683, i32 9
  store i8 32, ptr %t693
  %t694 = alloca i32
  store i32 0, ptr %t694
  br label %str_loop_cond120
str_loop_cond120:
  %t695 = load i32, ptr %t694
  %t696 = icmp slt i32 %t695, 38
  br i1 %t696, label %str_loop_body121, label %str_loop_end125
str_loop_body121:
  %t697 = icmp slt i32 %t695, 10
  br i1 %t697, label %str_copy122, label %str_pad123
str_copy122:
  %t698 = getelementptr i8, ptr %t683, i32 %t695
  %t699 = load i8, ptr %t698
  %t700 = getelementptr i8, ptr %t5, i32 %t695
  store i8 %t699, ptr %t700
  br label %str_loop_inc124
str_pad123:
  %t701 = getelementptr i8, ptr %t5, i32 %t695
  store i8 32, ptr %t701
  br label %str_loop_inc124
str_loop_inc124:
  %t702 = add i32 %t695, 1
  store i32 %t702, ptr %t694
  br label %str_loop_cond120
str_loop_end125:
  %t703 = load i32, ptr %t26
  %t704 = load i32, ptr %t27
  %t705 = getelementptr [85 x i8], ptr @str26, i32 0, i32 0
  %t706 = alloca i32, i32 5
  %t707 = getelementptr i32, ptr %t706, i32 0
  store i32 %t704, ptr %t707
  %t708 = getelementptr i32, ptr %t706, i32 1
  store i32 21, ptr %t708
  %t709 = getelementptr i32, ptr %t706, i32 2
  store i32 10, ptr %t709
  %t710 = getelementptr i32, ptr %t706, i32 3
  store i32 21, ptr %t710
  %t711 = getelementptr i32, ptr %t706, i32 4
  store i32 21, ptr %t711
  %t712 = alloca ptr, i32 7
  %t713 = getelementptr ptr, ptr %t712, i32 0
  store ptr %t707, ptr %t713
  %t714 = getelementptr ptr, ptr %t712, i32 1
  store ptr %t708, ptr %t714
  %t715 = getelementptr ptr, ptr %t712, i32 2
  store ptr %t709, ptr %t715
  %t716 = getelementptr ptr, ptr %t712, i32 3
  store ptr %t3, ptr %t716
  %t717 = getelementptr ptr, ptr %t712, i32 4
  store ptr %t710, ptr %t717
  %t718 = getelementptr ptr, ptr %t712, i32 5
  store ptr %t711, ptr %t718
  %t719 = getelementptr ptr, ptr %t712, i32 6
  store ptr %t5, ptr %t719
  %t720 = getelementptr [8 x i8], ptr @str27, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t703, ptr %t705, ptr %t712, ptr %t720, i32 7, i32 0)
  br label %L21
L21:
  br label %bb71
bb71:
  store i32 3, ptr %t27
  %t721 = alloca i8, i32 10
  %t722 = getelementptr i8, ptr %t721, i32 0
  store i8 88, ptr %t722
  %t723 = getelementptr i8, ptr %t721, i32 1
  store i8 88, ptr %t723
  %t724 = getelementptr i8, ptr %t721, i32 2
  store i8 88, ptr %t724
  %t725 = getelementptr i8, ptr %t721, i32 3
  store i8 88, ptr %t725
  %t726 = getelementptr i8, ptr %t721, i32 4
  store i8 88, ptr %t726
  %t727 = getelementptr i8, ptr %t721, i32 5
  store i8 88, ptr %t727
  %t728 = getelementptr i8, ptr %t721, i32 6
  store i8 88, ptr %t728
  %t729 = getelementptr i8, ptr %t721, i32 7
  store i8 88, ptr %t729
  %t730 = getelementptr i8, ptr %t721, i32 8
  store i8 88, ptr %t730
  %t731 = getelementptr i8, ptr %t721, i32 9
  store i8 88, ptr %t731
  %t732 = alloca i32
  store i32 0, ptr %t732
  br label %str_loop_cond126
str_loop_cond126:
  %t733 = load i32, ptr %t732
  %t734 = icmp slt i32 %t733, 10
  br i1 %t734, label %str_loop_body127, label %str_loop_end131
str_loop_body127:
  %t735 = icmp slt i32 %t733, 10
  br i1 %t735, label %str_copy128, label %str_pad129
str_copy128:
  %t736 = getelementptr i8, ptr %t721, i32 %t733
  %t737 = load i8, ptr %t736
  %t738 = getelementptr i8, ptr %t3, i32 %t733
  store i8 %t737, ptr %t738
  br label %str_loop_inc130
str_pad129:
  %t739 = getelementptr i8, ptr %t3, i32 %t733
  store i8 32, ptr %t739
  br label %str_loop_inc130
str_loop_inc130:
  %t740 = add i32 %t733, 1
  store i32 %t740, ptr %t732
  br label %str_loop_cond126
str_loop_end131:
  %t741 = fsub float 0.0, 9.999999747378752e-5
  store float %t741, ptr %t31
  %t742 = load float, ptr %t31
  %t743 = fpext float %t742 to double
  %t744 = call ptr @col6forge_fmt_f(i32 4, i32 1, i32 0, double %t743)
  %t745 = getelementptr [3 x i8], ptr @str24, i32 0, i32 0
  %t746 = alloca ptr, i32 1
  %t747 = getelementptr ptr, ptr %t746, i32 0
  store ptr %t744, ptr %t747
  %t748 = getelementptr [2 x i8], ptr @str25, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t745, ptr %t746, ptr %t748, i32 1)
  br label %L39104
L39104:
  br label %bb76
bb76:
  store i32 0, ptr %t29
  %t749 = sext i32 1 to i64
  %t750 = sub i64 %t749, 1
  %t751 = mul i64 %t750, 1
  %t752 = add i64 0, %t751
  %t753 = mul i64 %t752, 38
  %t754 = getelementptr i8, ptr %t6, i64 %t753
  %t755 = alloca i8, i32 10
  %t756 = getelementptr i8, ptr %t755, i32 0
  store i8 32, ptr %t756
  %t757 = getelementptr i8, ptr %t755, i32 1
  store i8 48, ptr %t757
  %t758 = getelementptr i8, ptr %t755, i32 2
  store i8 46, ptr %t758
  %t759 = getelementptr i8, ptr %t755, i32 3
  store i8 48, ptr %t759
  %t760 = getelementptr i8, ptr %t755, i32 4
  store i8 32, ptr %t760
  %t761 = getelementptr i8, ptr %t755, i32 5
  store i8 32, ptr %t761
  %t762 = getelementptr i8, ptr %t755, i32 6
  store i8 32, ptr %t762
  %t763 = getelementptr i8, ptr %t755, i32 7
  store i8 32, ptr %t763
  %t764 = getelementptr i8, ptr %t755, i32 8
  store i8 32, ptr %t764
  %t765 = getelementptr i8, ptr %t755, i32 9
  store i8 32, ptr %t765
  %t766 = alloca i32
  store i32 0, ptr %t766
  br label %str_loop_cond132
str_loop_cond132:
  %t767 = load i32, ptr %t766
  %t768 = icmp slt i32 %t767, 38
  br i1 %t768, label %str_loop_body133, label %str_loop_end137
str_loop_body133:
  %t769 = icmp slt i32 %t767, 10
  br i1 %t769, label %str_copy134, label %str_pad135
str_copy134:
  %t770 = getelementptr i8, ptr %t755, i32 %t767
  %t771 = load i8, ptr %t770
  %t772 = getelementptr i8, ptr %t754, i32 %t767
  store i8 %t771, ptr %t772
  br label %str_loop_inc136
str_pad135:
  %t773 = getelementptr i8, ptr %t754, i32 %t767
  store i8 32, ptr %t773
  br label %str_loop_inc136
str_loop_inc136:
  %t774 = add i32 %t767, 1
  store i32 %t774, ptr %t766
  br label %str_loop_cond132
str_loop_end137:
  %t775 = sext i32 2 to i64
  %t776 = sub i64 %t775, 1
  %t777 = mul i64 %t776, 1
  %t778 = add i64 0, %t777
  %t779 = mul i64 %t778, 38
  %t780 = getelementptr i8, ptr %t6, i64 %t779
  %t781 = alloca i8, i32 10
  %t782 = getelementptr i8, ptr %t781, i32 0
  store i8 32, ptr %t782
  %t783 = getelementptr i8, ptr %t781, i32 1
  store i8 32, ptr %t783
  %t784 = getelementptr i8, ptr %t781, i32 2
  store i8 46, ptr %t784
  %t785 = getelementptr i8, ptr %t781, i32 3
  store i8 48, ptr %t785
  %t786 = getelementptr i8, ptr %t781, i32 4
  store i8 32, ptr %t786
  %t787 = getelementptr i8, ptr %t781, i32 5
  store i8 32, ptr %t787
  %t788 = getelementptr i8, ptr %t781, i32 6
  store i8 32, ptr %t788
  %t789 = getelementptr i8, ptr %t781, i32 7
  store i8 32, ptr %t789
  %t790 = getelementptr i8, ptr %t781, i32 8
  store i8 32, ptr %t790
  %t791 = getelementptr i8, ptr %t781, i32 9
  store i8 32, ptr %t791
  %t792 = alloca i32
  store i32 0, ptr %t792
  br label %str_loop_cond138
str_loop_cond138:
  %t793 = load i32, ptr %t792
  %t794 = icmp slt i32 %t793, 38
  br i1 %t794, label %str_loop_body139, label %str_loop_end143
str_loop_body139:
  %t795 = icmp slt i32 %t793, 10
  br i1 %t795, label %str_copy140, label %str_pad141
str_copy140:
  %t796 = getelementptr i8, ptr %t781, i32 %t793
  %t797 = load i8, ptr %t796
  %t798 = getelementptr i8, ptr %t780, i32 %t793
  store i8 %t797, ptr %t798
  br label %str_loop_inc142
str_pad141:
  %t799 = getelementptr i8, ptr %t780, i32 %t793
  store i8 32, ptr %t799
  br label %str_loop_inc142
str_loop_inc142:
  %t800 = add i32 %t793, 1
  store i32 %t800, ptr %t792
  br label %str_loop_cond138
str_loop_end143:
  %t801 = sext i32 3 to i64
  %t802 = sub i64 %t801, 1
  %t803 = mul i64 %t802, 1
  %t804 = add i64 0, %t803
  %t805 = mul i64 %t804, 38
  %t806 = getelementptr i8, ptr %t6, i64 %t805
  %t807 = alloca i8, i32 10
  %t808 = getelementptr i8, ptr %t807, i32 0
  store i8 43, ptr %t808
  %t809 = getelementptr i8, ptr %t807, i32 1
  store i8 48, ptr %t809
  %t810 = getelementptr i8, ptr %t807, i32 2
  store i8 46, ptr %t810
  %t811 = getelementptr i8, ptr %t807, i32 3
  store i8 48, ptr %t811
  %t812 = getelementptr i8, ptr %t807, i32 4
  store i8 32, ptr %t812
  %t813 = getelementptr i8, ptr %t807, i32 5
  store i8 32, ptr %t813
  %t814 = getelementptr i8, ptr %t807, i32 6
  store i8 32, ptr %t814
  %t815 = getelementptr i8, ptr %t807, i32 7
  store i8 32, ptr %t815
  %t816 = getelementptr i8, ptr %t807, i32 8
  store i8 32, ptr %t816
  %t817 = getelementptr i8, ptr %t807, i32 9
  store i8 32, ptr %t817
  %t818 = alloca i32
  store i32 0, ptr %t818
  br label %str_loop_cond144
str_loop_cond144:
  %t819 = load i32, ptr %t818
  %t820 = icmp slt i32 %t819, 38
  br i1 %t820, label %str_loop_body145, label %str_loop_end149
str_loop_body145:
  %t821 = icmp slt i32 %t819, 10
  br i1 %t821, label %str_copy146, label %str_pad147
str_copy146:
  %t822 = getelementptr i8, ptr %t807, i32 %t819
  %t823 = load i8, ptr %t822
  %t824 = getelementptr i8, ptr %t806, i32 %t819
  store i8 %t823, ptr %t824
  br label %str_loop_inc148
str_pad147:
  %t825 = getelementptr i8, ptr %t806, i32 %t819
  store i8 32, ptr %t825
  br label %str_loop_inc148
str_loop_inc148:
  %t826 = add i32 %t819, 1
  store i32 %t826, ptr %t818
  br label %str_loop_cond144
str_loop_end149:
  %t827 = sext i32 4 to i64
  %t828 = sub i64 %t827, 1
  %t829 = mul i64 %t828, 1
  %t830 = add i64 0, %t829
  %t831 = mul i64 %t830, 38
  %t832 = getelementptr i8, ptr %t6, i64 %t831
  %t833 = alloca i8, i32 10
  %t834 = getelementptr i8, ptr %t833, i32 0
  store i8 32, ptr %t834
  %t835 = getelementptr i8, ptr %t833, i32 1
  store i8 43, ptr %t835
  %t836 = getelementptr i8, ptr %t833, i32 2
  store i8 46, ptr %t836
  %t837 = getelementptr i8, ptr %t833, i32 3
  store i8 48, ptr %t837
  %t838 = getelementptr i8, ptr %t833, i32 4
  store i8 32, ptr %t838
  %t839 = getelementptr i8, ptr %t833, i32 5
  store i8 32, ptr %t839
  %t840 = getelementptr i8, ptr %t833, i32 6
  store i8 32, ptr %t840
  %t841 = getelementptr i8, ptr %t833, i32 7
  store i8 32, ptr %t841
  %t842 = getelementptr i8, ptr %t833, i32 8
  store i8 32, ptr %t842
  %t843 = getelementptr i8, ptr %t833, i32 9
  store i8 32, ptr %t843
  %t844 = alloca i32
  store i32 0, ptr %t844
  br label %str_loop_cond150
str_loop_cond150:
  %t845 = load i32, ptr %t844
  %t846 = icmp slt i32 %t845, 38
  br i1 %t846, label %str_loop_body151, label %str_loop_end155
str_loop_body151:
  %t847 = icmp slt i32 %t845, 10
  br i1 %t847, label %str_copy152, label %str_pad153
str_copy152:
  %t848 = getelementptr i8, ptr %t833, i32 %t845
  %t849 = load i8, ptr %t848
  %t850 = getelementptr i8, ptr %t832, i32 %t845
  store i8 %t849, ptr %t850
  br label %str_loop_inc154
str_pad153:
  %t851 = getelementptr i8, ptr %t832, i32 %t845
  store i8 32, ptr %t851
  br label %str_loop_inc154
str_loop_inc154:
  %t852 = add i32 %t845, 1
  store i32 %t852, ptr %t844
  br label %str_loop_cond150
str_loop_end155:
  br label %do_prelude156
do_prelude156:
  store i32 1, ptr %t30
  %t853 = icmp sle i32 1, 4
  %t854 = icmp ne i32 1, 0
  br i1 %t854, label %do_trip_range159, label %do_trip_zero_step160
do_trip_zero_step160:
  %t855 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t855, i32 177, i32 7)
  %t856 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t856)
  call void @llvm.trap()
  unreachable
do_trip_range159:
  br i1 %t853, label %do_trip_calc157, label %do_trip_empty158
do_trip_calc157:
  %t857 = sub i32 4, 1
  %t858 = add i32 %t857, 1
  %t859 = sdiv i32 %t858, 1
  %t860 = sext i32 %t859 to i64
  br label %do_trip_done161
do_trip_empty158:
  br label %do_trip_done161
do_trip_done161:
  %t861 = phi i64 [ %t860, %do_trip_calc157 ], [ 0, %do_trip_empty158 ]
  br label %do_test162
do_test162:
  %t862 = phi i64 [ 0, %do_trip_done161 ], [ %t863, %do_inc163 ]
  %t864 = icmp slt i64 %t862, %t861
  br i1 %t864, label %bb82, label %bb85
bb82:
  %t865 = load i32, ptr %t30
  %t866 = sext i32 %t865 to i64
  %t867 = sub i64 %t866, 1
  %t868 = mul i64 %t867, 1
  %t869 = add i64 0, %t868
  %t870 = mul i64 %t869, 38
  %t871 = getelementptr i8, ptr %t6, i64 %t870
  %t872 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t871, i32 38)
  %t873 = icmp eq i32 %t872, 0
  br i1 %t873, label %if_then164, label %bb83
if_then164:
  store i32 1, ptr %t29
  br label %bb83
bb83:
  %t874 = load i32, ptr %t29
  %t875 = sub i32 %t874, 1
  %t876 = icmp slt i32 %t875, 0
  br i1 %t876, label %L40031, label %arith_if_zero165
arith_if_zero165:
  %t877 = icmp eq i32 %t875, 0
  br i1 %t877, label %L10030, label %L40031
L40031:
  br label %do_inc163
do_inc163:
  %t878 = load i32, ptr %t30
  %t879 = add i32 %t878, 1
  store i32 %t879, ptr %t30
  %t863 = add i64 %t862, 1
  br label %do_test162
bb85:
  br label %L20030
L10030:
  %t880 = load i32, ptr %t17
  %t881 = add i32 %t880, 1
  store i32 %t881, ptr %t17
  br label %bb87
bb87:
  %t882 = load i32, ptr %t26
  %t883 = load i32, ptr %t27
  %t884 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t885 = alloca i32, i32 1
  %t886 = getelementptr i32, ptr %t885, i32 0
  store i32 %t883, ptr %t886
  %t887 = alloca ptr, i32 1
  %t888 = getelementptr ptr, ptr %t887, i32 0
  store ptr %t886, ptr %t888
  %t889 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t882, ptr %t884, ptr %t887, ptr %t889, i32 1, i32 0)
  br label %bb88
bb88:
  br label %L31
L20030:
  %t890 = load i32, ptr %t18
  %t891 = add i32 %t890, 1
  store i32 %t891, ptr %t18
  br label %bb90
bb90:
  %t892 = alloca i8, i32 10
  %t893 = getelementptr i8, ptr %t892, i32 0
  store i8 32, ptr %t893
  %t894 = getelementptr i8, ptr %t892, i32 1
  store i8 48, ptr %t894
  %t895 = getelementptr i8, ptr %t892, i32 2
  store i8 46, ptr %t895
  %t896 = getelementptr i8, ptr %t892, i32 3
  store i8 48, ptr %t896
  %t897 = getelementptr i8, ptr %t892, i32 4
  store i8 32, ptr %t897
  %t898 = getelementptr i8, ptr %t892, i32 5
  store i8 32, ptr %t898
  %t899 = getelementptr i8, ptr %t892, i32 6
  store i8 32, ptr %t899
  %t900 = getelementptr i8, ptr %t892, i32 7
  store i8 32, ptr %t900
  %t901 = getelementptr i8, ptr %t892, i32 8
  store i8 32, ptr %t901
  %t902 = getelementptr i8, ptr %t892, i32 9
  store i8 32, ptr %t902
  %t903 = alloca i32
  store i32 0, ptr %t903
  br label %str_loop_cond166
str_loop_cond166:
  %t904 = load i32, ptr %t903
  %t905 = icmp slt i32 %t904, 38
  br i1 %t905, label %str_loop_body167, label %str_loop_end171
str_loop_body167:
  %t906 = icmp slt i32 %t904, 10
  br i1 %t906, label %str_copy168, label %str_pad169
str_copy168:
  %t907 = getelementptr i8, ptr %t892, i32 %t904
  %t908 = load i8, ptr %t907
  %t909 = getelementptr i8, ptr %t5, i32 %t904
  store i8 %t908, ptr %t909
  br label %str_loop_inc170
str_pad169:
  %t910 = getelementptr i8, ptr %t5, i32 %t904
  store i8 32, ptr %t910
  br label %str_loop_inc170
str_loop_inc170:
  %t911 = add i32 %t904, 1
  store i32 %t911, ptr %t903
  br label %str_loop_cond166
str_loop_end171:
  %t912 = alloca i8, i32 29
  %t913 = getelementptr i8, ptr %t912, i32 0
  store i8 67, ptr %t913
  %t914 = getelementptr i8, ptr %t912, i32 1
  store i8 79, ptr %t914
  %t915 = getelementptr i8, ptr %t912, i32 2
  store i8 77, ptr %t915
  %t916 = getelementptr i8, ptr %t912, i32 3
  store i8 80, ptr %t916
  %t917 = getelementptr i8, ptr %t912, i32 4
  store i8 85, ptr %t917
  %t918 = getelementptr i8, ptr %t912, i32 5
  store i8 84, ptr %t918
  %t919 = getelementptr i8, ptr %t912, i32 6
  store i8 69, ptr %t919
  %t920 = getelementptr i8, ptr %t912, i32 7
  store i8 68, ptr %t920
  %t921 = getelementptr i8, ptr %t912, i32 8
  store i8 32, ptr %t921
  %t922 = getelementptr i8, ptr %t912, i32 9
  store i8 86, ptr %t922
  %t923 = getelementptr i8, ptr %t912, i32 10
  store i8 65, ptr %t923
  %t924 = getelementptr i8, ptr %t912, i32 11
  store i8 76, ptr %t924
  %t925 = getelementptr i8, ptr %t912, i32 12
  store i8 85, ptr %t925
  %t926 = getelementptr i8, ptr %t912, i32 13
  store i8 69, ptr %t926
  %t927 = getelementptr i8, ptr %t912, i32 14
  store i8 32, ptr %t927
  %t928 = getelementptr i8, ptr %t912, i32 15
  store i8 78, ptr %t928
  %t929 = getelementptr i8, ptr %t912, i32 16
  store i8 79, ptr %t929
  %t930 = getelementptr i8, ptr %t912, i32 17
  store i8 84, ptr %t930
  %t931 = getelementptr i8, ptr %t912, i32 18
  store i8 32, ptr %t931
  %t932 = getelementptr i8, ptr %t912, i32 19
  store i8 67, ptr %t932
  %t933 = getelementptr i8, ptr %t912, i32 20
  store i8 79, ptr %t933
  %t934 = getelementptr i8, ptr %t912, i32 21
  store i8 78, ptr %t934
  %t935 = getelementptr i8, ptr %t912, i32 22
  store i8 83, ptr %t935
  %t936 = getelementptr i8, ptr %t912, i32 23
  store i8 73, ptr %t936
  %t937 = getelementptr i8, ptr %t912, i32 24
  store i8 83, ptr %t937
  %t938 = getelementptr i8, ptr %t912, i32 25
  store i8 84, ptr %t938
  %t939 = getelementptr i8, ptr %t912, i32 26
  store i8 69, ptr %t939
  %t940 = getelementptr i8, ptr %t912, i32 27
  store i8 78, ptr %t940
  %t941 = getelementptr i8, ptr %t912, i32 28
  store i8 84, ptr %t941
  %t942 = alloca i32
  store i32 0, ptr %t942
  br label %str_loop_cond172
str_loop_cond172:
  %t943 = load i32, ptr %t942
  %t944 = icmp slt i32 %t943, 31
  br i1 %t944, label %str_loop_body173, label %str_loop_end177
str_loop_body173:
  %t945 = icmp slt i32 %t943, 29
  br i1 %t945, label %str_copy174, label %str_pad175
str_copy174:
  %t946 = getelementptr i8, ptr %t912, i32 %t943
  %t947 = load i8, ptr %t946
  %t948 = getelementptr i8, ptr %t15, i32 %t943
  store i8 %t947, ptr %t948
  br label %str_loop_inc176
str_pad175:
  %t949 = getelementptr i8, ptr %t15, i32 %t943
  store i8 32, ptr %t949
  br label %str_loop_inc176
str_loop_inc176:
  %t950 = add i32 %t943, 1
  store i32 %t950, ptr %t942
  br label %str_loop_cond172
str_loop_end177:
  %t951 = load i32, ptr %t26
  %t952 = load i32, ptr %t27
  %t953 = load i32, ptr %t27
  %t954 = getelementptr [56 x i8], ptr @str18, i32 0, i32 0
  %t955 = alloca i32, i32 3
  %t956 = getelementptr i32, ptr %t955, i32 0
  store i32 %t953, ptr %t956
  %t957 = getelementptr i32, ptr %t955, i32 1
  store i32 31, ptr %t957
  %t958 = getelementptr i32, ptr %t955, i32 2
  store i32 31, ptr %t958
  %t959 = alloca ptr, i32 4
  %t960 = getelementptr ptr, ptr %t959, i32 0
  store ptr %t956, ptr %t960
  %t961 = getelementptr ptr, ptr %t959, i32 1
  store ptr %t957, ptr %t961
  %t962 = getelementptr ptr, ptr %t959, i32 2
  store ptr %t958, ptr %t962
  %t963 = getelementptr ptr, ptr %t959, i32 3
  store ptr %t15, ptr %t963
  %t964 = getelementptr [5 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t951, ptr %t954, ptr %t959, ptr %t964, i32 4, i32 0)
  br label %bb93
bb93:
  %t965 = alloca i8, i32 30
  %t966 = getelementptr i8, ptr %t965, i32 0
  store i8 87, ptr %t966
  %t967 = getelementptr i8, ptr %t965, i32 1
  store i8 73, ptr %t967
  %t968 = getelementptr i8, ptr %t965, i32 2
  store i8 84, ptr %t968
  %t969 = getelementptr i8, ptr %t965, i32 3
  store i8 72, ptr %t969
  %t970 = getelementptr i8, ptr %t965, i32 4
  store i8 32, ptr %t970
  %t971 = getelementptr i8, ptr %t965, i32 5
  store i8 80, ptr %t971
  %t972 = getelementptr i8, ptr %t965, i32 6
  store i8 69, ptr %t972
  %t973 = getelementptr i8, ptr %t965, i32 7
  store i8 82, ptr %t973
  %t974 = getelementptr i8, ptr %t965, i32 8
  store i8 77, ptr %t974
  %t975 = getelementptr i8, ptr %t965, i32 9
  store i8 73, ptr %t975
  %t976 = getelementptr i8, ptr %t965, i32 10
  store i8 83, ptr %t976
  %t977 = getelementptr i8, ptr %t965, i32 11
  store i8 83, ptr %t977
  %t978 = getelementptr i8, ptr %t965, i32 12
  store i8 73, ptr %t978
  %t979 = getelementptr i8, ptr %t965, i32 13
  store i8 66, ptr %t979
  %t980 = getelementptr i8, ptr %t965, i32 14
  store i8 76, ptr %t980
  %t981 = getelementptr i8, ptr %t965, i32 15
  store i8 69, ptr %t981
  %t982 = getelementptr i8, ptr %t965, i32 16
  store i8 32, ptr %t982
  %t983 = getelementptr i8, ptr %t965, i32 17
  store i8 79, ptr %t983
  %t984 = getelementptr i8, ptr %t965, i32 18
  store i8 80, ptr %t984
  %t985 = getelementptr i8, ptr %t965, i32 19
  store i8 84, ptr %t985
  %t986 = getelementptr i8, ptr %t965, i32 20
  store i8 73, ptr %t986
  %t987 = getelementptr i8, ptr %t965, i32 21
  store i8 79, ptr %t987
  %t988 = getelementptr i8, ptr %t965, i32 22
  store i8 78, ptr %t988
  %t989 = getelementptr i8, ptr %t965, i32 23
  store i8 83, ptr %t989
  %t990 = getelementptr i8, ptr %t965, i32 24
  store i8 32, ptr %t990
  %t991 = getelementptr i8, ptr %t965, i32 25
  store i8 65, ptr %t991
  %t992 = getelementptr i8, ptr %t965, i32 26
  store i8 66, ptr %t992
  %t993 = getelementptr i8, ptr %t965, i32 27
  store i8 79, ptr %t993
  %t994 = getelementptr i8, ptr %t965, i32 28
  store i8 86, ptr %t994
  %t995 = getelementptr i8, ptr %t965, i32 29
  store i8 69, ptr %t995
  %t996 = alloca i32
  store i32 0, ptr %t996
  br label %str_loop_cond178
str_loop_cond178:
  %t997 = load i32, ptr %t996
  %t998 = icmp slt i32 %t997, 31
  br i1 %t998, label %str_loop_body179, label %str_loop_end183
str_loop_body179:
  %t999 = icmp slt i32 %t997, 30
  br i1 %t999, label %str_copy180, label %str_pad181
str_copy180:
  %t1000 = getelementptr i8, ptr %t965, i32 %t997
  %t1001 = load i8, ptr %t1000
  %t1002 = getelementptr i8, ptr %t15, i32 %t997
  store i8 %t1001, ptr %t1002
  br label %str_loop_inc182
str_pad181:
  %t1003 = getelementptr i8, ptr %t15, i32 %t997
  store i8 32, ptr %t1003
  br label %str_loop_inc182
str_loop_inc182:
  %t1004 = add i32 %t997, 1
  store i32 %t1004, ptr %t996
  br label %str_loop_cond178
str_loop_end183:
  %t1005 = load i32, ptr %t26
  %t1006 = getelementptr [56 x i8], ptr @str20, i32 0, i32 0
  %t1007 = alloca i32, i32 2
  %t1008 = getelementptr i32, ptr %t1007, i32 0
  store i32 31, ptr %t1008
  %t1009 = getelementptr i32, ptr %t1007, i32 1
  store i32 31, ptr %t1009
  %t1010 = alloca ptr, i32 3
  %t1011 = getelementptr ptr, ptr %t1010, i32 0
  store ptr %t1008, ptr %t1011
  %t1012 = getelementptr ptr, ptr %t1010, i32 1
  store ptr %t1009, ptr %t1012
  %t1013 = getelementptr ptr, ptr %t1010, i32 2
  store ptr %t15, ptr %t1013
  %t1014 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1005, ptr %t1006, ptr %t1010, ptr %t1014, i32 3, i32 0)
  br label %bb95
bb95:
  %t1015 = load i32, ptr %t26
  %t1016 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t1017 = alloca i32, i32 2
  %t1018 = getelementptr i32, ptr %t1017, i32 0
  store i32 21, ptr %t1018
  %t1019 = getelementptr i32, ptr %t1017, i32 1
  store i32 10, ptr %t1019
  %t1020 = alloca ptr, i32 3
  %t1021 = getelementptr ptr, ptr %t1020, i32 0
  store ptr %t1018, ptr %t1021
  %t1022 = getelementptr ptr, ptr %t1020, i32 1
  store ptr %t1019, ptr %t1022
  %t1023 = getelementptr ptr, ptr %t1020, i32 2
  store ptr %t3, ptr %t1023
  %t1024 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1015, ptr %t1016, ptr %t1020, ptr %t1024, i32 3, i32 0)
  br label %bb96
bb96:
  %t1025 = load i32, ptr %t26
  %t1026 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t1027 = alloca i32, i32 2
  %t1028 = getelementptr i32, ptr %t1027, i32 0
  store i32 21, ptr %t1028
  %t1029 = getelementptr i32, ptr %t1027, i32 1
  store i32 21, ptr %t1029
  %t1030 = alloca ptr, i32 3
  %t1031 = getelementptr ptr, ptr %t1030, i32 0
  store ptr %t1028, ptr %t1031
  %t1032 = getelementptr ptr, ptr %t1030, i32 1
  store ptr %t1029, ptr %t1032
  %t1033 = getelementptr ptr, ptr %t1030, i32 2
  store ptr %t5, ptr %t1033
  %t1034 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1025, ptr %t1026, ptr %t1030, ptr %t1034, i32 3, i32 0)
  br label %L31
L31:
  br label %bb98
bb98:
  store i32 4, ptr %t27
  %t1035 = alloca i8, i32 10
  %t1036 = getelementptr i8, ptr %t1035, i32 0
  store i8 88, ptr %t1036
  %t1037 = getelementptr i8, ptr %t1035, i32 1
  store i8 88, ptr %t1037
  %t1038 = getelementptr i8, ptr %t1035, i32 2
  store i8 88, ptr %t1038
  %t1039 = getelementptr i8, ptr %t1035, i32 3
  store i8 88, ptr %t1039
  %t1040 = getelementptr i8, ptr %t1035, i32 4
  store i8 88, ptr %t1040
  %t1041 = getelementptr i8, ptr %t1035, i32 5
  store i8 88, ptr %t1041
  %t1042 = getelementptr i8, ptr %t1035, i32 6
  store i8 88, ptr %t1042
  %t1043 = getelementptr i8, ptr %t1035, i32 7
  store i8 88, ptr %t1043
  %t1044 = getelementptr i8, ptr %t1035, i32 8
  store i8 88, ptr %t1044
  %t1045 = getelementptr i8, ptr %t1035, i32 9
  store i8 88, ptr %t1045
  %t1046 = alloca i32
  store i32 0, ptr %t1046
  br label %str_loop_cond184
str_loop_cond184:
  %t1047 = load i32, ptr %t1046
  %t1048 = icmp slt i32 %t1047, 10
  br i1 %t1048, label %str_loop_body185, label %str_loop_end189
str_loop_body185:
  %t1049 = icmp slt i32 %t1047, 10
  br i1 %t1049, label %str_copy186, label %str_pad187
str_copy186:
  %t1050 = getelementptr i8, ptr %t1035, i32 %t1047
  %t1051 = load i8, ptr %t1050
  %t1052 = getelementptr i8, ptr %t3, i32 %t1047
  store i8 %t1051, ptr %t1052
  br label %str_loop_inc188
str_pad187:
  %t1053 = getelementptr i8, ptr %t3, i32 %t1047
  store i8 32, ptr %t1053
  br label %str_loop_inc188
str_loop_inc188:
  %t1054 = add i32 %t1047, 1
  store i32 %t1054, ptr %t1046
  br label %str_loop_cond184
str_loop_end189:
  store float 2.3175e2, ptr %t31
  %t1055 = load float, ptr %t31
  %t1056 = fpext float %t1055 to double
  %t1057 = call ptr @col6forge_fmt_f(i32 4, i32 2, i32 0, double %t1056)
  %t1058 = getelementptr [3 x i8], ptr @str24, i32 0, i32 0
  %t1059 = alloca ptr, i32 1
  %t1060 = getelementptr ptr, ptr %t1059, i32 0
  store ptr %t1057, ptr %t1060
  %t1061 = getelementptr [2 x i8], ptr @str25, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t1058, ptr %t1059, ptr %t1061, i32 1)
  br label %L39105
L39105:
  br label %bb103
bb103:
  store i32 0, ptr %t29
  %t1062 = alloca i8, i32 10
  %t1063 = getelementptr i8, ptr %t1062, i32 0
  store i8 42, ptr %t1063
  %t1064 = getelementptr i8, ptr %t1062, i32 1
  store i8 42, ptr %t1064
  %t1065 = getelementptr i8, ptr %t1062, i32 2
  store i8 42, ptr %t1065
  %t1066 = getelementptr i8, ptr %t1062, i32 3
  store i8 42, ptr %t1066
  %t1067 = getelementptr i8, ptr %t1062, i32 4
  store i8 32, ptr %t1067
  %t1068 = getelementptr i8, ptr %t1062, i32 5
  store i8 32, ptr %t1068
  %t1069 = getelementptr i8, ptr %t1062, i32 6
  store i8 32, ptr %t1069
  %t1070 = getelementptr i8, ptr %t1062, i32 7
  store i8 32, ptr %t1070
  %t1071 = getelementptr i8, ptr %t1062, i32 8
  store i8 32, ptr %t1071
  %t1072 = getelementptr i8, ptr %t1062, i32 9
  store i8 32, ptr %t1072
  %t1073 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t1062, i32 10)
  %t1074 = icmp eq i32 %t1073, 0
  br i1 %t1074, label %if_then190, label %bb105
if_then190:
  store i32 1, ptr %t29
  br label %bb105
bb105:
  %t1075 = load i32, ptr %t29
  %t1076 = sub i32 %t1075, 1
  %t1077 = icmp slt i32 %t1076, 0
  br i1 %t1077, label %L20040, label %arith_if_zero191
arith_if_zero191:
  %t1078 = icmp eq i32 %t1076, 0
  br i1 %t1078, label %L10040, label %L20040
L10040:
  %t1079 = load i32, ptr %t17
  %t1080 = add i32 %t1079, 1
  store i32 %t1080, ptr %t17
  br label %bb107
bb107:
  %t1081 = load i32, ptr %t26
  %t1082 = load i32, ptr %t27
  %t1083 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t1084 = alloca i32, i32 1
  %t1085 = getelementptr i32, ptr %t1084, i32 0
  store i32 %t1082, ptr %t1085
  %t1086 = alloca ptr, i32 1
  %t1087 = getelementptr ptr, ptr %t1086, i32 0
  store ptr %t1085, ptr %t1087
  %t1088 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1081, ptr %t1083, ptr %t1086, ptr %t1088, i32 1, i32 0)
  br label %bb108
bb108:
  br label %L41
L20040:
  %t1089 = load i32, ptr %t18
  %t1090 = add i32 %t1089, 1
  store i32 %t1090, ptr %t18
  br label %bb110
bb110:
  %t1091 = alloca i8, i32 10
  %t1092 = getelementptr i8, ptr %t1091, i32 0
  store i8 42, ptr %t1092
  %t1093 = getelementptr i8, ptr %t1091, i32 1
  store i8 42, ptr %t1093
  %t1094 = getelementptr i8, ptr %t1091, i32 2
  store i8 42, ptr %t1094
  %t1095 = getelementptr i8, ptr %t1091, i32 3
  store i8 42, ptr %t1095
  %t1096 = getelementptr i8, ptr %t1091, i32 4
  store i8 32, ptr %t1096
  %t1097 = getelementptr i8, ptr %t1091, i32 5
  store i8 32, ptr %t1097
  %t1098 = getelementptr i8, ptr %t1091, i32 6
  store i8 32, ptr %t1098
  %t1099 = getelementptr i8, ptr %t1091, i32 7
  store i8 32, ptr %t1099
  %t1100 = getelementptr i8, ptr %t1091, i32 8
  store i8 32, ptr %t1100
  %t1101 = getelementptr i8, ptr %t1091, i32 9
  store i8 32, ptr %t1101
  %t1102 = alloca i32
  store i32 0, ptr %t1102
  br label %str_loop_cond192
str_loop_cond192:
  %t1103 = load i32, ptr %t1102
  %t1104 = icmp slt i32 %t1103, 38
  br i1 %t1104, label %str_loop_body193, label %str_loop_end197
str_loop_body193:
  %t1105 = icmp slt i32 %t1103, 10
  br i1 %t1105, label %str_copy194, label %str_pad195
str_copy194:
  %t1106 = getelementptr i8, ptr %t1091, i32 %t1103
  %t1107 = load i8, ptr %t1106
  %t1108 = getelementptr i8, ptr %t5, i32 %t1103
  store i8 %t1107, ptr %t1108
  br label %str_loop_inc196
str_pad195:
  %t1109 = getelementptr i8, ptr %t5, i32 %t1103
  store i8 32, ptr %t1109
  br label %str_loop_inc196
str_loop_inc196:
  %t1110 = add i32 %t1103, 1
  store i32 %t1110, ptr %t1102
  br label %str_loop_cond192
str_loop_end197:
  %t1111 = load i32, ptr %t26
  %t1112 = load i32, ptr %t27
  %t1113 = getelementptr [85 x i8], ptr @str26, i32 0, i32 0
  %t1114 = alloca i32, i32 5
  %t1115 = getelementptr i32, ptr %t1114, i32 0
  store i32 %t1112, ptr %t1115
  %t1116 = getelementptr i32, ptr %t1114, i32 1
  store i32 21, ptr %t1116
  %t1117 = getelementptr i32, ptr %t1114, i32 2
  store i32 10, ptr %t1117
  %t1118 = getelementptr i32, ptr %t1114, i32 3
  store i32 21, ptr %t1118
  %t1119 = getelementptr i32, ptr %t1114, i32 4
  store i32 21, ptr %t1119
  %t1120 = alloca ptr, i32 7
  %t1121 = getelementptr ptr, ptr %t1120, i32 0
  store ptr %t1115, ptr %t1121
  %t1122 = getelementptr ptr, ptr %t1120, i32 1
  store ptr %t1116, ptr %t1122
  %t1123 = getelementptr ptr, ptr %t1120, i32 2
  store ptr %t1117, ptr %t1123
  %t1124 = getelementptr ptr, ptr %t1120, i32 3
  store ptr %t3, ptr %t1124
  %t1125 = getelementptr ptr, ptr %t1120, i32 4
  store ptr %t1118, ptr %t1125
  %t1126 = getelementptr ptr, ptr %t1120, i32 5
  store ptr %t1119, ptr %t1126
  %t1127 = getelementptr ptr, ptr %t1120, i32 6
  store ptr %t5, ptr %t1127
  %t1128 = getelementptr [8 x i8], ptr @str27, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1111, ptr %t1113, ptr %t1120, ptr %t1128, i32 7, i32 0)
  br label %L41
L41:
  br label %bb113
bb113:
  store i32 5, ptr %t27
  %t1129 = alloca i8, i32 10
  %t1130 = getelementptr i8, ptr %t1129, i32 0
  store i8 88, ptr %t1130
  %t1131 = getelementptr i8, ptr %t1129, i32 1
  store i8 88, ptr %t1131
  %t1132 = getelementptr i8, ptr %t1129, i32 2
  store i8 88, ptr %t1132
  %t1133 = getelementptr i8, ptr %t1129, i32 3
  store i8 88, ptr %t1133
  %t1134 = getelementptr i8, ptr %t1129, i32 4
  store i8 88, ptr %t1134
  %t1135 = getelementptr i8, ptr %t1129, i32 5
  store i8 88, ptr %t1135
  %t1136 = getelementptr i8, ptr %t1129, i32 6
  store i8 88, ptr %t1136
  %t1137 = getelementptr i8, ptr %t1129, i32 7
  store i8 88, ptr %t1137
  %t1138 = getelementptr i8, ptr %t1129, i32 8
  store i8 88, ptr %t1138
  %t1139 = getelementptr i8, ptr %t1129, i32 9
  store i8 88, ptr %t1139
  %t1140 = alloca i32
  store i32 0, ptr %t1140
  br label %str_loop_cond198
str_loop_cond198:
  %t1141 = load i32, ptr %t1140
  %t1142 = icmp slt i32 %t1141, 10
  br i1 %t1142, label %str_loop_body199, label %str_loop_end203
str_loop_body199:
  %t1143 = icmp slt i32 %t1141, 10
  br i1 %t1143, label %str_copy200, label %str_pad201
str_copy200:
  %t1144 = getelementptr i8, ptr %t1129, i32 %t1141
  %t1145 = load i8, ptr %t1144
  %t1146 = getelementptr i8, ptr %t3, i32 %t1141
  store i8 %t1145, ptr %t1146
  br label %str_loop_inc202
str_pad201:
  %t1147 = getelementptr i8, ptr %t3, i32 %t1141
  store i8 32, ptr %t1147
  br label %str_loop_inc202
str_loop_inc202:
  %t1148 = add i32 %t1141, 1
  store i32 %t1148, ptr %t1140
  br label %str_loop_cond198
str_loop_end203:
  store float 2.345e3, ptr %t31
  %t1149 = load float, ptr %t31
  %t1150 = fpext float %t1149 to double
  %t1151 = call ptr @col6forge_fmt_e(i32 9, i32 4, i32 0, i32 0, i32 0, double %t1150)
  %t1152 = getelementptr [7 x i8], ptr @str28, i32 0, i32 0
  %t1153 = alloca ptr, i32 1
  %t1154 = getelementptr ptr, ptr %t1153, i32 0
  store ptr %t1151, ptr %t1154
  %t1155 = getelementptr [2 x i8], ptr @str25, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t1152, ptr %t1153, ptr %t1155, i32 1)
  br label %L39106
L39106:
  br label %bb118
bb118:
  store i32 0, ptr %t29
  %t1156 = sext i32 1 to i64
  %t1157 = sub i64 %t1156, 1
  %t1158 = mul i64 %t1157, 1
  %t1159 = add i64 0, %t1158
  %t1160 = mul i64 %t1159, 38
  %t1161 = getelementptr i8, ptr %t6, i64 %t1160
  %t1162 = alloca i8, i32 10
  %t1163 = getelementptr i8, ptr %t1162, i32 0
  store i8 32, ptr %t1163
  %t1164 = getelementptr i8, ptr %t1162, i32 1
  store i8 46, ptr %t1164
  %t1165 = getelementptr i8, ptr %t1162, i32 2
  store i8 50, ptr %t1165
  %t1166 = getelementptr i8, ptr %t1162, i32 3
  store i8 51, ptr %t1166
  %t1167 = getelementptr i8, ptr %t1162, i32 4
  store i8 52, ptr %t1167
  %t1168 = getelementptr i8, ptr %t1162, i32 5
  store i8 53, ptr %t1168
  %t1169 = getelementptr i8, ptr %t1162, i32 6
  store i8 69, ptr %t1169
  %t1170 = getelementptr i8, ptr %t1162, i32 7
  store i8 43, ptr %t1170
  %t1171 = getelementptr i8, ptr %t1162, i32 8
  store i8 48, ptr %t1171
  %t1172 = getelementptr i8, ptr %t1162, i32 9
  store i8 52, ptr %t1172
  %t1173 = alloca i32
  store i32 0, ptr %t1173
  br label %str_loop_cond204
str_loop_cond204:
  %t1174 = load i32, ptr %t1173
  %t1175 = icmp slt i32 %t1174, 38
  br i1 %t1175, label %str_loop_body205, label %str_loop_end209
str_loop_body205:
  %t1176 = icmp slt i32 %t1174, 10
  br i1 %t1176, label %str_copy206, label %str_pad207
str_copy206:
  %t1177 = getelementptr i8, ptr %t1162, i32 %t1174
  %t1178 = load i8, ptr %t1177
  %t1179 = getelementptr i8, ptr %t1161, i32 %t1174
  store i8 %t1178, ptr %t1179
  br label %str_loop_inc208
str_pad207:
  %t1180 = getelementptr i8, ptr %t1161, i32 %t1174
  store i8 32, ptr %t1180
  br label %str_loop_inc208
str_loop_inc208:
  %t1181 = add i32 %t1174, 1
  store i32 %t1181, ptr %t1173
  br label %str_loop_cond204
str_loop_end209:
  %t1182 = sext i32 2 to i64
  %t1183 = sub i64 %t1182, 1
  %t1184 = mul i64 %t1183, 1
  %t1185 = add i64 0, %t1184
  %t1186 = mul i64 %t1185, 38
  %t1187 = getelementptr i8, ptr %t6, i64 %t1186
  %t1188 = alloca i8, i32 10
  %t1189 = getelementptr i8, ptr %t1188, i32 0
  store i8 32, ptr %t1189
  %t1190 = getelementptr i8, ptr %t1188, i32 1
  store i8 46, ptr %t1190
  %t1191 = getelementptr i8, ptr %t1188, i32 2
  store i8 50, ptr %t1191
  %t1192 = getelementptr i8, ptr %t1188, i32 3
  store i8 51, ptr %t1192
  %t1193 = getelementptr i8, ptr %t1188, i32 4
  store i8 52, ptr %t1193
  %t1194 = getelementptr i8, ptr %t1188, i32 5
  store i8 53, ptr %t1194
  %t1195 = getelementptr i8, ptr %t1188, i32 6
  store i8 43, ptr %t1195
  %t1196 = getelementptr i8, ptr %t1188, i32 7
  store i8 48, ptr %t1196
  %t1197 = getelementptr i8, ptr %t1188, i32 8
  store i8 48, ptr %t1197
  %t1198 = getelementptr i8, ptr %t1188, i32 9
  store i8 52, ptr %t1198
  %t1199 = alloca i32
  store i32 0, ptr %t1199
  br label %str_loop_cond210
str_loop_cond210:
  %t1200 = load i32, ptr %t1199
  %t1201 = icmp slt i32 %t1200, 38
  br i1 %t1201, label %str_loop_body211, label %str_loop_end215
str_loop_body211:
  %t1202 = icmp slt i32 %t1200, 10
  br i1 %t1202, label %str_copy212, label %str_pad213
str_copy212:
  %t1203 = getelementptr i8, ptr %t1188, i32 %t1200
  %t1204 = load i8, ptr %t1203
  %t1205 = getelementptr i8, ptr %t1187, i32 %t1200
  store i8 %t1204, ptr %t1205
  br label %str_loop_inc214
str_pad213:
  %t1206 = getelementptr i8, ptr %t1187, i32 %t1200
  store i8 32, ptr %t1206
  br label %str_loop_inc214
str_loop_inc214:
  %t1207 = add i32 %t1200, 1
  store i32 %t1207, ptr %t1199
  br label %str_loop_cond210
str_loop_end215:
  br label %do_prelude216
do_prelude216:
  store i32 1, ptr %t30
  %t1208 = icmp sle i32 1, 2
  %t1209 = icmp ne i32 1, 0
  br i1 %t1209, label %do_trip_range219, label %do_trip_zero_step220
do_trip_zero_step220:
  %t1210 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1210, i32 219, i32 7)
  %t1211 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1211)
  call void @llvm.trap()
  unreachable
do_trip_range219:
  br i1 %t1208, label %do_trip_calc217, label %do_trip_empty218
do_trip_calc217:
  %t1212 = sub i32 2, 1
  %t1213 = add i32 %t1212, 1
  %t1214 = sdiv i32 %t1213, 1
  %t1215 = sext i32 %t1214 to i64
  br label %do_trip_done221
do_trip_empty218:
  br label %do_trip_done221
do_trip_done221:
  %t1216 = phi i64 [ %t1215, %do_trip_calc217 ], [ 0, %do_trip_empty218 ]
  br label %do_test222
do_test222:
  %t1217 = phi i64 [ 0, %do_trip_done221 ], [ %t1218, %do_inc223 ]
  %t1219 = icmp slt i64 %t1217, %t1216
  br i1 %t1219, label %bb122, label %bb125
bb122:
  %t1220 = load i32, ptr %t30
  %t1221 = sext i32 %t1220 to i64
  %t1222 = sub i64 %t1221, 1
  %t1223 = mul i64 %t1222, 1
  %t1224 = add i64 0, %t1223
  %t1225 = mul i64 %t1224, 38
  %t1226 = getelementptr i8, ptr %t6, i64 %t1225
  %t1227 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t1226, i32 38)
  %t1228 = icmp eq i32 %t1227, 0
  br i1 %t1228, label %if_then224, label %bb123
if_then224:
  store i32 1, ptr %t29
  br label %bb123
bb123:
  %t1229 = load i32, ptr %t29
  %t1230 = sub i32 %t1229, 1
  %t1231 = icmp slt i32 %t1230, 0
  br i1 %t1231, label %L40051, label %arith_if_zero225
arith_if_zero225:
  %t1232 = icmp eq i32 %t1230, 0
  br i1 %t1232, label %L10050, label %L40051
L40051:
  br label %do_inc223
do_inc223:
  %t1233 = load i32, ptr %t30
  %t1234 = add i32 %t1233, 1
  store i32 %t1234, ptr %t30
  %t1218 = add i64 %t1217, 1
  br label %do_test222
bb125:
  br label %L20050
L10050:
  %t1235 = load i32, ptr %t17
  %t1236 = add i32 %t1235, 1
  store i32 %t1236, ptr %t17
  br label %bb127
bb127:
  %t1237 = load i32, ptr %t26
  %t1238 = load i32, ptr %t27
  %t1239 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t1240 = alloca i32, i32 1
  %t1241 = getelementptr i32, ptr %t1240, i32 0
  store i32 %t1238, ptr %t1241
  %t1242 = alloca ptr, i32 1
  %t1243 = getelementptr ptr, ptr %t1242, i32 0
  store ptr %t1241, ptr %t1243
  %t1244 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1237, ptr %t1239, ptr %t1242, ptr %t1244, i32 1, i32 0)
  br label %bb128
bb128:
  br label %L51
L20050:
  %t1245 = load i32, ptr %t18
  %t1246 = add i32 %t1245, 1
  store i32 %t1246, ptr %t18
  br label %bb130
bb130:
  %t1247 = alloca i8, i32 10
  %t1248 = getelementptr i8, ptr %t1247, i32 0
  store i8 32, ptr %t1248
  %t1249 = getelementptr i8, ptr %t1247, i32 1
  store i8 46, ptr %t1249
  %t1250 = getelementptr i8, ptr %t1247, i32 2
  store i8 50, ptr %t1250
  %t1251 = getelementptr i8, ptr %t1247, i32 3
  store i8 51, ptr %t1251
  %t1252 = getelementptr i8, ptr %t1247, i32 4
  store i8 52, ptr %t1252
  %t1253 = getelementptr i8, ptr %t1247, i32 5
  store i8 53, ptr %t1253
  %t1254 = getelementptr i8, ptr %t1247, i32 6
  store i8 69, ptr %t1254
  %t1255 = getelementptr i8, ptr %t1247, i32 7
  store i8 43, ptr %t1255
  %t1256 = getelementptr i8, ptr %t1247, i32 8
  store i8 48, ptr %t1256
  %t1257 = getelementptr i8, ptr %t1247, i32 9
  store i8 52, ptr %t1257
  %t1258 = alloca i32
  store i32 0, ptr %t1258
  br label %str_loop_cond226
str_loop_cond226:
  %t1259 = load i32, ptr %t1258
  %t1260 = icmp slt i32 %t1259, 38
  br i1 %t1260, label %str_loop_body227, label %str_loop_end231
str_loop_body227:
  %t1261 = icmp slt i32 %t1259, 10
  br i1 %t1261, label %str_copy228, label %str_pad229
str_copy228:
  %t1262 = getelementptr i8, ptr %t1247, i32 %t1259
  %t1263 = load i8, ptr %t1262
  %t1264 = getelementptr i8, ptr %t5, i32 %t1259
  store i8 %t1263, ptr %t1264
  br label %str_loop_inc230
str_pad229:
  %t1265 = getelementptr i8, ptr %t5, i32 %t1259
  store i8 32, ptr %t1265
  br label %str_loop_inc230
str_loop_inc230:
  %t1266 = add i32 %t1259, 1
  store i32 %t1266, ptr %t1258
  br label %str_loop_cond226
str_loop_end231:
  %t1267 = alloca i8, i32 29
  %t1268 = getelementptr i8, ptr %t1267, i32 0
  store i8 67, ptr %t1268
  %t1269 = getelementptr i8, ptr %t1267, i32 1
  store i8 79, ptr %t1269
  %t1270 = getelementptr i8, ptr %t1267, i32 2
  store i8 77, ptr %t1270
  %t1271 = getelementptr i8, ptr %t1267, i32 3
  store i8 80, ptr %t1271
  %t1272 = getelementptr i8, ptr %t1267, i32 4
  store i8 85, ptr %t1272
  %t1273 = getelementptr i8, ptr %t1267, i32 5
  store i8 84, ptr %t1273
  %t1274 = getelementptr i8, ptr %t1267, i32 6
  store i8 69, ptr %t1274
  %t1275 = getelementptr i8, ptr %t1267, i32 7
  store i8 68, ptr %t1275
  %t1276 = getelementptr i8, ptr %t1267, i32 8
  store i8 32, ptr %t1276
  %t1277 = getelementptr i8, ptr %t1267, i32 9
  store i8 86, ptr %t1277
  %t1278 = getelementptr i8, ptr %t1267, i32 10
  store i8 65, ptr %t1278
  %t1279 = getelementptr i8, ptr %t1267, i32 11
  store i8 76, ptr %t1279
  %t1280 = getelementptr i8, ptr %t1267, i32 12
  store i8 85, ptr %t1280
  %t1281 = getelementptr i8, ptr %t1267, i32 13
  store i8 69, ptr %t1281
  %t1282 = getelementptr i8, ptr %t1267, i32 14
  store i8 32, ptr %t1282
  %t1283 = getelementptr i8, ptr %t1267, i32 15
  store i8 78, ptr %t1283
  %t1284 = getelementptr i8, ptr %t1267, i32 16
  store i8 79, ptr %t1284
  %t1285 = getelementptr i8, ptr %t1267, i32 17
  store i8 84, ptr %t1285
  %t1286 = getelementptr i8, ptr %t1267, i32 18
  store i8 32, ptr %t1286
  %t1287 = getelementptr i8, ptr %t1267, i32 19
  store i8 67, ptr %t1287
  %t1288 = getelementptr i8, ptr %t1267, i32 20
  store i8 79, ptr %t1288
  %t1289 = getelementptr i8, ptr %t1267, i32 21
  store i8 78, ptr %t1289
  %t1290 = getelementptr i8, ptr %t1267, i32 22
  store i8 83, ptr %t1290
  %t1291 = getelementptr i8, ptr %t1267, i32 23
  store i8 73, ptr %t1291
  %t1292 = getelementptr i8, ptr %t1267, i32 24
  store i8 83, ptr %t1292
  %t1293 = getelementptr i8, ptr %t1267, i32 25
  store i8 84, ptr %t1293
  %t1294 = getelementptr i8, ptr %t1267, i32 26
  store i8 69, ptr %t1294
  %t1295 = getelementptr i8, ptr %t1267, i32 27
  store i8 78, ptr %t1295
  %t1296 = getelementptr i8, ptr %t1267, i32 28
  store i8 84, ptr %t1296
  %t1297 = alloca i32
  store i32 0, ptr %t1297
  br label %str_loop_cond232
str_loop_cond232:
  %t1298 = load i32, ptr %t1297
  %t1299 = icmp slt i32 %t1298, 31
  br i1 %t1299, label %str_loop_body233, label %str_loop_end237
str_loop_body233:
  %t1300 = icmp slt i32 %t1298, 29
  br i1 %t1300, label %str_copy234, label %str_pad235
str_copy234:
  %t1301 = getelementptr i8, ptr %t1267, i32 %t1298
  %t1302 = load i8, ptr %t1301
  %t1303 = getelementptr i8, ptr %t15, i32 %t1298
  store i8 %t1302, ptr %t1303
  br label %str_loop_inc236
str_pad235:
  %t1304 = getelementptr i8, ptr %t15, i32 %t1298
  store i8 32, ptr %t1304
  br label %str_loop_inc236
str_loop_inc236:
  %t1305 = add i32 %t1298, 1
  store i32 %t1305, ptr %t1297
  br label %str_loop_cond232
str_loop_end237:
  %t1306 = load i32, ptr %t26
  %t1307 = load i32, ptr %t27
  %t1308 = load i32, ptr %t27
  %t1309 = getelementptr [56 x i8], ptr @str18, i32 0, i32 0
  %t1310 = alloca i32, i32 3
  %t1311 = getelementptr i32, ptr %t1310, i32 0
  store i32 %t1308, ptr %t1311
  %t1312 = getelementptr i32, ptr %t1310, i32 1
  store i32 31, ptr %t1312
  %t1313 = getelementptr i32, ptr %t1310, i32 2
  store i32 31, ptr %t1313
  %t1314 = alloca ptr, i32 4
  %t1315 = getelementptr ptr, ptr %t1314, i32 0
  store ptr %t1311, ptr %t1315
  %t1316 = getelementptr ptr, ptr %t1314, i32 1
  store ptr %t1312, ptr %t1316
  %t1317 = getelementptr ptr, ptr %t1314, i32 2
  store ptr %t1313, ptr %t1317
  %t1318 = getelementptr ptr, ptr %t1314, i32 3
  store ptr %t15, ptr %t1318
  %t1319 = getelementptr [5 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1306, ptr %t1309, ptr %t1314, ptr %t1319, i32 4, i32 0)
  br label %bb133
bb133:
  %t1320 = alloca i8, i32 30
  %t1321 = getelementptr i8, ptr %t1320, i32 0
  store i8 87, ptr %t1321
  %t1322 = getelementptr i8, ptr %t1320, i32 1
  store i8 73, ptr %t1322
  %t1323 = getelementptr i8, ptr %t1320, i32 2
  store i8 84, ptr %t1323
  %t1324 = getelementptr i8, ptr %t1320, i32 3
  store i8 72, ptr %t1324
  %t1325 = getelementptr i8, ptr %t1320, i32 4
  store i8 32, ptr %t1325
  %t1326 = getelementptr i8, ptr %t1320, i32 5
  store i8 80, ptr %t1326
  %t1327 = getelementptr i8, ptr %t1320, i32 6
  store i8 69, ptr %t1327
  %t1328 = getelementptr i8, ptr %t1320, i32 7
  store i8 82, ptr %t1328
  %t1329 = getelementptr i8, ptr %t1320, i32 8
  store i8 77, ptr %t1329
  %t1330 = getelementptr i8, ptr %t1320, i32 9
  store i8 73, ptr %t1330
  %t1331 = getelementptr i8, ptr %t1320, i32 10
  store i8 83, ptr %t1331
  %t1332 = getelementptr i8, ptr %t1320, i32 11
  store i8 83, ptr %t1332
  %t1333 = getelementptr i8, ptr %t1320, i32 12
  store i8 73, ptr %t1333
  %t1334 = getelementptr i8, ptr %t1320, i32 13
  store i8 66, ptr %t1334
  %t1335 = getelementptr i8, ptr %t1320, i32 14
  store i8 76, ptr %t1335
  %t1336 = getelementptr i8, ptr %t1320, i32 15
  store i8 69, ptr %t1336
  %t1337 = getelementptr i8, ptr %t1320, i32 16
  store i8 32, ptr %t1337
  %t1338 = getelementptr i8, ptr %t1320, i32 17
  store i8 79, ptr %t1338
  %t1339 = getelementptr i8, ptr %t1320, i32 18
  store i8 80, ptr %t1339
  %t1340 = getelementptr i8, ptr %t1320, i32 19
  store i8 84, ptr %t1340
  %t1341 = getelementptr i8, ptr %t1320, i32 20
  store i8 73, ptr %t1341
  %t1342 = getelementptr i8, ptr %t1320, i32 21
  store i8 79, ptr %t1342
  %t1343 = getelementptr i8, ptr %t1320, i32 22
  store i8 78, ptr %t1343
  %t1344 = getelementptr i8, ptr %t1320, i32 23
  store i8 83, ptr %t1344
  %t1345 = getelementptr i8, ptr %t1320, i32 24
  store i8 32, ptr %t1345
  %t1346 = getelementptr i8, ptr %t1320, i32 25
  store i8 65, ptr %t1346
  %t1347 = getelementptr i8, ptr %t1320, i32 26
  store i8 66, ptr %t1347
  %t1348 = getelementptr i8, ptr %t1320, i32 27
  store i8 79, ptr %t1348
  %t1349 = getelementptr i8, ptr %t1320, i32 28
  store i8 86, ptr %t1349
  %t1350 = getelementptr i8, ptr %t1320, i32 29
  store i8 69, ptr %t1350
  %t1351 = alloca i32
  store i32 0, ptr %t1351
  br label %str_loop_cond238
str_loop_cond238:
  %t1352 = load i32, ptr %t1351
  %t1353 = icmp slt i32 %t1352, 31
  br i1 %t1353, label %str_loop_body239, label %str_loop_end243
str_loop_body239:
  %t1354 = icmp slt i32 %t1352, 30
  br i1 %t1354, label %str_copy240, label %str_pad241
str_copy240:
  %t1355 = getelementptr i8, ptr %t1320, i32 %t1352
  %t1356 = load i8, ptr %t1355
  %t1357 = getelementptr i8, ptr %t15, i32 %t1352
  store i8 %t1356, ptr %t1357
  br label %str_loop_inc242
str_pad241:
  %t1358 = getelementptr i8, ptr %t15, i32 %t1352
  store i8 32, ptr %t1358
  br label %str_loop_inc242
str_loop_inc242:
  %t1359 = add i32 %t1352, 1
  store i32 %t1359, ptr %t1351
  br label %str_loop_cond238
str_loop_end243:
  %t1360 = load i32, ptr %t26
  %t1361 = getelementptr [56 x i8], ptr @str20, i32 0, i32 0
  %t1362 = alloca i32, i32 2
  %t1363 = getelementptr i32, ptr %t1362, i32 0
  store i32 31, ptr %t1363
  %t1364 = getelementptr i32, ptr %t1362, i32 1
  store i32 31, ptr %t1364
  %t1365 = alloca ptr, i32 3
  %t1366 = getelementptr ptr, ptr %t1365, i32 0
  store ptr %t1363, ptr %t1366
  %t1367 = getelementptr ptr, ptr %t1365, i32 1
  store ptr %t1364, ptr %t1367
  %t1368 = getelementptr ptr, ptr %t1365, i32 2
  store ptr %t15, ptr %t1368
  %t1369 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1360, ptr %t1361, ptr %t1365, ptr %t1369, i32 3, i32 0)
  br label %bb135
bb135:
  %t1370 = load i32, ptr %t26
  %t1371 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t1372 = alloca i32, i32 2
  %t1373 = getelementptr i32, ptr %t1372, i32 0
  store i32 21, ptr %t1373
  %t1374 = getelementptr i32, ptr %t1372, i32 1
  store i32 10, ptr %t1374
  %t1375 = alloca ptr, i32 3
  %t1376 = getelementptr ptr, ptr %t1375, i32 0
  store ptr %t1373, ptr %t1376
  %t1377 = getelementptr ptr, ptr %t1375, i32 1
  store ptr %t1374, ptr %t1377
  %t1378 = getelementptr ptr, ptr %t1375, i32 2
  store ptr %t3, ptr %t1378
  %t1379 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1370, ptr %t1371, ptr %t1375, ptr %t1379, i32 3, i32 0)
  br label %bb136
bb136:
  %t1380 = load i32, ptr %t26
  %t1381 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t1382 = alloca i32, i32 2
  %t1383 = getelementptr i32, ptr %t1382, i32 0
  store i32 21, ptr %t1383
  %t1384 = getelementptr i32, ptr %t1382, i32 1
  store i32 21, ptr %t1384
  %t1385 = alloca ptr, i32 3
  %t1386 = getelementptr ptr, ptr %t1385, i32 0
  store ptr %t1383, ptr %t1386
  %t1387 = getelementptr ptr, ptr %t1385, i32 1
  store ptr %t1384, ptr %t1387
  %t1388 = getelementptr ptr, ptr %t1385, i32 2
  store ptr %t5, ptr %t1388
  %t1389 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1380, ptr %t1381, ptr %t1385, ptr %t1389, i32 3, i32 0)
  br label %L51
L51:
  br label %bb138
bb138:
  store i32 6, ptr %t27
  %t1390 = alloca i8, i32 10
  %t1391 = getelementptr i8, ptr %t1390, i32 0
  store i8 88, ptr %t1391
  %t1392 = getelementptr i8, ptr %t1390, i32 1
  store i8 88, ptr %t1392
  %t1393 = getelementptr i8, ptr %t1390, i32 2
  store i8 88, ptr %t1393
  %t1394 = getelementptr i8, ptr %t1390, i32 3
  store i8 88, ptr %t1394
  %t1395 = getelementptr i8, ptr %t1390, i32 4
  store i8 88, ptr %t1395
  %t1396 = getelementptr i8, ptr %t1390, i32 5
  store i8 88, ptr %t1396
  %t1397 = getelementptr i8, ptr %t1390, i32 6
  store i8 88, ptr %t1397
  %t1398 = getelementptr i8, ptr %t1390, i32 7
  store i8 88, ptr %t1398
  %t1399 = getelementptr i8, ptr %t1390, i32 8
  store i8 88, ptr %t1399
  %t1400 = getelementptr i8, ptr %t1390, i32 9
  store i8 88, ptr %t1400
  %t1401 = alloca i32
  store i32 0, ptr %t1401
  br label %str_loop_cond244
str_loop_cond244:
  %t1402 = load i32, ptr %t1401
  %t1403 = icmp slt i32 %t1402, 10
  br i1 %t1403, label %str_loop_body245, label %str_loop_end249
str_loop_body245:
  %t1404 = icmp slt i32 %t1402, 10
  br i1 %t1404, label %str_copy246, label %str_pad247
str_copy246:
  %t1405 = getelementptr i8, ptr %t1390, i32 %t1402
  %t1406 = load i8, ptr %t1405
  %t1407 = getelementptr i8, ptr %t3, i32 %t1402
  store i8 %t1406, ptr %t1407
  br label %str_loop_inc248
str_pad247:
  %t1408 = getelementptr i8, ptr %t3, i32 %t1402
  store i8 32, ptr %t1408
  br label %str_loop_inc248
str_loop_inc248:
  %t1409 = add i32 %t1402, 1
  store i32 %t1409, ptr %t1401
  br label %str_loop_cond244
str_loop_end249:
  %t1410 = load float, ptr %t31
  %t1411 = fpext float %t1410 to double
  %t1412 = call ptr @col6forge_fmt_e(i32 8, i32 4, i32 1, i32 0, i32 0, double %t1411)
  %t1413 = getelementptr [7 x i8], ptr @str28, i32 0, i32 0
  %t1414 = alloca ptr, i32 1
  %t1415 = getelementptr ptr, ptr %t1414, i32 0
  store ptr %t1412, ptr %t1415
  %t1416 = getelementptr [2 x i8], ptr @str25, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t1413, ptr %t1414, ptr %t1416, i32 1)
  br label %L39107
L39107:
  br label %bb142
bb142:
  store i32 0, ptr %t29
  %t1417 = sext i32 1 to i64
  %t1418 = sub i64 %t1417, 1
  %t1419 = mul i64 %t1418, 1
  %t1420 = add i64 0, %t1419
  %t1421 = mul i64 %t1420, 38
  %t1422 = getelementptr i8, ptr %t6, i64 %t1421
  %t1423 = alloca i8, i32 10
  %t1424 = getelementptr i8, ptr %t1423, i32 0
  store i8 32, ptr %t1424
  %t1425 = getelementptr i8, ptr %t1423, i32 1
  store i8 46, ptr %t1425
  %t1426 = getelementptr i8, ptr %t1423, i32 2
  store i8 50, ptr %t1426
  %t1427 = getelementptr i8, ptr %t1423, i32 3
  store i8 51, ptr %t1427
  %t1428 = getelementptr i8, ptr %t1423, i32 4
  store i8 52, ptr %t1428
  %t1429 = getelementptr i8, ptr %t1423, i32 5
  store i8 53, ptr %t1429
  %t1430 = getelementptr i8, ptr %t1423, i32 6
  store i8 69, ptr %t1430
  %t1431 = getelementptr i8, ptr %t1423, i32 7
  store i8 43, ptr %t1431
  %t1432 = getelementptr i8, ptr %t1423, i32 8
  store i8 52, ptr %t1432
  %t1433 = getelementptr i8, ptr %t1423, i32 9
  store i8 32, ptr %t1433
  %t1434 = alloca i32
  store i32 0, ptr %t1434
  br label %str_loop_cond250
str_loop_cond250:
  %t1435 = load i32, ptr %t1434
  %t1436 = icmp slt i32 %t1435, 38
  br i1 %t1436, label %str_loop_body251, label %str_loop_end255
str_loop_body251:
  %t1437 = icmp slt i32 %t1435, 10
  br i1 %t1437, label %str_copy252, label %str_pad253
str_copy252:
  %t1438 = getelementptr i8, ptr %t1423, i32 %t1435
  %t1439 = load i8, ptr %t1438
  %t1440 = getelementptr i8, ptr %t1422, i32 %t1435
  store i8 %t1439, ptr %t1440
  br label %str_loop_inc254
str_pad253:
  %t1441 = getelementptr i8, ptr %t1422, i32 %t1435
  store i8 32, ptr %t1441
  br label %str_loop_inc254
str_loop_inc254:
  %t1442 = add i32 %t1435, 1
  store i32 %t1442, ptr %t1434
  br label %str_loop_cond250
str_loop_end255:
  %t1443 = sext i32 2 to i64
  %t1444 = sub i64 %t1443, 1
  %t1445 = mul i64 %t1444, 1
  %t1446 = add i64 0, %t1445
  %t1447 = mul i64 %t1446, 38
  %t1448 = getelementptr i8, ptr %t6, i64 %t1447
  %t1449 = alloca i8, i32 10
  %t1450 = getelementptr i8, ptr %t1449, i32 0
  store i8 32, ptr %t1450
  %t1451 = getelementptr i8, ptr %t1449, i32 1
  store i8 46, ptr %t1451
  %t1452 = getelementptr i8, ptr %t1449, i32 2
  store i8 50, ptr %t1452
  %t1453 = getelementptr i8, ptr %t1449, i32 3
  store i8 51, ptr %t1453
  %t1454 = getelementptr i8, ptr %t1449, i32 4
  store i8 52, ptr %t1454
  %t1455 = getelementptr i8, ptr %t1449, i32 5
  store i8 53, ptr %t1455
  %t1456 = getelementptr i8, ptr %t1449, i32 6
  store i8 43, ptr %t1456
  %t1457 = getelementptr i8, ptr %t1449, i32 7
  store i8 48, ptr %t1457
  %t1458 = getelementptr i8, ptr %t1449, i32 8
  store i8 52, ptr %t1458
  %t1459 = getelementptr i8, ptr %t1449, i32 9
  store i8 32, ptr %t1459
  %t1460 = alloca i32
  store i32 0, ptr %t1460
  br label %str_loop_cond256
str_loop_cond256:
  %t1461 = load i32, ptr %t1460
  %t1462 = icmp slt i32 %t1461, 38
  br i1 %t1462, label %str_loop_body257, label %str_loop_end261
str_loop_body257:
  %t1463 = icmp slt i32 %t1461, 10
  br i1 %t1463, label %str_copy258, label %str_pad259
str_copy258:
  %t1464 = getelementptr i8, ptr %t1449, i32 %t1461
  %t1465 = load i8, ptr %t1464
  %t1466 = getelementptr i8, ptr %t1448, i32 %t1461
  store i8 %t1465, ptr %t1466
  br label %str_loop_inc260
str_pad259:
  %t1467 = getelementptr i8, ptr %t1448, i32 %t1461
  store i8 32, ptr %t1467
  br label %str_loop_inc260
str_loop_inc260:
  %t1468 = add i32 %t1461, 1
  store i32 %t1468, ptr %t1460
  br label %str_loop_cond256
str_loop_end261:
  br label %do_prelude262
do_prelude262:
  store i32 1, ptr %t30
  %t1469 = icmp sle i32 1, 2
  %t1470 = icmp ne i32 1, 0
  br i1 %t1470, label %do_trip_range265, label %do_trip_zero_step266
do_trip_zero_step266:
  %t1471 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1471, i32 244, i32 7)
  %t1472 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1472)
  call void @llvm.trap()
  unreachable
do_trip_range265:
  br i1 %t1469, label %do_trip_calc263, label %do_trip_empty264
do_trip_calc263:
  %t1473 = sub i32 2, 1
  %t1474 = add i32 %t1473, 1
  %t1475 = sdiv i32 %t1474, 1
  %t1476 = sext i32 %t1475 to i64
  br label %do_trip_done267
do_trip_empty264:
  br label %do_trip_done267
do_trip_done267:
  %t1477 = phi i64 [ %t1476, %do_trip_calc263 ], [ 0, %do_trip_empty264 ]
  br label %do_test268
do_test268:
  %t1478 = phi i64 [ 0, %do_trip_done267 ], [ %t1479, %do_inc269 ]
  %t1480 = icmp slt i64 %t1478, %t1477
  br i1 %t1480, label %bb146, label %bb149
bb146:
  %t1481 = load i32, ptr %t30
  %t1482 = sext i32 %t1481 to i64
  %t1483 = sub i64 %t1482, 1
  %t1484 = mul i64 %t1483, 1
  %t1485 = add i64 0, %t1484
  %t1486 = mul i64 %t1485, 38
  %t1487 = getelementptr i8, ptr %t6, i64 %t1486
  %t1488 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t1487, i32 38)
  %t1489 = icmp eq i32 %t1488, 0
  br i1 %t1489, label %if_then270, label %bb147
if_then270:
  store i32 1, ptr %t29
  br label %bb147
bb147:
  %t1490 = load i32, ptr %t29
  %t1491 = sub i32 %t1490, 1
  %t1492 = icmp slt i32 %t1491, 0
  br i1 %t1492, label %L40061, label %arith_if_zero271
arith_if_zero271:
  %t1493 = icmp eq i32 %t1491, 0
  br i1 %t1493, label %L10060, label %L40061
L40061:
  br label %do_inc269
do_inc269:
  %t1494 = load i32, ptr %t30
  %t1495 = add i32 %t1494, 1
  store i32 %t1495, ptr %t30
  %t1479 = add i64 %t1478, 1
  br label %do_test268
bb149:
  br label %L20060
L10060:
  %t1496 = load i32, ptr %t17
  %t1497 = add i32 %t1496, 1
  store i32 %t1497, ptr %t17
  br label %bb151
bb151:
  %t1498 = load i32, ptr %t26
  %t1499 = load i32, ptr %t27
  %t1500 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t1501 = alloca i32, i32 1
  %t1502 = getelementptr i32, ptr %t1501, i32 0
  store i32 %t1499, ptr %t1502
  %t1503 = alloca ptr, i32 1
  %t1504 = getelementptr ptr, ptr %t1503, i32 0
  store ptr %t1502, ptr %t1504
  %t1505 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1498, ptr %t1500, ptr %t1503, ptr %t1505, i32 1, i32 0)
  br label %bb152
bb152:
  br label %L61
L20060:
  %t1506 = load i32, ptr %t18
  %t1507 = add i32 %t1506, 1
  store i32 %t1507, ptr %t18
  br label %bb154
bb154:
  %t1508 = alloca i8, i32 10
  %t1509 = getelementptr i8, ptr %t1508, i32 0
  store i8 32, ptr %t1509
  %t1510 = getelementptr i8, ptr %t1508, i32 1
  store i8 46, ptr %t1510
  %t1511 = getelementptr i8, ptr %t1508, i32 2
  store i8 50, ptr %t1511
  %t1512 = getelementptr i8, ptr %t1508, i32 3
  store i8 51, ptr %t1512
  %t1513 = getelementptr i8, ptr %t1508, i32 4
  store i8 52, ptr %t1513
  %t1514 = getelementptr i8, ptr %t1508, i32 5
  store i8 53, ptr %t1514
  %t1515 = getelementptr i8, ptr %t1508, i32 6
  store i8 69, ptr %t1515
  %t1516 = getelementptr i8, ptr %t1508, i32 7
  store i8 43, ptr %t1516
  %t1517 = getelementptr i8, ptr %t1508, i32 8
  store i8 52, ptr %t1517
  %t1518 = getelementptr i8, ptr %t1508, i32 9
  store i8 32, ptr %t1518
  %t1519 = alloca i32
  store i32 0, ptr %t1519
  br label %str_loop_cond272
str_loop_cond272:
  %t1520 = load i32, ptr %t1519
  %t1521 = icmp slt i32 %t1520, 38
  br i1 %t1521, label %str_loop_body273, label %str_loop_end277
str_loop_body273:
  %t1522 = icmp slt i32 %t1520, 10
  br i1 %t1522, label %str_copy274, label %str_pad275
str_copy274:
  %t1523 = getelementptr i8, ptr %t1508, i32 %t1520
  %t1524 = load i8, ptr %t1523
  %t1525 = getelementptr i8, ptr %t5, i32 %t1520
  store i8 %t1524, ptr %t1525
  br label %str_loop_inc276
str_pad275:
  %t1526 = getelementptr i8, ptr %t5, i32 %t1520
  store i8 32, ptr %t1526
  br label %str_loop_inc276
str_loop_inc276:
  %t1527 = add i32 %t1520, 1
  store i32 %t1527, ptr %t1519
  br label %str_loop_cond272
str_loop_end277:
  %t1528 = alloca i8, i32 29
  %t1529 = getelementptr i8, ptr %t1528, i32 0
  store i8 67, ptr %t1529
  %t1530 = getelementptr i8, ptr %t1528, i32 1
  store i8 79, ptr %t1530
  %t1531 = getelementptr i8, ptr %t1528, i32 2
  store i8 77, ptr %t1531
  %t1532 = getelementptr i8, ptr %t1528, i32 3
  store i8 80, ptr %t1532
  %t1533 = getelementptr i8, ptr %t1528, i32 4
  store i8 85, ptr %t1533
  %t1534 = getelementptr i8, ptr %t1528, i32 5
  store i8 84, ptr %t1534
  %t1535 = getelementptr i8, ptr %t1528, i32 6
  store i8 69, ptr %t1535
  %t1536 = getelementptr i8, ptr %t1528, i32 7
  store i8 68, ptr %t1536
  %t1537 = getelementptr i8, ptr %t1528, i32 8
  store i8 32, ptr %t1537
  %t1538 = getelementptr i8, ptr %t1528, i32 9
  store i8 86, ptr %t1538
  %t1539 = getelementptr i8, ptr %t1528, i32 10
  store i8 65, ptr %t1539
  %t1540 = getelementptr i8, ptr %t1528, i32 11
  store i8 76, ptr %t1540
  %t1541 = getelementptr i8, ptr %t1528, i32 12
  store i8 85, ptr %t1541
  %t1542 = getelementptr i8, ptr %t1528, i32 13
  store i8 69, ptr %t1542
  %t1543 = getelementptr i8, ptr %t1528, i32 14
  store i8 32, ptr %t1543
  %t1544 = getelementptr i8, ptr %t1528, i32 15
  store i8 78, ptr %t1544
  %t1545 = getelementptr i8, ptr %t1528, i32 16
  store i8 79, ptr %t1545
  %t1546 = getelementptr i8, ptr %t1528, i32 17
  store i8 84, ptr %t1546
  %t1547 = getelementptr i8, ptr %t1528, i32 18
  store i8 32, ptr %t1547
  %t1548 = getelementptr i8, ptr %t1528, i32 19
  store i8 67, ptr %t1548
  %t1549 = getelementptr i8, ptr %t1528, i32 20
  store i8 79, ptr %t1549
  %t1550 = getelementptr i8, ptr %t1528, i32 21
  store i8 78, ptr %t1550
  %t1551 = getelementptr i8, ptr %t1528, i32 22
  store i8 83, ptr %t1551
  %t1552 = getelementptr i8, ptr %t1528, i32 23
  store i8 73, ptr %t1552
  %t1553 = getelementptr i8, ptr %t1528, i32 24
  store i8 83, ptr %t1553
  %t1554 = getelementptr i8, ptr %t1528, i32 25
  store i8 84, ptr %t1554
  %t1555 = getelementptr i8, ptr %t1528, i32 26
  store i8 69, ptr %t1555
  %t1556 = getelementptr i8, ptr %t1528, i32 27
  store i8 78, ptr %t1556
  %t1557 = getelementptr i8, ptr %t1528, i32 28
  store i8 84, ptr %t1557
  %t1558 = alloca i32
  store i32 0, ptr %t1558
  br label %str_loop_cond278
str_loop_cond278:
  %t1559 = load i32, ptr %t1558
  %t1560 = icmp slt i32 %t1559, 31
  br i1 %t1560, label %str_loop_body279, label %str_loop_end283
str_loop_body279:
  %t1561 = icmp slt i32 %t1559, 29
  br i1 %t1561, label %str_copy280, label %str_pad281
str_copy280:
  %t1562 = getelementptr i8, ptr %t1528, i32 %t1559
  %t1563 = load i8, ptr %t1562
  %t1564 = getelementptr i8, ptr %t15, i32 %t1559
  store i8 %t1563, ptr %t1564
  br label %str_loop_inc282
str_pad281:
  %t1565 = getelementptr i8, ptr %t15, i32 %t1559
  store i8 32, ptr %t1565
  br label %str_loop_inc282
str_loop_inc282:
  %t1566 = add i32 %t1559, 1
  store i32 %t1566, ptr %t1558
  br label %str_loop_cond278
str_loop_end283:
  %t1567 = load i32, ptr %t26
  %t1568 = load i32, ptr %t27
  %t1569 = load i32, ptr %t27
  %t1570 = getelementptr [56 x i8], ptr @str18, i32 0, i32 0
  %t1571 = alloca i32, i32 3
  %t1572 = getelementptr i32, ptr %t1571, i32 0
  store i32 %t1569, ptr %t1572
  %t1573 = getelementptr i32, ptr %t1571, i32 1
  store i32 31, ptr %t1573
  %t1574 = getelementptr i32, ptr %t1571, i32 2
  store i32 31, ptr %t1574
  %t1575 = alloca ptr, i32 4
  %t1576 = getelementptr ptr, ptr %t1575, i32 0
  store ptr %t1572, ptr %t1576
  %t1577 = getelementptr ptr, ptr %t1575, i32 1
  store ptr %t1573, ptr %t1577
  %t1578 = getelementptr ptr, ptr %t1575, i32 2
  store ptr %t1574, ptr %t1578
  %t1579 = getelementptr ptr, ptr %t1575, i32 3
  store ptr %t15, ptr %t1579
  %t1580 = getelementptr [5 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1567, ptr %t1570, ptr %t1575, ptr %t1580, i32 4, i32 0)
  br label %bb157
bb157:
  %t1581 = alloca i8, i32 30
  %t1582 = getelementptr i8, ptr %t1581, i32 0
  store i8 87, ptr %t1582
  %t1583 = getelementptr i8, ptr %t1581, i32 1
  store i8 73, ptr %t1583
  %t1584 = getelementptr i8, ptr %t1581, i32 2
  store i8 84, ptr %t1584
  %t1585 = getelementptr i8, ptr %t1581, i32 3
  store i8 72, ptr %t1585
  %t1586 = getelementptr i8, ptr %t1581, i32 4
  store i8 32, ptr %t1586
  %t1587 = getelementptr i8, ptr %t1581, i32 5
  store i8 80, ptr %t1587
  %t1588 = getelementptr i8, ptr %t1581, i32 6
  store i8 69, ptr %t1588
  %t1589 = getelementptr i8, ptr %t1581, i32 7
  store i8 82, ptr %t1589
  %t1590 = getelementptr i8, ptr %t1581, i32 8
  store i8 77, ptr %t1590
  %t1591 = getelementptr i8, ptr %t1581, i32 9
  store i8 73, ptr %t1591
  %t1592 = getelementptr i8, ptr %t1581, i32 10
  store i8 83, ptr %t1592
  %t1593 = getelementptr i8, ptr %t1581, i32 11
  store i8 83, ptr %t1593
  %t1594 = getelementptr i8, ptr %t1581, i32 12
  store i8 73, ptr %t1594
  %t1595 = getelementptr i8, ptr %t1581, i32 13
  store i8 66, ptr %t1595
  %t1596 = getelementptr i8, ptr %t1581, i32 14
  store i8 76, ptr %t1596
  %t1597 = getelementptr i8, ptr %t1581, i32 15
  store i8 69, ptr %t1597
  %t1598 = getelementptr i8, ptr %t1581, i32 16
  store i8 32, ptr %t1598
  %t1599 = getelementptr i8, ptr %t1581, i32 17
  store i8 79, ptr %t1599
  %t1600 = getelementptr i8, ptr %t1581, i32 18
  store i8 80, ptr %t1600
  %t1601 = getelementptr i8, ptr %t1581, i32 19
  store i8 84, ptr %t1601
  %t1602 = getelementptr i8, ptr %t1581, i32 20
  store i8 73, ptr %t1602
  %t1603 = getelementptr i8, ptr %t1581, i32 21
  store i8 79, ptr %t1603
  %t1604 = getelementptr i8, ptr %t1581, i32 22
  store i8 78, ptr %t1604
  %t1605 = getelementptr i8, ptr %t1581, i32 23
  store i8 83, ptr %t1605
  %t1606 = getelementptr i8, ptr %t1581, i32 24
  store i8 32, ptr %t1606
  %t1607 = getelementptr i8, ptr %t1581, i32 25
  store i8 65, ptr %t1607
  %t1608 = getelementptr i8, ptr %t1581, i32 26
  store i8 66, ptr %t1608
  %t1609 = getelementptr i8, ptr %t1581, i32 27
  store i8 79, ptr %t1609
  %t1610 = getelementptr i8, ptr %t1581, i32 28
  store i8 86, ptr %t1610
  %t1611 = getelementptr i8, ptr %t1581, i32 29
  store i8 69, ptr %t1611
  %t1612 = alloca i32
  store i32 0, ptr %t1612
  br label %str_loop_cond284
str_loop_cond284:
  %t1613 = load i32, ptr %t1612
  %t1614 = icmp slt i32 %t1613, 31
  br i1 %t1614, label %str_loop_body285, label %str_loop_end289
str_loop_body285:
  %t1615 = icmp slt i32 %t1613, 30
  br i1 %t1615, label %str_copy286, label %str_pad287
str_copy286:
  %t1616 = getelementptr i8, ptr %t1581, i32 %t1613
  %t1617 = load i8, ptr %t1616
  %t1618 = getelementptr i8, ptr %t15, i32 %t1613
  store i8 %t1617, ptr %t1618
  br label %str_loop_inc288
str_pad287:
  %t1619 = getelementptr i8, ptr %t15, i32 %t1613
  store i8 32, ptr %t1619
  br label %str_loop_inc288
str_loop_inc288:
  %t1620 = add i32 %t1613, 1
  store i32 %t1620, ptr %t1612
  br label %str_loop_cond284
str_loop_end289:
  %t1621 = load i32, ptr %t26
  %t1622 = getelementptr [56 x i8], ptr @str20, i32 0, i32 0
  %t1623 = alloca i32, i32 2
  %t1624 = getelementptr i32, ptr %t1623, i32 0
  store i32 31, ptr %t1624
  %t1625 = getelementptr i32, ptr %t1623, i32 1
  store i32 31, ptr %t1625
  %t1626 = alloca ptr, i32 3
  %t1627 = getelementptr ptr, ptr %t1626, i32 0
  store ptr %t1624, ptr %t1627
  %t1628 = getelementptr ptr, ptr %t1626, i32 1
  store ptr %t1625, ptr %t1628
  %t1629 = getelementptr ptr, ptr %t1626, i32 2
  store ptr %t15, ptr %t1629
  %t1630 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1621, ptr %t1622, ptr %t1626, ptr %t1630, i32 3, i32 0)
  br label %bb159
bb159:
  %t1631 = load i32, ptr %t26
  %t1632 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t1633 = alloca i32, i32 2
  %t1634 = getelementptr i32, ptr %t1633, i32 0
  store i32 21, ptr %t1634
  %t1635 = getelementptr i32, ptr %t1633, i32 1
  store i32 10, ptr %t1635
  %t1636 = alloca ptr, i32 3
  %t1637 = getelementptr ptr, ptr %t1636, i32 0
  store ptr %t1634, ptr %t1637
  %t1638 = getelementptr ptr, ptr %t1636, i32 1
  store ptr %t1635, ptr %t1638
  %t1639 = getelementptr ptr, ptr %t1636, i32 2
  store ptr %t3, ptr %t1639
  %t1640 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1631, ptr %t1632, ptr %t1636, ptr %t1640, i32 3, i32 0)
  br label %bb160
bb160:
  %t1641 = load i32, ptr %t26
  %t1642 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t1643 = alloca i32, i32 2
  %t1644 = getelementptr i32, ptr %t1643, i32 0
  store i32 21, ptr %t1644
  %t1645 = getelementptr i32, ptr %t1643, i32 1
  store i32 21, ptr %t1645
  %t1646 = alloca ptr, i32 3
  %t1647 = getelementptr ptr, ptr %t1646, i32 0
  store ptr %t1644, ptr %t1647
  %t1648 = getelementptr ptr, ptr %t1646, i32 1
  store ptr %t1645, ptr %t1648
  %t1649 = getelementptr ptr, ptr %t1646, i32 2
  store ptr %t5, ptr %t1649
  %t1650 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1641, ptr %t1642, ptr %t1646, ptr %t1650, i32 3, i32 0)
  br label %L61
L61:
  br label %bb162
bb162:
  store i32 7, ptr %t27
  %t1651 = alloca i8, i32 10
  %t1652 = getelementptr i8, ptr %t1651, i32 0
  store i8 88, ptr %t1652
  %t1653 = getelementptr i8, ptr %t1651, i32 1
  store i8 88, ptr %t1653
  %t1654 = getelementptr i8, ptr %t1651, i32 2
  store i8 88, ptr %t1654
  %t1655 = getelementptr i8, ptr %t1651, i32 3
  store i8 88, ptr %t1655
  %t1656 = getelementptr i8, ptr %t1651, i32 4
  store i8 88, ptr %t1656
  %t1657 = getelementptr i8, ptr %t1651, i32 5
  store i8 88, ptr %t1657
  %t1658 = getelementptr i8, ptr %t1651, i32 6
  store i8 88, ptr %t1658
  %t1659 = getelementptr i8, ptr %t1651, i32 7
  store i8 88, ptr %t1659
  %t1660 = getelementptr i8, ptr %t1651, i32 8
  store i8 88, ptr %t1660
  %t1661 = getelementptr i8, ptr %t1651, i32 9
  store i8 88, ptr %t1661
  %t1662 = alloca i32
  store i32 0, ptr %t1662
  br label %str_loop_cond290
str_loop_cond290:
  %t1663 = load i32, ptr %t1662
  %t1664 = icmp slt i32 %t1663, 10
  br i1 %t1664, label %str_loop_body291, label %str_loop_end295
str_loop_body291:
  %t1665 = icmp slt i32 %t1663, 10
  br i1 %t1665, label %str_copy292, label %str_pad293
str_copy292:
  %t1666 = getelementptr i8, ptr %t1651, i32 %t1663
  %t1667 = load i8, ptr %t1666
  %t1668 = getelementptr i8, ptr %t3, i32 %t1663
  store i8 %t1667, ptr %t1668
  br label %str_loop_inc294
str_pad293:
  %t1669 = getelementptr i8, ptr %t3, i32 %t1663
  store i8 32, ptr %t1669
  br label %str_loop_inc294
str_loop_inc294:
  %t1670 = add i32 %t1663, 1
  store i32 %t1670, ptr %t1662
  br label %str_loop_cond290
str_loop_end295:
  %t1671 = zext i1 1 to i32
  store i32 %t1671, ptr %t0
  %t1672 = load i32, ptr %t0
  %t1673 = trunc i32 %t1672 to i1
  %t1674 = select i1 %t1673, i32 84, i32 70
  %t1675 = getelementptr [4 x i8], ptr @str29, i32 0, i32 0
  %t1676 = alloca i32, i32 1
  %t1677 = getelementptr i32, ptr %t1676, i32 0
  store i32 %t1674, ptr %t1677
  %t1678 = alloca ptr, i32 1
  %t1679 = getelementptr ptr, ptr %t1678, i32 0
  store ptr %t1677, ptr %t1679
  %t1680 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t1675, ptr %t1678, ptr %t1680, i32 1)
  br label %L39108
L39108:
  br label %bb167
bb167:
  store i32 0, ptr %t29
  %t1681 = alloca i8, i32 10
  %t1682 = getelementptr i8, ptr %t1681, i32 0
  store i8 32, ptr %t1682
  %t1683 = getelementptr i8, ptr %t1681, i32 1
  store i8 32, ptr %t1683
  %t1684 = getelementptr i8, ptr %t1681, i32 2
  store i8 32, ptr %t1684
  %t1685 = getelementptr i8, ptr %t1681, i32 3
  store i8 32, ptr %t1685
  %t1686 = getelementptr i8, ptr %t1681, i32 4
  store i8 32, ptr %t1686
  %t1687 = getelementptr i8, ptr %t1681, i32 5
  store i8 84, ptr %t1687
  %t1688 = getelementptr i8, ptr %t1681, i32 6
  store i8 32, ptr %t1688
  %t1689 = getelementptr i8, ptr %t1681, i32 7
  store i8 32, ptr %t1689
  %t1690 = getelementptr i8, ptr %t1681, i32 8
  store i8 32, ptr %t1690
  %t1691 = getelementptr i8, ptr %t1681, i32 9
  store i8 32, ptr %t1691
  %t1692 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t1681, i32 10)
  %t1693 = icmp eq i32 %t1692, 0
  br i1 %t1693, label %if_then296, label %bb169
if_then296:
  store i32 1, ptr %t29
  br label %bb169
bb169:
  %t1694 = load i32, ptr %t29
  %t1695 = sub i32 %t1694, 1
  %t1696 = icmp slt i32 %t1695, 0
  br i1 %t1696, label %L20070, label %arith_if_zero297
arith_if_zero297:
  %t1697 = icmp eq i32 %t1695, 0
  br i1 %t1697, label %L10070, label %L20070
L10070:
  %t1698 = load i32, ptr %t17
  %t1699 = add i32 %t1698, 1
  store i32 %t1699, ptr %t17
  br label %bb171
bb171:
  %t1700 = load i32, ptr %t26
  %t1701 = load i32, ptr %t27
  %t1702 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t1703 = alloca i32, i32 1
  %t1704 = getelementptr i32, ptr %t1703, i32 0
  store i32 %t1701, ptr %t1704
  %t1705 = alloca ptr, i32 1
  %t1706 = getelementptr ptr, ptr %t1705, i32 0
  store ptr %t1704, ptr %t1706
  %t1707 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1700, ptr %t1702, ptr %t1705, ptr %t1707, i32 1, i32 0)
  br label %bb172
bb172:
  br label %L71
L20070:
  %t1708 = load i32, ptr %t18
  %t1709 = add i32 %t1708, 1
  store i32 %t1709, ptr %t18
  br label %bb174
bb174:
  %t1710 = alloca i8, i32 10
  %t1711 = getelementptr i8, ptr %t1710, i32 0
  store i8 32, ptr %t1711
  %t1712 = getelementptr i8, ptr %t1710, i32 1
  store i8 32, ptr %t1712
  %t1713 = getelementptr i8, ptr %t1710, i32 2
  store i8 32, ptr %t1713
  %t1714 = getelementptr i8, ptr %t1710, i32 3
  store i8 32, ptr %t1714
  %t1715 = getelementptr i8, ptr %t1710, i32 4
  store i8 32, ptr %t1715
  %t1716 = getelementptr i8, ptr %t1710, i32 5
  store i8 84, ptr %t1716
  %t1717 = getelementptr i8, ptr %t1710, i32 6
  store i8 32, ptr %t1717
  %t1718 = getelementptr i8, ptr %t1710, i32 7
  store i8 32, ptr %t1718
  %t1719 = getelementptr i8, ptr %t1710, i32 8
  store i8 32, ptr %t1719
  %t1720 = getelementptr i8, ptr %t1710, i32 9
  store i8 32, ptr %t1720
  %t1721 = alloca i32
  store i32 0, ptr %t1721
  br label %str_loop_cond298
str_loop_cond298:
  %t1722 = load i32, ptr %t1721
  %t1723 = icmp slt i32 %t1722, 38
  br i1 %t1723, label %str_loop_body299, label %str_loop_end303
str_loop_body299:
  %t1724 = icmp slt i32 %t1722, 10
  br i1 %t1724, label %str_copy300, label %str_pad301
str_copy300:
  %t1725 = getelementptr i8, ptr %t1710, i32 %t1722
  %t1726 = load i8, ptr %t1725
  %t1727 = getelementptr i8, ptr %t5, i32 %t1722
  store i8 %t1726, ptr %t1727
  br label %str_loop_inc302
str_pad301:
  %t1728 = getelementptr i8, ptr %t5, i32 %t1722
  store i8 32, ptr %t1728
  br label %str_loop_inc302
str_loop_inc302:
  %t1729 = add i32 %t1722, 1
  store i32 %t1729, ptr %t1721
  br label %str_loop_cond298
str_loop_end303:
  %t1730 = load i32, ptr %t26
  %t1731 = load i32, ptr %t27
  %t1732 = getelementptr [85 x i8], ptr @str26, i32 0, i32 0
  %t1733 = alloca i32, i32 5
  %t1734 = getelementptr i32, ptr %t1733, i32 0
  store i32 %t1731, ptr %t1734
  %t1735 = getelementptr i32, ptr %t1733, i32 1
  store i32 21, ptr %t1735
  %t1736 = getelementptr i32, ptr %t1733, i32 2
  store i32 10, ptr %t1736
  %t1737 = getelementptr i32, ptr %t1733, i32 3
  store i32 21, ptr %t1737
  %t1738 = getelementptr i32, ptr %t1733, i32 4
  store i32 21, ptr %t1738
  %t1739 = alloca ptr, i32 7
  %t1740 = getelementptr ptr, ptr %t1739, i32 0
  store ptr %t1734, ptr %t1740
  %t1741 = getelementptr ptr, ptr %t1739, i32 1
  store ptr %t1735, ptr %t1741
  %t1742 = getelementptr ptr, ptr %t1739, i32 2
  store ptr %t1736, ptr %t1742
  %t1743 = getelementptr ptr, ptr %t1739, i32 3
  store ptr %t3, ptr %t1743
  %t1744 = getelementptr ptr, ptr %t1739, i32 4
  store ptr %t1737, ptr %t1744
  %t1745 = getelementptr ptr, ptr %t1739, i32 5
  store ptr %t1738, ptr %t1745
  %t1746 = getelementptr ptr, ptr %t1739, i32 6
  store ptr %t5, ptr %t1746
  %t1747 = getelementptr [8 x i8], ptr @str27, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1730, ptr %t1732, ptr %t1739, ptr %t1747, i32 7, i32 0)
  br label %L71
L71:
  br label %bb177
bb177:
  store i32 8, ptr %t27
  %t1748 = alloca i8, i32 10
  %t1749 = getelementptr i8, ptr %t1748, i32 0
  store i8 88, ptr %t1749
  %t1750 = getelementptr i8, ptr %t1748, i32 1
  store i8 88, ptr %t1750
  %t1751 = getelementptr i8, ptr %t1748, i32 2
  store i8 88, ptr %t1751
  %t1752 = getelementptr i8, ptr %t1748, i32 3
  store i8 88, ptr %t1752
  %t1753 = getelementptr i8, ptr %t1748, i32 4
  store i8 88, ptr %t1753
  %t1754 = getelementptr i8, ptr %t1748, i32 5
  store i8 88, ptr %t1754
  %t1755 = getelementptr i8, ptr %t1748, i32 6
  store i8 88, ptr %t1755
  %t1756 = getelementptr i8, ptr %t1748, i32 7
  store i8 88, ptr %t1756
  %t1757 = getelementptr i8, ptr %t1748, i32 8
  store i8 88, ptr %t1757
  %t1758 = getelementptr i8, ptr %t1748, i32 9
  store i8 88, ptr %t1758
  %t1759 = alloca i32
  store i32 0, ptr %t1759
  br label %str_loop_cond304
str_loop_cond304:
  %t1760 = load i32, ptr %t1759
  %t1761 = icmp slt i32 %t1760, 10
  br i1 %t1761, label %str_loop_body305, label %str_loop_end309
str_loop_body305:
  %t1762 = icmp slt i32 %t1760, 10
  br i1 %t1762, label %str_copy306, label %str_pad307
str_copy306:
  %t1763 = getelementptr i8, ptr %t1748, i32 %t1760
  %t1764 = load i8, ptr %t1763
  %t1765 = getelementptr i8, ptr %t3, i32 %t1760
  store i8 %t1764, ptr %t1765
  br label %str_loop_inc308
str_pad307:
  %t1766 = getelementptr i8, ptr %t3, i32 %t1760
  store i8 32, ptr %t1766
  br label %str_loop_inc308
str_loop_inc308:
  %t1767 = add i32 %t1760, 1
  store i32 %t1767, ptr %t1759
  br label %str_loop_cond304
str_loop_end309:
  %t1768 = alloca i8, i32 4
  %t1769 = getelementptr i8, ptr %t1768, i32 0
  store i8 84, ptr %t1769
  %t1770 = getelementptr i8, ptr %t1768, i32 1
  store i8 69, ptr %t1770
  %t1771 = getelementptr i8, ptr %t1768, i32 2
  store i8 83, ptr %t1771
  %t1772 = getelementptr i8, ptr %t1768, i32 3
  store i8 84, ptr %t1772
  %t1773 = alloca i32
  store i32 0, ptr %t1773
  br label %str_loop_cond310
str_loop_cond310:
  %t1774 = load i32, ptr %t1773
  %t1775 = icmp slt i32 %t1774, 4
  br i1 %t1775, label %str_loop_body311, label %str_loop_end315
str_loop_body311:
  %t1776 = icmp slt i32 %t1774, 4
  br i1 %t1776, label %str_copy312, label %str_pad313
str_copy312:
  %t1777 = getelementptr i8, ptr %t1768, i32 %t1774
  %t1778 = load i8, ptr %t1777
  %t1779 = getelementptr i8, ptr %t1, i32 %t1774
  store i8 %t1778, ptr %t1779
  br label %str_loop_inc314
str_pad313:
  %t1780 = getelementptr i8, ptr %t1, i32 %t1774
  store i8 32, ptr %t1780
  br label %str_loop_inc314
str_loop_inc314:
  %t1781 = add i32 %t1774, 1
  store i32 %t1781, ptr %t1773
  br label %str_loop_cond310
str_loop_end315:
  %t1782 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  %t1783 = alloca i32, i32 2
  %t1784 = getelementptr i32, ptr %t1783, i32 0
  store i32 4, ptr %t1784
  %t1785 = getelementptr i32, ptr %t1783, i32 1
  store i32 4, ptr %t1785
  %t1786 = alloca ptr, i32 3
  %t1787 = getelementptr ptr, ptr %t1786, i32 0
  store ptr %t1784, ptr %t1787
  %t1788 = getelementptr ptr, ptr %t1786, i32 1
  store ptr %t1785, ptr %t1788
  %t1789 = getelementptr ptr, ptr %t1786, i32 2
  store ptr %t1, ptr %t1789
  %t1790 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t1782, ptr %t1786, ptr %t1790, i32 3)
  br label %L39109
L39109:
  br label %bb182
bb182:
  store i32 0, ptr %t29
  %t1791 = alloca i8, i32 10
  %t1792 = getelementptr i8, ptr %t1791, i32 0
  store i8 84, ptr %t1792
  %t1793 = getelementptr i8, ptr %t1791, i32 1
  store i8 69, ptr %t1793
  %t1794 = getelementptr i8, ptr %t1791, i32 2
  store i8 83, ptr %t1794
  %t1795 = getelementptr i8, ptr %t1791, i32 3
  store i8 84, ptr %t1795
  %t1796 = getelementptr i8, ptr %t1791, i32 4
  store i8 32, ptr %t1796
  %t1797 = getelementptr i8, ptr %t1791, i32 5
  store i8 32, ptr %t1797
  %t1798 = getelementptr i8, ptr %t1791, i32 6
  store i8 32, ptr %t1798
  %t1799 = getelementptr i8, ptr %t1791, i32 7
  store i8 32, ptr %t1799
  %t1800 = getelementptr i8, ptr %t1791, i32 8
  store i8 32, ptr %t1800
  %t1801 = getelementptr i8, ptr %t1791, i32 9
  store i8 32, ptr %t1801
  %t1802 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t1791, i32 10)
  %t1803 = icmp eq i32 %t1802, 0
  br i1 %t1803, label %if_then316, label %bb184
if_then316:
  store i32 1, ptr %t29
  br label %bb184
bb184:
  %t1804 = load i32, ptr %t29
  %t1805 = sub i32 %t1804, 1
  %t1806 = icmp slt i32 %t1805, 0
  br i1 %t1806, label %L20080, label %arith_if_zero317
arith_if_zero317:
  %t1807 = icmp eq i32 %t1805, 0
  br i1 %t1807, label %L10080, label %L20080
L10080:
  %t1808 = load i32, ptr %t17
  %t1809 = add i32 %t1808, 1
  store i32 %t1809, ptr %t17
  br label %bb186
bb186:
  %t1810 = load i32, ptr %t26
  %t1811 = load i32, ptr %t27
  %t1812 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t1813 = alloca i32, i32 1
  %t1814 = getelementptr i32, ptr %t1813, i32 0
  store i32 %t1811, ptr %t1814
  %t1815 = alloca ptr, i32 1
  %t1816 = getelementptr ptr, ptr %t1815, i32 0
  store ptr %t1814, ptr %t1816
  %t1817 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1810, ptr %t1812, ptr %t1815, ptr %t1817, i32 1, i32 0)
  br label %bb187
bb187:
  br label %L81
L20080:
  %t1818 = load i32, ptr %t18
  %t1819 = add i32 %t1818, 1
  store i32 %t1819, ptr %t18
  br label %bb189
bb189:
  %t1820 = alloca i8, i32 10
  %t1821 = getelementptr i8, ptr %t1820, i32 0
  store i8 84, ptr %t1821
  %t1822 = getelementptr i8, ptr %t1820, i32 1
  store i8 69, ptr %t1822
  %t1823 = getelementptr i8, ptr %t1820, i32 2
  store i8 83, ptr %t1823
  %t1824 = getelementptr i8, ptr %t1820, i32 3
  store i8 84, ptr %t1824
  %t1825 = getelementptr i8, ptr %t1820, i32 4
  store i8 32, ptr %t1825
  %t1826 = getelementptr i8, ptr %t1820, i32 5
  store i8 32, ptr %t1826
  %t1827 = getelementptr i8, ptr %t1820, i32 6
  store i8 32, ptr %t1827
  %t1828 = getelementptr i8, ptr %t1820, i32 7
  store i8 32, ptr %t1828
  %t1829 = getelementptr i8, ptr %t1820, i32 8
  store i8 32, ptr %t1829
  %t1830 = getelementptr i8, ptr %t1820, i32 9
  store i8 32, ptr %t1830
  %t1831 = alloca i32
  store i32 0, ptr %t1831
  br label %str_loop_cond318
str_loop_cond318:
  %t1832 = load i32, ptr %t1831
  %t1833 = icmp slt i32 %t1832, 38
  br i1 %t1833, label %str_loop_body319, label %str_loop_end323
str_loop_body319:
  %t1834 = icmp slt i32 %t1832, 10
  br i1 %t1834, label %str_copy320, label %str_pad321
str_copy320:
  %t1835 = getelementptr i8, ptr %t1820, i32 %t1832
  %t1836 = load i8, ptr %t1835
  %t1837 = getelementptr i8, ptr %t5, i32 %t1832
  store i8 %t1836, ptr %t1837
  br label %str_loop_inc322
str_pad321:
  %t1838 = getelementptr i8, ptr %t5, i32 %t1832
  store i8 32, ptr %t1838
  br label %str_loop_inc322
str_loop_inc322:
  %t1839 = add i32 %t1832, 1
  store i32 %t1839, ptr %t1831
  br label %str_loop_cond318
str_loop_end323:
  %t1840 = load i32, ptr %t26
  %t1841 = load i32, ptr %t27
  %t1842 = getelementptr [85 x i8], ptr @str26, i32 0, i32 0
  %t1843 = alloca i32, i32 5
  %t1844 = getelementptr i32, ptr %t1843, i32 0
  store i32 %t1841, ptr %t1844
  %t1845 = getelementptr i32, ptr %t1843, i32 1
  store i32 21, ptr %t1845
  %t1846 = getelementptr i32, ptr %t1843, i32 2
  store i32 10, ptr %t1846
  %t1847 = getelementptr i32, ptr %t1843, i32 3
  store i32 21, ptr %t1847
  %t1848 = getelementptr i32, ptr %t1843, i32 4
  store i32 21, ptr %t1848
  %t1849 = alloca ptr, i32 7
  %t1850 = getelementptr ptr, ptr %t1849, i32 0
  store ptr %t1844, ptr %t1850
  %t1851 = getelementptr ptr, ptr %t1849, i32 1
  store ptr %t1845, ptr %t1851
  %t1852 = getelementptr ptr, ptr %t1849, i32 2
  store ptr %t1846, ptr %t1852
  %t1853 = getelementptr ptr, ptr %t1849, i32 3
  store ptr %t3, ptr %t1853
  %t1854 = getelementptr ptr, ptr %t1849, i32 4
  store ptr %t1847, ptr %t1854
  %t1855 = getelementptr ptr, ptr %t1849, i32 5
  store ptr %t1848, ptr %t1855
  %t1856 = getelementptr ptr, ptr %t1849, i32 6
  store ptr %t5, ptr %t1856
  %t1857 = getelementptr [8 x i8], ptr @str27, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1840, ptr %t1842, ptr %t1849, ptr %t1857, i32 7, i32 0)
  br label %L81
L81:
  br label %bb192
bb192:
  store i32 9, ptr %t27
  %t1858 = alloca i8, i32 10
  %t1859 = getelementptr i8, ptr %t1858, i32 0
  store i8 88, ptr %t1859
  %t1860 = getelementptr i8, ptr %t1858, i32 1
  store i8 88, ptr %t1860
  %t1861 = getelementptr i8, ptr %t1858, i32 2
  store i8 88, ptr %t1861
  %t1862 = getelementptr i8, ptr %t1858, i32 3
  store i8 88, ptr %t1862
  %t1863 = getelementptr i8, ptr %t1858, i32 4
  store i8 88, ptr %t1863
  %t1864 = getelementptr i8, ptr %t1858, i32 5
  store i8 88, ptr %t1864
  %t1865 = getelementptr i8, ptr %t1858, i32 6
  store i8 88, ptr %t1865
  %t1866 = getelementptr i8, ptr %t1858, i32 7
  store i8 88, ptr %t1866
  %t1867 = getelementptr i8, ptr %t1858, i32 8
  store i8 88, ptr %t1867
  %t1868 = getelementptr i8, ptr %t1858, i32 9
  store i8 88, ptr %t1868
  %t1869 = alloca i32
  store i32 0, ptr %t1869
  br label %str_loop_cond324
str_loop_cond324:
  %t1870 = load i32, ptr %t1869
  %t1871 = icmp slt i32 %t1870, 10
  br i1 %t1871, label %str_loop_body325, label %str_loop_end329
str_loop_body325:
  %t1872 = icmp slt i32 %t1870, 10
  br i1 %t1872, label %str_copy326, label %str_pad327
str_copy326:
  %t1873 = getelementptr i8, ptr %t1858, i32 %t1870
  %t1874 = load i8, ptr %t1873
  %t1875 = getelementptr i8, ptr %t3, i32 %t1870
  store i8 %t1874, ptr %t1875
  br label %str_loop_inc328
str_pad327:
  %t1876 = getelementptr i8, ptr %t3, i32 %t1870
  store i8 32, ptr %t1876
  br label %str_loop_inc328
str_loop_inc328:
  %t1877 = add i32 %t1870, 1
  store i32 %t1877, ptr %t1869
  br label %str_loop_cond324
str_loop_end329:
  %t1878 = getelementptr [1 x i8], ptr @str31, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t3, i32 10, i32 1, ptr %t1878, ptr null, ptr null, i32 0)
  br label %L39110
L39110:
  br label %bb196
bb196:
  store i32 0, ptr %t29
  %t1879 = alloca i8, i32 10
  %t1880 = getelementptr i8, ptr %t1879, i32 0
  store i8 32, ptr %t1880
  %t1881 = getelementptr i8, ptr %t1879, i32 1
  store i8 32, ptr %t1881
  %t1882 = getelementptr i8, ptr %t1879, i32 2
  store i8 32, ptr %t1882
  %t1883 = getelementptr i8, ptr %t1879, i32 3
  store i8 32, ptr %t1883
  %t1884 = getelementptr i8, ptr %t1879, i32 4
  store i8 32, ptr %t1884
  %t1885 = getelementptr i8, ptr %t1879, i32 5
  store i8 32, ptr %t1885
  %t1886 = getelementptr i8, ptr %t1879, i32 6
  store i8 32, ptr %t1886
  %t1887 = getelementptr i8, ptr %t1879, i32 7
  store i8 32, ptr %t1887
  %t1888 = getelementptr i8, ptr %t1879, i32 8
  store i8 32, ptr %t1888
  %t1889 = getelementptr i8, ptr %t1879, i32 9
  store i8 32, ptr %t1889
  %t1890 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t1879, i32 10)
  %t1891 = icmp eq i32 %t1890, 0
  br i1 %t1891, label %if_then330, label %bb198
if_then330:
  store i32 1, ptr %t29
  br label %bb198
bb198:
  %t1892 = load i32, ptr %t29
  %t1893 = sub i32 %t1892, 1
  %t1894 = icmp slt i32 %t1893, 0
  br i1 %t1894, label %L20090, label %arith_if_zero331
arith_if_zero331:
  %t1895 = icmp eq i32 %t1893, 0
  br i1 %t1895, label %L10090, label %L20090
L10090:
  %t1896 = load i32, ptr %t17
  %t1897 = add i32 %t1896, 1
  store i32 %t1897, ptr %t17
  br label %bb200
bb200:
  %t1898 = load i32, ptr %t26
  %t1899 = load i32, ptr %t27
  %t1900 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t1901 = alloca i32, i32 1
  %t1902 = getelementptr i32, ptr %t1901, i32 0
  store i32 %t1899, ptr %t1902
  %t1903 = alloca ptr, i32 1
  %t1904 = getelementptr ptr, ptr %t1903, i32 0
  store ptr %t1902, ptr %t1904
  %t1905 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1898, ptr %t1900, ptr %t1903, ptr %t1905, i32 1, i32 0)
  br label %bb201
bb201:
  br label %L91
L20090:
  %t1906 = load i32, ptr %t18
  %t1907 = add i32 %t1906, 1
  store i32 %t1907, ptr %t18
  br label %bb203
bb203:
  %t1908 = alloca i8, i32 10
  %t1909 = getelementptr i8, ptr %t1908, i32 0
  store i8 32, ptr %t1909
  %t1910 = getelementptr i8, ptr %t1908, i32 1
  store i8 32, ptr %t1910
  %t1911 = getelementptr i8, ptr %t1908, i32 2
  store i8 32, ptr %t1911
  %t1912 = getelementptr i8, ptr %t1908, i32 3
  store i8 32, ptr %t1912
  %t1913 = getelementptr i8, ptr %t1908, i32 4
  store i8 32, ptr %t1913
  %t1914 = getelementptr i8, ptr %t1908, i32 5
  store i8 32, ptr %t1914
  %t1915 = getelementptr i8, ptr %t1908, i32 6
  store i8 32, ptr %t1915
  %t1916 = getelementptr i8, ptr %t1908, i32 7
  store i8 32, ptr %t1916
  %t1917 = getelementptr i8, ptr %t1908, i32 8
  store i8 32, ptr %t1917
  %t1918 = getelementptr i8, ptr %t1908, i32 9
  store i8 32, ptr %t1918
  %t1919 = alloca i32
  store i32 0, ptr %t1919
  br label %str_loop_cond332
str_loop_cond332:
  %t1920 = load i32, ptr %t1919
  %t1921 = icmp slt i32 %t1920, 38
  br i1 %t1921, label %str_loop_body333, label %str_loop_end337
str_loop_body333:
  %t1922 = icmp slt i32 %t1920, 10
  br i1 %t1922, label %str_copy334, label %str_pad335
str_copy334:
  %t1923 = getelementptr i8, ptr %t1908, i32 %t1920
  %t1924 = load i8, ptr %t1923
  %t1925 = getelementptr i8, ptr %t5, i32 %t1920
  store i8 %t1924, ptr %t1925
  br label %str_loop_inc336
str_pad335:
  %t1926 = getelementptr i8, ptr %t5, i32 %t1920
  store i8 32, ptr %t1926
  br label %str_loop_inc336
str_loop_inc336:
  %t1927 = add i32 %t1920, 1
  store i32 %t1927, ptr %t1919
  br label %str_loop_cond332
str_loop_end337:
  %t1928 = load i32, ptr %t26
  %t1929 = load i32, ptr %t27
  %t1930 = getelementptr [85 x i8], ptr @str26, i32 0, i32 0
  %t1931 = alloca i32, i32 5
  %t1932 = getelementptr i32, ptr %t1931, i32 0
  store i32 %t1929, ptr %t1932
  %t1933 = getelementptr i32, ptr %t1931, i32 1
  store i32 21, ptr %t1933
  %t1934 = getelementptr i32, ptr %t1931, i32 2
  store i32 10, ptr %t1934
  %t1935 = getelementptr i32, ptr %t1931, i32 3
  store i32 21, ptr %t1935
  %t1936 = getelementptr i32, ptr %t1931, i32 4
  store i32 21, ptr %t1936
  %t1937 = alloca ptr, i32 7
  %t1938 = getelementptr ptr, ptr %t1937, i32 0
  store ptr %t1932, ptr %t1938
  %t1939 = getelementptr ptr, ptr %t1937, i32 1
  store ptr %t1933, ptr %t1939
  %t1940 = getelementptr ptr, ptr %t1937, i32 2
  store ptr %t1934, ptr %t1940
  %t1941 = getelementptr ptr, ptr %t1937, i32 3
  store ptr %t3, ptr %t1941
  %t1942 = getelementptr ptr, ptr %t1937, i32 4
  store ptr %t1935, ptr %t1942
  %t1943 = getelementptr ptr, ptr %t1937, i32 5
  store ptr %t1936, ptr %t1943
  %t1944 = getelementptr ptr, ptr %t1937, i32 6
  store ptr %t5, ptr %t1944
  %t1945 = getelementptr [8 x i8], ptr @str27, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1928, ptr %t1930, ptr %t1937, ptr %t1945, i32 7, i32 0)
  br label %L91
L91:
  br label %bb206
bb206:
  store i32 10, ptr %t27
  %t1946 = alloca i8, i32 38
  %t1947 = getelementptr i8, ptr %t1946, i32 0
  store i8 88, ptr %t1947
  %t1948 = getelementptr i8, ptr %t1946, i32 1
  store i8 88, ptr %t1948
  %t1949 = getelementptr i8, ptr %t1946, i32 2
  store i8 88, ptr %t1949
  %t1950 = getelementptr i8, ptr %t1946, i32 3
  store i8 88, ptr %t1950
  %t1951 = getelementptr i8, ptr %t1946, i32 4
  store i8 88, ptr %t1951
  %t1952 = getelementptr i8, ptr %t1946, i32 5
  store i8 88, ptr %t1952
  %t1953 = getelementptr i8, ptr %t1946, i32 6
  store i8 88, ptr %t1953
  %t1954 = getelementptr i8, ptr %t1946, i32 7
  store i8 88, ptr %t1954
  %t1955 = getelementptr i8, ptr %t1946, i32 8
  store i8 88, ptr %t1955
  %t1956 = getelementptr i8, ptr %t1946, i32 9
  store i8 88, ptr %t1956
  %t1957 = getelementptr i8, ptr %t1946, i32 10
  store i8 88, ptr %t1957
  %t1958 = getelementptr i8, ptr %t1946, i32 11
  store i8 88, ptr %t1958
  %t1959 = getelementptr i8, ptr %t1946, i32 12
  store i8 88, ptr %t1959
  %t1960 = getelementptr i8, ptr %t1946, i32 13
  store i8 88, ptr %t1960
  %t1961 = getelementptr i8, ptr %t1946, i32 14
  store i8 88, ptr %t1961
  %t1962 = getelementptr i8, ptr %t1946, i32 15
  store i8 88, ptr %t1962
  %t1963 = getelementptr i8, ptr %t1946, i32 16
  store i8 88, ptr %t1963
  %t1964 = getelementptr i8, ptr %t1946, i32 17
  store i8 88, ptr %t1964
  %t1965 = getelementptr i8, ptr %t1946, i32 18
  store i8 88, ptr %t1965
  %t1966 = getelementptr i8, ptr %t1946, i32 19
  store i8 88, ptr %t1966
  %t1967 = getelementptr i8, ptr %t1946, i32 20
  store i8 88, ptr %t1967
  %t1968 = getelementptr i8, ptr %t1946, i32 21
  store i8 88, ptr %t1968
  %t1969 = getelementptr i8, ptr %t1946, i32 22
  store i8 88, ptr %t1969
  %t1970 = getelementptr i8, ptr %t1946, i32 23
  store i8 88, ptr %t1970
  %t1971 = getelementptr i8, ptr %t1946, i32 24
  store i8 88, ptr %t1971
  %t1972 = getelementptr i8, ptr %t1946, i32 25
  store i8 88, ptr %t1972
  %t1973 = getelementptr i8, ptr %t1946, i32 26
  store i8 88, ptr %t1973
  %t1974 = getelementptr i8, ptr %t1946, i32 27
  store i8 88, ptr %t1974
  %t1975 = getelementptr i8, ptr %t1946, i32 28
  store i8 88, ptr %t1975
  %t1976 = getelementptr i8, ptr %t1946, i32 29
  store i8 88, ptr %t1976
  %t1977 = getelementptr i8, ptr %t1946, i32 30
  store i8 88, ptr %t1977
  %t1978 = getelementptr i8, ptr %t1946, i32 31
  store i8 88, ptr %t1978
  %t1979 = getelementptr i8, ptr %t1946, i32 32
  store i8 88, ptr %t1979
  %t1980 = getelementptr i8, ptr %t1946, i32 33
  store i8 88, ptr %t1980
  %t1981 = getelementptr i8, ptr %t1946, i32 34
  store i8 88, ptr %t1981
  %t1982 = getelementptr i8, ptr %t1946, i32 35
  store i8 88, ptr %t1982
  %t1983 = getelementptr i8, ptr %t1946, i32 36
  store i8 88, ptr %t1983
  %t1984 = getelementptr i8, ptr %t1946, i32 37
  store i8 88, ptr %t1984
  %t1985 = alloca i32
  store i32 0, ptr %t1985
  br label %str_loop_cond338
str_loop_cond338:
  %t1986 = load i32, ptr %t1985
  %t1987 = icmp slt i32 %t1986, 38
  br i1 %t1987, label %str_loop_body339, label %str_loop_end343
str_loop_body339:
  %t1988 = icmp slt i32 %t1986, 38
  br i1 %t1988, label %str_copy340, label %str_pad341
str_copy340:
  %t1989 = getelementptr i8, ptr %t1946, i32 %t1986
  %t1990 = load i8, ptr %t1989
  %t1991 = getelementptr i8, ptr %t4, i32 %t1986
  store i8 %t1990, ptr %t1991
  br label %str_loop_inc342
str_pad341:
  %t1992 = getelementptr i8, ptr %t4, i32 %t1986
  store i8 32, ptr %t1992
  br label %str_loop_inc342
str_loop_inc342:
  %t1993 = add i32 %t1986, 1
  store i32 %t1993, ptr %t1985
  br label %str_loop_cond338
str_loop_end343:
  store i32 23, ptr %t28
  store float 2.3344999313354492e1, ptr %t31
  %t1994 = zext i1 1 to i32
  store i32 %t1994, ptr %t0
  %t1995 = alloca i8, i32 4
  %t1996 = getelementptr i8, ptr %t1995, i32 0
  store i8 69, ptr %t1996
  %t1997 = getelementptr i8, ptr %t1995, i32 1
  store i8 78, ptr %t1997
  %t1998 = getelementptr i8, ptr %t1995, i32 2
  store i8 68, ptr %t1998
  %t1999 = getelementptr i8, ptr %t1995, i32 3
  store i8 83, ptr %t1999
  %t2000 = alloca i32
  store i32 0, ptr %t2000
  br label %str_loop_cond344
str_loop_cond344:
  %t2001 = load i32, ptr %t2000
  %t2002 = icmp slt i32 %t2001, 4
  br i1 %t2002, label %str_loop_body345, label %str_loop_end349
str_loop_body345:
  %t2003 = icmp slt i32 %t2001, 4
  br i1 %t2003, label %str_copy346, label %str_pad347
str_copy346:
  %t2004 = getelementptr i8, ptr %t1995, i32 %t2001
  %t2005 = load i8, ptr %t2004
  %t2006 = getelementptr i8, ptr %t1, i32 %t2001
  store i8 %t2005, ptr %t2006
  br label %str_loop_inc348
str_pad347:
  %t2007 = getelementptr i8, ptr %t1, i32 %t2001
  store i8 32, ptr %t2007
  br label %str_loop_inc348
str_loop_inc348:
  %t2008 = add i32 %t2001, 1
  store i32 %t2008, ptr %t2000
  br label %str_loop_cond344
str_loop_end349:
  %t2009 = load i32, ptr %t28
  %t2010 = load float, ptr %t31
  %t2011 = load i32, ptr %t0
  %t2012 = trunc i32 %t2011 to i1
  %t2013 = fpext float %t2010 to double
  %t2014 = call ptr @col6forge_fmt_f(i32 8, i32 3, i32 0, double %t2013)
  %t2015 = select i1 %t2012, i32 84, i32 70
  %t2016 = getelementptr [26 x i8], ptr @str32, i32 0, i32 0
  %t2017 = alloca i32, i32 4
  %t2018 = getelementptr i32, ptr %t2017, i32 0
  store i32 %t2009, ptr %t2018
  %t2019 = getelementptr i32, ptr %t2017, i32 1
  store i32 %t2015, ptr %t2019
  %t2020 = getelementptr i32, ptr %t2017, i32 2
  store i32 4, ptr %t2020
  %t2021 = getelementptr i32, ptr %t2017, i32 3
  store i32 4, ptr %t2021
  %t2022 = alloca ptr, i32 6
  %t2023 = getelementptr ptr, ptr %t2022, i32 0
  store ptr %t2018, ptr %t2023
  %t2024 = getelementptr ptr, ptr %t2022, i32 1
  store ptr %t2014, ptr %t2024
  %t2025 = getelementptr ptr, ptr %t2022, i32 2
  store ptr %t2019, ptr %t2025
  %t2026 = getelementptr ptr, ptr %t2022, i32 3
  store ptr %t2020, ptr %t2026
  %t2027 = getelementptr ptr, ptr %t2022, i32 4
  store ptr %t2021, ptr %t2027
  %t2028 = getelementptr ptr, ptr %t2022, i32 5
  store ptr %t1, ptr %t2028
  %t2029 = getelementptr [7 x i8], ptr @str33, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t4, i32 38, i32 1, ptr %t2016, ptr %t2022, ptr %t2029, i32 6)
  br label %L39111
L39111:
  br label %bb214
bb214:
  store i32 0, ptr %t29
  %t2030 = sext i32 1 to i64
  %t2031 = sub i64 %t2030, 1
  %t2032 = mul i64 %t2031, 1
  %t2033 = add i64 0, %t2032
  %t2034 = mul i64 %t2033, 38
  %t2035 = getelementptr i8, ptr %t6, i64 %t2034
  %t2036 = alloca i8, i32 38
  %t2037 = getelementptr i8, ptr %t2036, i32 0
  store i8 32, ptr %t2037
  %t2038 = getelementptr i8, ptr %t2036, i32 1
  store i8 32, ptr %t2038
  %t2039 = getelementptr i8, ptr %t2036, i32 2
  store i8 32, ptr %t2039
  %t2040 = getelementptr i8, ptr %t2036, i32 3
  store i8 50, ptr %t2040
  %t2041 = getelementptr i8, ptr %t2036, i32 4
  store i8 51, ptr %t2041
  %t2042 = getelementptr i8, ptr %t2036, i32 5
  store i8 32, ptr %t2042
  %t2043 = getelementptr i8, ptr %t2036, i32 6
  store i8 32, ptr %t2043
  %t2044 = getelementptr i8, ptr %t2036, i32 7
  store i8 32, ptr %t2044
  %t2045 = getelementptr i8, ptr %t2036, i32 8
  store i8 50, ptr %t2045
  %t2046 = getelementptr i8, ptr %t2036, i32 9
  store i8 51, ptr %t2046
  %t2047 = getelementptr i8, ptr %t2036, i32 10
  store i8 46, ptr %t2047
  %t2048 = getelementptr i8, ptr %t2036, i32 11
  store i8 51, ptr %t2048
  %t2049 = getelementptr i8, ptr %t2036, i32 12
  store i8 52, ptr %t2049
  %t2050 = getelementptr i8, ptr %t2036, i32 13
  store i8 53, ptr %t2050
  %t2051 = getelementptr i8, ptr %t2036, i32 14
  store i8 32, ptr %t2051
  %t2052 = getelementptr i8, ptr %t2036, i32 15
  store i8 32, ptr %t2052
  %t2053 = getelementptr i8, ptr %t2036, i32 16
  store i8 32, ptr %t2053
  %t2054 = getelementptr i8, ptr %t2036, i32 17
  store i8 32, ptr %t2054
  %t2055 = getelementptr i8, ptr %t2036, i32 18
  store i8 32, ptr %t2055
  %t2056 = getelementptr i8, ptr %t2036, i32 19
  store i8 84, ptr %t2056
  %t2057 = getelementptr i8, ptr %t2036, i32 20
  store i8 32, ptr %t2057
  %t2058 = getelementptr i8, ptr %t2036, i32 21
  store i8 69, ptr %t2058
  %t2059 = getelementptr i8, ptr %t2036, i32 22
  store i8 78, ptr %t2059
  %t2060 = getelementptr i8, ptr %t2036, i32 23
  store i8 68, ptr %t2060
  %t2061 = getelementptr i8, ptr %t2036, i32 24
  store i8 83, ptr %t2061
  %t2062 = getelementptr i8, ptr %t2036, i32 25
  store i8 32, ptr %t2062
  %t2063 = getelementptr i8, ptr %t2036, i32 26
  store i8 32, ptr %t2063
  %t2064 = getelementptr i8, ptr %t2036, i32 27
  store i8 32, ptr %t2064
  %t2065 = getelementptr i8, ptr %t2036, i32 28
  store i8 32, ptr %t2065
  %t2066 = getelementptr i8, ptr %t2036, i32 29
  store i8 32, ptr %t2066
  %t2067 = getelementptr i8, ptr %t2036, i32 30
  store i8 32, ptr %t2067
  %t2068 = getelementptr i8, ptr %t2036, i32 31
  store i8 32, ptr %t2068
  %t2069 = getelementptr i8, ptr %t2036, i32 32
  store i8 32, ptr %t2069
  %t2070 = getelementptr i8, ptr %t2036, i32 33
  store i8 32, ptr %t2070
  %t2071 = getelementptr i8, ptr %t2036, i32 34
  store i8 32, ptr %t2071
  %t2072 = getelementptr i8, ptr %t2036, i32 35
  store i8 32, ptr %t2072
  %t2073 = getelementptr i8, ptr %t2036, i32 36
  store i8 32, ptr %t2073
  %t2074 = getelementptr i8, ptr %t2036, i32 37
  store i8 32, ptr %t2074
  %t2075 = alloca i32
  store i32 0, ptr %t2075
  br label %str_loop_cond350
str_loop_cond350:
  %t2076 = load i32, ptr %t2075
  %t2077 = icmp slt i32 %t2076, 38
  br i1 %t2077, label %str_loop_body351, label %str_loop_end355
str_loop_body351:
  %t2078 = icmp slt i32 %t2076, 38
  br i1 %t2078, label %str_copy352, label %str_pad353
str_copy352:
  %t2079 = getelementptr i8, ptr %t2036, i32 %t2076
  %t2080 = load i8, ptr %t2079
  %t2081 = getelementptr i8, ptr %t2035, i32 %t2076
  store i8 %t2080, ptr %t2081
  br label %str_loop_inc354
str_pad353:
  %t2082 = getelementptr i8, ptr %t2035, i32 %t2076
  store i8 32, ptr %t2082
  br label %str_loop_inc354
str_loop_inc354:
  %t2083 = add i32 %t2076, 1
  store i32 %t2083, ptr %t2075
  br label %str_loop_cond350
str_loop_end355:
  %t2084 = sext i32 2 to i64
  %t2085 = sub i64 %t2084, 1
  %t2086 = mul i64 %t2085, 1
  %t2087 = add i64 0, %t2086
  %t2088 = mul i64 %t2087, 38
  %t2089 = getelementptr i8, ptr %t6, i64 %t2088
  %t2090 = alloca i8, i32 38
  %t2091 = getelementptr i8, ptr %t2090, i32 0
  store i8 32, ptr %t2091
  %t2092 = getelementptr i8, ptr %t2090, i32 1
  store i8 32, ptr %t2092
  %t2093 = getelementptr i8, ptr %t2090, i32 2
  store i8 43, ptr %t2093
  %t2094 = getelementptr i8, ptr %t2090, i32 3
  store i8 50, ptr %t2094
  %t2095 = getelementptr i8, ptr %t2090, i32 4
  store i8 51, ptr %t2095
  %t2096 = getelementptr i8, ptr %t2090, i32 5
  store i8 32, ptr %t2096
  %t2097 = getelementptr i8, ptr %t2090, i32 6
  store i8 32, ptr %t2097
  %t2098 = getelementptr i8, ptr %t2090, i32 7
  store i8 43, ptr %t2098
  %t2099 = getelementptr i8, ptr %t2090, i32 8
  store i8 50, ptr %t2099
  %t2100 = getelementptr i8, ptr %t2090, i32 9
  store i8 51, ptr %t2100
  %t2101 = getelementptr i8, ptr %t2090, i32 10
  store i8 46, ptr %t2101
  %t2102 = getelementptr i8, ptr %t2090, i32 11
  store i8 51, ptr %t2102
  %t2103 = getelementptr i8, ptr %t2090, i32 12
  store i8 52, ptr %t2103
  %t2104 = getelementptr i8, ptr %t2090, i32 13
  store i8 53, ptr %t2104
  %t2105 = getelementptr i8, ptr %t2090, i32 14
  store i8 32, ptr %t2105
  %t2106 = getelementptr i8, ptr %t2090, i32 15
  store i8 32, ptr %t2106
  %t2107 = getelementptr i8, ptr %t2090, i32 16
  store i8 32, ptr %t2107
  %t2108 = getelementptr i8, ptr %t2090, i32 17
  store i8 32, ptr %t2108
  %t2109 = getelementptr i8, ptr %t2090, i32 18
  store i8 32, ptr %t2109
  %t2110 = getelementptr i8, ptr %t2090, i32 19
  store i8 84, ptr %t2110
  %t2111 = getelementptr i8, ptr %t2090, i32 20
  store i8 32, ptr %t2111
  %t2112 = getelementptr i8, ptr %t2090, i32 21
  store i8 69, ptr %t2112
  %t2113 = getelementptr i8, ptr %t2090, i32 22
  store i8 78, ptr %t2113
  %t2114 = getelementptr i8, ptr %t2090, i32 23
  store i8 68, ptr %t2114
  %t2115 = getelementptr i8, ptr %t2090, i32 24
  store i8 83, ptr %t2115
  %t2116 = getelementptr i8, ptr %t2090, i32 25
  store i8 32, ptr %t2116
  %t2117 = getelementptr i8, ptr %t2090, i32 26
  store i8 32, ptr %t2117
  %t2118 = getelementptr i8, ptr %t2090, i32 27
  store i8 32, ptr %t2118
  %t2119 = getelementptr i8, ptr %t2090, i32 28
  store i8 32, ptr %t2119
  %t2120 = getelementptr i8, ptr %t2090, i32 29
  store i8 32, ptr %t2120
  %t2121 = getelementptr i8, ptr %t2090, i32 30
  store i8 32, ptr %t2121
  %t2122 = getelementptr i8, ptr %t2090, i32 31
  store i8 32, ptr %t2122
  %t2123 = getelementptr i8, ptr %t2090, i32 32
  store i8 32, ptr %t2123
  %t2124 = getelementptr i8, ptr %t2090, i32 33
  store i8 32, ptr %t2124
  %t2125 = getelementptr i8, ptr %t2090, i32 34
  store i8 32, ptr %t2125
  %t2126 = getelementptr i8, ptr %t2090, i32 35
  store i8 32, ptr %t2126
  %t2127 = getelementptr i8, ptr %t2090, i32 36
  store i8 32, ptr %t2127
  %t2128 = getelementptr i8, ptr %t2090, i32 37
  store i8 32, ptr %t2128
  %t2129 = alloca i32
  store i32 0, ptr %t2129
  br label %str_loop_cond356
str_loop_cond356:
  %t2130 = load i32, ptr %t2129
  %t2131 = icmp slt i32 %t2130, 38
  br i1 %t2131, label %str_loop_body357, label %str_loop_end361
str_loop_body357:
  %t2132 = icmp slt i32 %t2130, 38
  br i1 %t2132, label %str_copy358, label %str_pad359
str_copy358:
  %t2133 = getelementptr i8, ptr %t2090, i32 %t2130
  %t2134 = load i8, ptr %t2133
  %t2135 = getelementptr i8, ptr %t2089, i32 %t2130
  store i8 %t2134, ptr %t2135
  br label %str_loop_inc360
str_pad359:
  %t2136 = getelementptr i8, ptr %t2089, i32 %t2130
  store i8 32, ptr %t2136
  br label %str_loop_inc360
str_loop_inc360:
  %t2137 = add i32 %t2130, 1
  store i32 %t2137, ptr %t2129
  br label %str_loop_cond356
str_loop_end361:
  %t2138 = sext i32 3 to i64
  %t2139 = sub i64 %t2138, 1
  %t2140 = mul i64 %t2139, 1
  %t2141 = add i64 0, %t2140
  %t2142 = mul i64 %t2141, 38
  %t2143 = getelementptr i8, ptr %t6, i64 %t2142
  %t2144 = alloca i8, i32 38
  %t2145 = getelementptr i8, ptr %t2144, i32 0
  store i8 32, ptr %t2145
  %t2146 = getelementptr i8, ptr %t2144, i32 1
  store i8 32, ptr %t2146
  %t2147 = getelementptr i8, ptr %t2144, i32 2
  store i8 32, ptr %t2147
  %t2148 = getelementptr i8, ptr %t2144, i32 3
  store i8 50, ptr %t2148
  %t2149 = getelementptr i8, ptr %t2144, i32 4
  store i8 51, ptr %t2149
  %t2150 = getelementptr i8, ptr %t2144, i32 5
  store i8 32, ptr %t2150
  %t2151 = getelementptr i8, ptr %t2144, i32 6
  store i8 32, ptr %t2151
  %t2152 = getelementptr i8, ptr %t2144, i32 7
  store i8 43, ptr %t2152
  %t2153 = getelementptr i8, ptr %t2144, i32 8
  store i8 50, ptr %t2153
  %t2154 = getelementptr i8, ptr %t2144, i32 9
  store i8 51, ptr %t2154
  %t2155 = getelementptr i8, ptr %t2144, i32 10
  store i8 46, ptr %t2155
  %t2156 = getelementptr i8, ptr %t2144, i32 11
  store i8 51, ptr %t2156
  %t2157 = getelementptr i8, ptr %t2144, i32 12
  store i8 52, ptr %t2157
  %t2158 = getelementptr i8, ptr %t2144, i32 13
  store i8 53, ptr %t2158
  %t2159 = getelementptr i8, ptr %t2144, i32 14
  store i8 32, ptr %t2159
  %t2160 = getelementptr i8, ptr %t2144, i32 15
  store i8 32, ptr %t2160
  %t2161 = getelementptr i8, ptr %t2144, i32 16
  store i8 32, ptr %t2161
  %t2162 = getelementptr i8, ptr %t2144, i32 17
  store i8 32, ptr %t2162
  %t2163 = getelementptr i8, ptr %t2144, i32 18
  store i8 32, ptr %t2163
  %t2164 = getelementptr i8, ptr %t2144, i32 19
  store i8 84, ptr %t2164
  %t2165 = getelementptr i8, ptr %t2144, i32 20
  store i8 32, ptr %t2165
  %t2166 = getelementptr i8, ptr %t2144, i32 21
  store i8 69, ptr %t2166
  %t2167 = getelementptr i8, ptr %t2144, i32 22
  store i8 78, ptr %t2167
  %t2168 = getelementptr i8, ptr %t2144, i32 23
  store i8 68, ptr %t2168
  %t2169 = getelementptr i8, ptr %t2144, i32 24
  store i8 83, ptr %t2169
  %t2170 = getelementptr i8, ptr %t2144, i32 25
  store i8 32, ptr %t2170
  %t2171 = getelementptr i8, ptr %t2144, i32 26
  store i8 32, ptr %t2171
  %t2172 = getelementptr i8, ptr %t2144, i32 27
  store i8 32, ptr %t2172
  %t2173 = getelementptr i8, ptr %t2144, i32 28
  store i8 32, ptr %t2173
  %t2174 = getelementptr i8, ptr %t2144, i32 29
  store i8 32, ptr %t2174
  %t2175 = getelementptr i8, ptr %t2144, i32 30
  store i8 32, ptr %t2175
  %t2176 = getelementptr i8, ptr %t2144, i32 31
  store i8 32, ptr %t2176
  %t2177 = getelementptr i8, ptr %t2144, i32 32
  store i8 32, ptr %t2177
  %t2178 = getelementptr i8, ptr %t2144, i32 33
  store i8 32, ptr %t2178
  %t2179 = getelementptr i8, ptr %t2144, i32 34
  store i8 32, ptr %t2179
  %t2180 = getelementptr i8, ptr %t2144, i32 35
  store i8 32, ptr %t2180
  %t2181 = getelementptr i8, ptr %t2144, i32 36
  store i8 32, ptr %t2181
  %t2182 = getelementptr i8, ptr %t2144, i32 37
  store i8 32, ptr %t2182
  %t2183 = alloca i32
  store i32 0, ptr %t2183
  br label %str_loop_cond362
str_loop_cond362:
  %t2184 = load i32, ptr %t2183
  %t2185 = icmp slt i32 %t2184, 38
  br i1 %t2185, label %str_loop_body363, label %str_loop_end367
str_loop_body363:
  %t2186 = icmp slt i32 %t2184, 38
  br i1 %t2186, label %str_copy364, label %str_pad365
str_copy364:
  %t2187 = getelementptr i8, ptr %t2144, i32 %t2184
  %t2188 = load i8, ptr %t2187
  %t2189 = getelementptr i8, ptr %t2143, i32 %t2184
  store i8 %t2188, ptr %t2189
  br label %str_loop_inc366
str_pad365:
  %t2190 = getelementptr i8, ptr %t2143, i32 %t2184
  store i8 32, ptr %t2190
  br label %str_loop_inc366
str_loop_inc366:
  %t2191 = add i32 %t2184, 1
  store i32 %t2191, ptr %t2183
  br label %str_loop_cond362
str_loop_end367:
  %t2192 = sext i32 4 to i64
  %t2193 = sub i64 %t2192, 1
  %t2194 = mul i64 %t2193, 1
  %t2195 = add i64 0, %t2194
  %t2196 = mul i64 %t2195, 38
  %t2197 = getelementptr i8, ptr %t6, i64 %t2196
  %t2198 = alloca i8, i32 38
  %t2199 = getelementptr i8, ptr %t2198, i32 0
  store i8 32, ptr %t2199
  %t2200 = getelementptr i8, ptr %t2198, i32 1
  store i8 32, ptr %t2200
  %t2201 = getelementptr i8, ptr %t2198, i32 2
  store i8 43, ptr %t2201
  %t2202 = getelementptr i8, ptr %t2198, i32 3
  store i8 50, ptr %t2202
  %t2203 = getelementptr i8, ptr %t2198, i32 4
  store i8 51, ptr %t2203
  %t2204 = getelementptr i8, ptr %t2198, i32 5
  store i8 32, ptr %t2204
  %t2205 = getelementptr i8, ptr %t2198, i32 6
  store i8 32, ptr %t2205
  %t2206 = getelementptr i8, ptr %t2198, i32 7
  store i8 32, ptr %t2206
  %t2207 = getelementptr i8, ptr %t2198, i32 8
  store i8 50, ptr %t2207
  %t2208 = getelementptr i8, ptr %t2198, i32 9
  store i8 51, ptr %t2208
  %t2209 = getelementptr i8, ptr %t2198, i32 10
  store i8 46, ptr %t2209
  %t2210 = getelementptr i8, ptr %t2198, i32 11
  store i8 51, ptr %t2210
  %t2211 = getelementptr i8, ptr %t2198, i32 12
  store i8 52, ptr %t2211
  %t2212 = getelementptr i8, ptr %t2198, i32 13
  store i8 53, ptr %t2212
  %t2213 = getelementptr i8, ptr %t2198, i32 14
  store i8 32, ptr %t2213
  %t2214 = getelementptr i8, ptr %t2198, i32 15
  store i8 32, ptr %t2214
  %t2215 = getelementptr i8, ptr %t2198, i32 16
  store i8 32, ptr %t2215
  %t2216 = getelementptr i8, ptr %t2198, i32 17
  store i8 32, ptr %t2216
  %t2217 = getelementptr i8, ptr %t2198, i32 18
  store i8 32, ptr %t2217
  %t2218 = getelementptr i8, ptr %t2198, i32 19
  store i8 84, ptr %t2218
  %t2219 = getelementptr i8, ptr %t2198, i32 20
  store i8 32, ptr %t2219
  %t2220 = getelementptr i8, ptr %t2198, i32 21
  store i8 69, ptr %t2220
  %t2221 = getelementptr i8, ptr %t2198, i32 22
  store i8 78, ptr %t2221
  %t2222 = getelementptr i8, ptr %t2198, i32 23
  store i8 68, ptr %t2222
  %t2223 = getelementptr i8, ptr %t2198, i32 24
  store i8 83, ptr %t2223
  %t2224 = getelementptr i8, ptr %t2198, i32 25
  store i8 32, ptr %t2224
  %t2225 = getelementptr i8, ptr %t2198, i32 26
  store i8 32, ptr %t2225
  %t2226 = getelementptr i8, ptr %t2198, i32 27
  store i8 32, ptr %t2226
  %t2227 = getelementptr i8, ptr %t2198, i32 28
  store i8 32, ptr %t2227
  %t2228 = getelementptr i8, ptr %t2198, i32 29
  store i8 32, ptr %t2228
  %t2229 = getelementptr i8, ptr %t2198, i32 30
  store i8 32, ptr %t2229
  %t2230 = getelementptr i8, ptr %t2198, i32 31
  store i8 32, ptr %t2230
  %t2231 = getelementptr i8, ptr %t2198, i32 32
  store i8 32, ptr %t2231
  %t2232 = getelementptr i8, ptr %t2198, i32 33
  store i8 32, ptr %t2232
  %t2233 = getelementptr i8, ptr %t2198, i32 34
  store i8 32, ptr %t2233
  %t2234 = getelementptr i8, ptr %t2198, i32 35
  store i8 32, ptr %t2234
  %t2235 = getelementptr i8, ptr %t2198, i32 36
  store i8 32, ptr %t2235
  %t2236 = getelementptr i8, ptr %t2198, i32 37
  store i8 32, ptr %t2236
  %t2237 = alloca i32
  store i32 0, ptr %t2237
  br label %str_loop_cond368
str_loop_cond368:
  %t2238 = load i32, ptr %t2237
  %t2239 = icmp slt i32 %t2238, 38
  br i1 %t2239, label %str_loop_body369, label %str_loop_end373
str_loop_body369:
  %t2240 = icmp slt i32 %t2238, 38
  br i1 %t2240, label %str_copy370, label %str_pad371
str_copy370:
  %t2241 = getelementptr i8, ptr %t2198, i32 %t2238
  %t2242 = load i8, ptr %t2241
  %t2243 = getelementptr i8, ptr %t2197, i32 %t2238
  store i8 %t2242, ptr %t2243
  br label %str_loop_inc372
str_pad371:
  %t2244 = getelementptr i8, ptr %t2197, i32 %t2238
  store i8 32, ptr %t2244
  br label %str_loop_inc372
str_loop_inc372:
  %t2245 = add i32 %t2238, 1
  store i32 %t2245, ptr %t2237
  br label %str_loop_cond368
str_loop_end373:
  br label %do_prelude374
do_prelude374:
  store i32 1, ptr %t30
  %t2246 = icmp sle i32 1, 4
  %t2247 = icmp ne i32 1, 0
  br i1 %t2247, label %do_trip_range377, label %do_trip_zero_step378
do_trip_zero_step378:
  %t2248 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2248, i32 322, i32 7)
  %t2249 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t2249)
  call void @llvm.trap()
  unreachable
do_trip_range377:
  br i1 %t2246, label %do_trip_calc375, label %do_trip_empty376
do_trip_calc375:
  %t2250 = sub i32 4, 1
  %t2251 = add i32 %t2250, 1
  %t2252 = sdiv i32 %t2251, 1
  %t2253 = sext i32 %t2252 to i64
  br label %do_trip_done379
do_trip_empty376:
  br label %do_trip_done379
do_trip_done379:
  %t2254 = phi i64 [ %t2253, %do_trip_calc375 ], [ 0, %do_trip_empty376 ]
  br label %do_test380
do_test380:
  %t2255 = phi i64 [ 0, %do_trip_done379 ], [ %t2256, %do_inc381 ]
  %t2257 = icmp slt i64 %t2255, %t2254
  br i1 %t2257, label %bb220, label %bb223
bb220:
  %t2258 = load i32, ptr %t30
  %t2259 = sext i32 %t2258 to i64
  %t2260 = sub i64 %t2259, 1
  %t2261 = mul i64 %t2260, 1
  %t2262 = add i64 0, %t2261
  %t2263 = mul i64 %t2262, 38
  %t2264 = getelementptr i8, ptr %t6, i64 %t2263
  %t2265 = call i32 @col6forge_char_compare(ptr %t4, i32 38, ptr %t2264, i32 38)
  %t2266 = icmp eq i32 %t2265, 0
  br i1 %t2266, label %if_then382, label %bb221
if_then382:
  store i32 1, ptr %t29
  br label %bb221
bb221:
  %t2267 = load i32, ptr %t29
  %t2268 = sub i32 %t2267, 1
  %t2269 = icmp slt i32 %t2268, 0
  br i1 %t2269, label %L40101, label %arith_if_zero383
arith_if_zero383:
  %t2270 = icmp eq i32 %t2268, 0
  br i1 %t2270, label %L10100, label %L40101
L40101:
  br label %do_inc381
do_inc381:
  %t2271 = load i32, ptr %t30
  %t2272 = add i32 %t2271, 1
  store i32 %t2272, ptr %t30
  %t2256 = add i64 %t2255, 1
  br label %do_test380
bb223:
  br label %L20100
L10100:
  %t2273 = load i32, ptr %t17
  %t2274 = add i32 %t2273, 1
  store i32 %t2274, ptr %t17
  br label %bb225
bb225:
  %t2275 = load i32, ptr %t26
  %t2276 = load i32, ptr %t27
  %t2277 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t2278 = alloca i32, i32 1
  %t2279 = getelementptr i32, ptr %t2278, i32 0
  store i32 %t2276, ptr %t2279
  %t2280 = alloca ptr, i32 1
  %t2281 = getelementptr ptr, ptr %t2280, i32 0
  store ptr %t2279, ptr %t2281
  %t2282 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2275, ptr %t2277, ptr %t2280, ptr %t2282, i32 1, i32 0)
  br label %bb226
bb226:
  br label %L101
L20100:
  %t2283 = load i32, ptr %t18
  %t2284 = add i32 %t2283, 1
  store i32 %t2284, ptr %t18
  br label %bb228
bb228:
  %t2285 = alloca i8, i32 38
  %t2286 = getelementptr i8, ptr %t2285, i32 0
  store i8 32, ptr %t2286
  %t2287 = getelementptr i8, ptr %t2285, i32 1
  store i8 32, ptr %t2287
  %t2288 = getelementptr i8, ptr %t2285, i32 2
  store i8 32, ptr %t2288
  %t2289 = getelementptr i8, ptr %t2285, i32 3
  store i8 50, ptr %t2289
  %t2290 = getelementptr i8, ptr %t2285, i32 4
  store i8 51, ptr %t2290
  %t2291 = getelementptr i8, ptr %t2285, i32 5
  store i8 32, ptr %t2291
  %t2292 = getelementptr i8, ptr %t2285, i32 6
  store i8 32, ptr %t2292
  %t2293 = getelementptr i8, ptr %t2285, i32 7
  store i8 32, ptr %t2293
  %t2294 = getelementptr i8, ptr %t2285, i32 8
  store i8 50, ptr %t2294
  %t2295 = getelementptr i8, ptr %t2285, i32 9
  store i8 51, ptr %t2295
  %t2296 = getelementptr i8, ptr %t2285, i32 10
  store i8 46, ptr %t2296
  %t2297 = getelementptr i8, ptr %t2285, i32 11
  store i8 51, ptr %t2297
  %t2298 = getelementptr i8, ptr %t2285, i32 12
  store i8 52, ptr %t2298
  %t2299 = getelementptr i8, ptr %t2285, i32 13
  store i8 53, ptr %t2299
  %t2300 = getelementptr i8, ptr %t2285, i32 14
  store i8 32, ptr %t2300
  %t2301 = getelementptr i8, ptr %t2285, i32 15
  store i8 32, ptr %t2301
  %t2302 = getelementptr i8, ptr %t2285, i32 16
  store i8 32, ptr %t2302
  %t2303 = getelementptr i8, ptr %t2285, i32 17
  store i8 32, ptr %t2303
  %t2304 = getelementptr i8, ptr %t2285, i32 18
  store i8 32, ptr %t2304
  %t2305 = getelementptr i8, ptr %t2285, i32 19
  store i8 84, ptr %t2305
  %t2306 = getelementptr i8, ptr %t2285, i32 20
  store i8 32, ptr %t2306
  %t2307 = getelementptr i8, ptr %t2285, i32 21
  store i8 69, ptr %t2307
  %t2308 = getelementptr i8, ptr %t2285, i32 22
  store i8 78, ptr %t2308
  %t2309 = getelementptr i8, ptr %t2285, i32 23
  store i8 68, ptr %t2309
  %t2310 = getelementptr i8, ptr %t2285, i32 24
  store i8 83, ptr %t2310
  %t2311 = getelementptr i8, ptr %t2285, i32 25
  store i8 32, ptr %t2311
  %t2312 = getelementptr i8, ptr %t2285, i32 26
  store i8 32, ptr %t2312
  %t2313 = getelementptr i8, ptr %t2285, i32 27
  store i8 32, ptr %t2313
  %t2314 = getelementptr i8, ptr %t2285, i32 28
  store i8 32, ptr %t2314
  %t2315 = getelementptr i8, ptr %t2285, i32 29
  store i8 32, ptr %t2315
  %t2316 = getelementptr i8, ptr %t2285, i32 30
  store i8 32, ptr %t2316
  %t2317 = getelementptr i8, ptr %t2285, i32 31
  store i8 32, ptr %t2317
  %t2318 = getelementptr i8, ptr %t2285, i32 32
  store i8 32, ptr %t2318
  %t2319 = getelementptr i8, ptr %t2285, i32 33
  store i8 32, ptr %t2319
  %t2320 = getelementptr i8, ptr %t2285, i32 34
  store i8 32, ptr %t2320
  %t2321 = getelementptr i8, ptr %t2285, i32 35
  store i8 32, ptr %t2321
  %t2322 = getelementptr i8, ptr %t2285, i32 36
  store i8 32, ptr %t2322
  %t2323 = getelementptr i8, ptr %t2285, i32 37
  store i8 32, ptr %t2323
  %t2324 = alloca i32
  store i32 0, ptr %t2324
  br label %str_loop_cond384
str_loop_cond384:
  %t2325 = load i32, ptr %t2324
  %t2326 = icmp slt i32 %t2325, 38
  br i1 %t2326, label %str_loop_body385, label %str_loop_end389
str_loop_body385:
  %t2327 = icmp slt i32 %t2325, 38
  br i1 %t2327, label %str_copy386, label %str_pad387
str_copy386:
  %t2328 = getelementptr i8, ptr %t2285, i32 %t2325
  %t2329 = load i8, ptr %t2328
  %t2330 = getelementptr i8, ptr %t5, i32 %t2325
  store i8 %t2329, ptr %t2330
  br label %str_loop_inc388
str_pad387:
  %t2331 = getelementptr i8, ptr %t5, i32 %t2325
  store i8 32, ptr %t2331
  br label %str_loop_inc388
str_loop_inc388:
  %t2332 = add i32 %t2325, 1
  store i32 %t2332, ptr %t2324
  br label %str_loop_cond384
str_loop_end389:
  %t2333 = alloca i8, i32 29
  %t2334 = getelementptr i8, ptr %t2333, i32 0
  store i8 67, ptr %t2334
  %t2335 = getelementptr i8, ptr %t2333, i32 1
  store i8 79, ptr %t2335
  %t2336 = getelementptr i8, ptr %t2333, i32 2
  store i8 77, ptr %t2336
  %t2337 = getelementptr i8, ptr %t2333, i32 3
  store i8 80, ptr %t2337
  %t2338 = getelementptr i8, ptr %t2333, i32 4
  store i8 85, ptr %t2338
  %t2339 = getelementptr i8, ptr %t2333, i32 5
  store i8 84, ptr %t2339
  %t2340 = getelementptr i8, ptr %t2333, i32 6
  store i8 69, ptr %t2340
  %t2341 = getelementptr i8, ptr %t2333, i32 7
  store i8 68, ptr %t2341
  %t2342 = getelementptr i8, ptr %t2333, i32 8
  store i8 32, ptr %t2342
  %t2343 = getelementptr i8, ptr %t2333, i32 9
  store i8 86, ptr %t2343
  %t2344 = getelementptr i8, ptr %t2333, i32 10
  store i8 65, ptr %t2344
  %t2345 = getelementptr i8, ptr %t2333, i32 11
  store i8 76, ptr %t2345
  %t2346 = getelementptr i8, ptr %t2333, i32 12
  store i8 85, ptr %t2346
  %t2347 = getelementptr i8, ptr %t2333, i32 13
  store i8 69, ptr %t2347
  %t2348 = getelementptr i8, ptr %t2333, i32 14
  store i8 32, ptr %t2348
  %t2349 = getelementptr i8, ptr %t2333, i32 15
  store i8 78, ptr %t2349
  %t2350 = getelementptr i8, ptr %t2333, i32 16
  store i8 79, ptr %t2350
  %t2351 = getelementptr i8, ptr %t2333, i32 17
  store i8 84, ptr %t2351
  %t2352 = getelementptr i8, ptr %t2333, i32 18
  store i8 32, ptr %t2352
  %t2353 = getelementptr i8, ptr %t2333, i32 19
  store i8 67, ptr %t2353
  %t2354 = getelementptr i8, ptr %t2333, i32 20
  store i8 79, ptr %t2354
  %t2355 = getelementptr i8, ptr %t2333, i32 21
  store i8 78, ptr %t2355
  %t2356 = getelementptr i8, ptr %t2333, i32 22
  store i8 83, ptr %t2356
  %t2357 = getelementptr i8, ptr %t2333, i32 23
  store i8 73, ptr %t2357
  %t2358 = getelementptr i8, ptr %t2333, i32 24
  store i8 83, ptr %t2358
  %t2359 = getelementptr i8, ptr %t2333, i32 25
  store i8 84, ptr %t2359
  %t2360 = getelementptr i8, ptr %t2333, i32 26
  store i8 69, ptr %t2360
  %t2361 = getelementptr i8, ptr %t2333, i32 27
  store i8 78, ptr %t2361
  %t2362 = getelementptr i8, ptr %t2333, i32 28
  store i8 84, ptr %t2362
  %t2363 = alloca i32
  store i32 0, ptr %t2363
  br label %str_loop_cond390
str_loop_cond390:
  %t2364 = load i32, ptr %t2363
  %t2365 = icmp slt i32 %t2364, 31
  br i1 %t2365, label %str_loop_body391, label %str_loop_end395
str_loop_body391:
  %t2366 = icmp slt i32 %t2364, 29
  br i1 %t2366, label %str_copy392, label %str_pad393
str_copy392:
  %t2367 = getelementptr i8, ptr %t2333, i32 %t2364
  %t2368 = load i8, ptr %t2367
  %t2369 = getelementptr i8, ptr %t15, i32 %t2364
  store i8 %t2368, ptr %t2369
  br label %str_loop_inc394
str_pad393:
  %t2370 = getelementptr i8, ptr %t15, i32 %t2364
  store i8 32, ptr %t2370
  br label %str_loop_inc394
str_loop_inc394:
  %t2371 = add i32 %t2364, 1
  store i32 %t2371, ptr %t2363
  br label %str_loop_cond390
str_loop_end395:
  %t2372 = load i32, ptr %t26
  %t2373 = load i32, ptr %t27
  %t2374 = load i32, ptr %t27
  %t2375 = getelementptr [56 x i8], ptr @str18, i32 0, i32 0
  %t2376 = alloca i32, i32 3
  %t2377 = getelementptr i32, ptr %t2376, i32 0
  store i32 %t2374, ptr %t2377
  %t2378 = getelementptr i32, ptr %t2376, i32 1
  store i32 31, ptr %t2378
  %t2379 = getelementptr i32, ptr %t2376, i32 2
  store i32 31, ptr %t2379
  %t2380 = alloca ptr, i32 4
  %t2381 = getelementptr ptr, ptr %t2380, i32 0
  store ptr %t2377, ptr %t2381
  %t2382 = getelementptr ptr, ptr %t2380, i32 1
  store ptr %t2378, ptr %t2382
  %t2383 = getelementptr ptr, ptr %t2380, i32 2
  store ptr %t2379, ptr %t2383
  %t2384 = getelementptr ptr, ptr %t2380, i32 3
  store ptr %t15, ptr %t2384
  %t2385 = getelementptr [5 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2372, ptr %t2375, ptr %t2380, ptr %t2385, i32 4, i32 0)
  br label %bb231
bb231:
  %t2386 = alloca i8, i32 30
  %t2387 = getelementptr i8, ptr %t2386, i32 0
  store i8 87, ptr %t2387
  %t2388 = getelementptr i8, ptr %t2386, i32 1
  store i8 73, ptr %t2388
  %t2389 = getelementptr i8, ptr %t2386, i32 2
  store i8 84, ptr %t2389
  %t2390 = getelementptr i8, ptr %t2386, i32 3
  store i8 72, ptr %t2390
  %t2391 = getelementptr i8, ptr %t2386, i32 4
  store i8 32, ptr %t2391
  %t2392 = getelementptr i8, ptr %t2386, i32 5
  store i8 80, ptr %t2392
  %t2393 = getelementptr i8, ptr %t2386, i32 6
  store i8 69, ptr %t2393
  %t2394 = getelementptr i8, ptr %t2386, i32 7
  store i8 82, ptr %t2394
  %t2395 = getelementptr i8, ptr %t2386, i32 8
  store i8 77, ptr %t2395
  %t2396 = getelementptr i8, ptr %t2386, i32 9
  store i8 73, ptr %t2396
  %t2397 = getelementptr i8, ptr %t2386, i32 10
  store i8 83, ptr %t2397
  %t2398 = getelementptr i8, ptr %t2386, i32 11
  store i8 83, ptr %t2398
  %t2399 = getelementptr i8, ptr %t2386, i32 12
  store i8 73, ptr %t2399
  %t2400 = getelementptr i8, ptr %t2386, i32 13
  store i8 66, ptr %t2400
  %t2401 = getelementptr i8, ptr %t2386, i32 14
  store i8 76, ptr %t2401
  %t2402 = getelementptr i8, ptr %t2386, i32 15
  store i8 69, ptr %t2402
  %t2403 = getelementptr i8, ptr %t2386, i32 16
  store i8 32, ptr %t2403
  %t2404 = getelementptr i8, ptr %t2386, i32 17
  store i8 79, ptr %t2404
  %t2405 = getelementptr i8, ptr %t2386, i32 18
  store i8 80, ptr %t2405
  %t2406 = getelementptr i8, ptr %t2386, i32 19
  store i8 84, ptr %t2406
  %t2407 = getelementptr i8, ptr %t2386, i32 20
  store i8 73, ptr %t2407
  %t2408 = getelementptr i8, ptr %t2386, i32 21
  store i8 79, ptr %t2408
  %t2409 = getelementptr i8, ptr %t2386, i32 22
  store i8 78, ptr %t2409
  %t2410 = getelementptr i8, ptr %t2386, i32 23
  store i8 83, ptr %t2410
  %t2411 = getelementptr i8, ptr %t2386, i32 24
  store i8 32, ptr %t2411
  %t2412 = getelementptr i8, ptr %t2386, i32 25
  store i8 65, ptr %t2412
  %t2413 = getelementptr i8, ptr %t2386, i32 26
  store i8 66, ptr %t2413
  %t2414 = getelementptr i8, ptr %t2386, i32 27
  store i8 79, ptr %t2414
  %t2415 = getelementptr i8, ptr %t2386, i32 28
  store i8 86, ptr %t2415
  %t2416 = getelementptr i8, ptr %t2386, i32 29
  store i8 69, ptr %t2416
  %t2417 = alloca i32
  store i32 0, ptr %t2417
  br label %str_loop_cond396
str_loop_cond396:
  %t2418 = load i32, ptr %t2417
  %t2419 = icmp slt i32 %t2418, 31
  br i1 %t2419, label %str_loop_body397, label %str_loop_end401
str_loop_body397:
  %t2420 = icmp slt i32 %t2418, 30
  br i1 %t2420, label %str_copy398, label %str_pad399
str_copy398:
  %t2421 = getelementptr i8, ptr %t2386, i32 %t2418
  %t2422 = load i8, ptr %t2421
  %t2423 = getelementptr i8, ptr %t15, i32 %t2418
  store i8 %t2422, ptr %t2423
  br label %str_loop_inc400
str_pad399:
  %t2424 = getelementptr i8, ptr %t15, i32 %t2418
  store i8 32, ptr %t2424
  br label %str_loop_inc400
str_loop_inc400:
  %t2425 = add i32 %t2418, 1
  store i32 %t2425, ptr %t2417
  br label %str_loop_cond396
str_loop_end401:
  %t2426 = load i32, ptr %t26
  %t2427 = getelementptr [56 x i8], ptr @str20, i32 0, i32 0
  %t2428 = alloca i32, i32 2
  %t2429 = getelementptr i32, ptr %t2428, i32 0
  store i32 31, ptr %t2429
  %t2430 = getelementptr i32, ptr %t2428, i32 1
  store i32 31, ptr %t2430
  %t2431 = alloca ptr, i32 3
  %t2432 = getelementptr ptr, ptr %t2431, i32 0
  store ptr %t2429, ptr %t2432
  %t2433 = getelementptr ptr, ptr %t2431, i32 1
  store ptr %t2430, ptr %t2433
  %t2434 = getelementptr ptr, ptr %t2431, i32 2
  store ptr %t15, ptr %t2434
  %t2435 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2426, ptr %t2427, ptr %t2431, ptr %t2435, i32 3, i32 0)
  br label %bb233
bb233:
  %t2436 = load i32, ptr %t26
  %t2437 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t2438 = alloca i32, i32 2
  %t2439 = getelementptr i32, ptr %t2438, i32 0
  store i32 21, ptr %t2439
  %t2440 = getelementptr i32, ptr %t2438, i32 1
  store i32 21, ptr %t2440
  %t2441 = alloca ptr, i32 3
  %t2442 = getelementptr ptr, ptr %t2441, i32 0
  store ptr %t2439, ptr %t2442
  %t2443 = getelementptr ptr, ptr %t2441, i32 1
  store ptr %t2440, ptr %t2443
  %t2444 = getelementptr ptr, ptr %t2441, i32 2
  store ptr %t4, ptr %t2444
  %t2445 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2436, ptr %t2437, ptr %t2441, ptr %t2445, i32 3, i32 0)
  br label %bb234
bb234:
  %t2446 = load i32, ptr %t26
  %t2447 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t2448 = alloca i32, i32 2
  %t2449 = getelementptr i32, ptr %t2448, i32 0
  store i32 21, ptr %t2449
  %t2450 = getelementptr i32, ptr %t2448, i32 1
  store i32 21, ptr %t2450
  %t2451 = alloca ptr, i32 3
  %t2452 = getelementptr ptr, ptr %t2451, i32 0
  store ptr %t2449, ptr %t2452
  %t2453 = getelementptr ptr, ptr %t2451, i32 1
  store ptr %t2450, ptr %t2453
  %t2454 = getelementptr ptr, ptr %t2451, i32 2
  store ptr %t5, ptr %t2454
  %t2455 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2446, ptr %t2447, ptr %t2451, ptr %t2455, i32 3, i32 0)
  br label %L101
L101:
  br label %bb236
bb236:
  store i32 11, ptr %t27
  %t2456 = alloca i8, i32 38
  %t2457 = getelementptr i8, ptr %t2456, i32 0
  store i8 88, ptr %t2457
  %t2458 = getelementptr i8, ptr %t2456, i32 1
  store i8 88, ptr %t2458
  %t2459 = getelementptr i8, ptr %t2456, i32 2
  store i8 88, ptr %t2459
  %t2460 = getelementptr i8, ptr %t2456, i32 3
  store i8 88, ptr %t2460
  %t2461 = getelementptr i8, ptr %t2456, i32 4
  store i8 88, ptr %t2461
  %t2462 = getelementptr i8, ptr %t2456, i32 5
  store i8 88, ptr %t2462
  %t2463 = getelementptr i8, ptr %t2456, i32 6
  store i8 88, ptr %t2463
  %t2464 = getelementptr i8, ptr %t2456, i32 7
  store i8 88, ptr %t2464
  %t2465 = getelementptr i8, ptr %t2456, i32 8
  store i8 88, ptr %t2465
  %t2466 = getelementptr i8, ptr %t2456, i32 9
  store i8 88, ptr %t2466
  %t2467 = getelementptr i8, ptr %t2456, i32 10
  store i8 88, ptr %t2467
  %t2468 = getelementptr i8, ptr %t2456, i32 11
  store i8 88, ptr %t2468
  %t2469 = getelementptr i8, ptr %t2456, i32 12
  store i8 88, ptr %t2469
  %t2470 = getelementptr i8, ptr %t2456, i32 13
  store i8 88, ptr %t2470
  %t2471 = getelementptr i8, ptr %t2456, i32 14
  store i8 88, ptr %t2471
  %t2472 = getelementptr i8, ptr %t2456, i32 15
  store i8 88, ptr %t2472
  %t2473 = getelementptr i8, ptr %t2456, i32 16
  store i8 88, ptr %t2473
  %t2474 = getelementptr i8, ptr %t2456, i32 17
  store i8 88, ptr %t2474
  %t2475 = getelementptr i8, ptr %t2456, i32 18
  store i8 88, ptr %t2475
  %t2476 = getelementptr i8, ptr %t2456, i32 19
  store i8 88, ptr %t2476
  %t2477 = getelementptr i8, ptr %t2456, i32 20
  store i8 88, ptr %t2477
  %t2478 = getelementptr i8, ptr %t2456, i32 21
  store i8 88, ptr %t2478
  %t2479 = getelementptr i8, ptr %t2456, i32 22
  store i8 88, ptr %t2479
  %t2480 = getelementptr i8, ptr %t2456, i32 23
  store i8 88, ptr %t2480
  %t2481 = getelementptr i8, ptr %t2456, i32 24
  store i8 88, ptr %t2481
  %t2482 = getelementptr i8, ptr %t2456, i32 25
  store i8 88, ptr %t2482
  %t2483 = getelementptr i8, ptr %t2456, i32 26
  store i8 88, ptr %t2483
  %t2484 = getelementptr i8, ptr %t2456, i32 27
  store i8 88, ptr %t2484
  %t2485 = getelementptr i8, ptr %t2456, i32 28
  store i8 88, ptr %t2485
  %t2486 = getelementptr i8, ptr %t2456, i32 29
  store i8 88, ptr %t2486
  %t2487 = getelementptr i8, ptr %t2456, i32 30
  store i8 88, ptr %t2487
  %t2488 = getelementptr i8, ptr %t2456, i32 31
  store i8 88, ptr %t2488
  %t2489 = getelementptr i8, ptr %t2456, i32 32
  store i8 88, ptr %t2489
  %t2490 = getelementptr i8, ptr %t2456, i32 33
  store i8 88, ptr %t2490
  %t2491 = getelementptr i8, ptr %t2456, i32 34
  store i8 88, ptr %t2491
  %t2492 = getelementptr i8, ptr %t2456, i32 35
  store i8 88, ptr %t2492
  %t2493 = getelementptr i8, ptr %t2456, i32 36
  store i8 88, ptr %t2493
  %t2494 = getelementptr i8, ptr %t2456, i32 37
  store i8 88, ptr %t2494
  %t2495 = alloca i32
  store i32 0, ptr %t2495
  br label %str_loop_cond402
str_loop_cond402:
  %t2496 = load i32, ptr %t2495
  %t2497 = icmp slt i32 %t2496, 38
  br i1 %t2497, label %str_loop_body403, label %str_loop_end407
str_loop_body403:
  %t2498 = icmp slt i32 %t2496, 38
  br i1 %t2498, label %str_copy404, label %str_pad405
str_copy404:
  %t2499 = getelementptr i8, ptr %t2456, i32 %t2496
  %t2500 = load i8, ptr %t2499
  %t2501 = getelementptr i8, ptr %t4, i32 %t2496
  store i8 %t2500, ptr %t2501
  br label %str_loop_inc406
str_pad405:
  %t2502 = getelementptr i8, ptr %t4, i32 %t2496
  store i8 32, ptr %t2502
  br label %str_loop_inc406
str_loop_inc406:
  %t2503 = add i32 %t2496, 1
  store i32 %t2503, ptr %t2495
  br label %str_loop_cond402
str_loop_end407:
  store float 2.345599937438965e1, ptr %t31
  %t2504 = zext i1 0 to i32
  store i32 %t2504, ptr %t0
  store i32 98, ptr %t28
  %t2505 = alloca i8, i32 5
  %t2506 = getelementptr i8, ptr %t2505, i32 0
  store i8 89, ptr %t2506
  %t2507 = getelementptr i8, ptr %t2505, i32 1
  store i8 79, ptr %t2507
  %t2508 = getelementptr i8, ptr %t2505, i32 2
  store i8 85, ptr %t2508
  %t2509 = getelementptr i8, ptr %t2505, i32 3
  store i8 82, ptr %t2509
  %t2510 = getelementptr i8, ptr %t2505, i32 4
  store i8 83, ptr %t2510
  %t2511 = alloca i32
  store i32 0, ptr %t2511
  br label %str_loop_cond408
str_loop_cond408:
  %t2512 = load i32, ptr %t2511
  %t2513 = icmp slt i32 %t2512, 5
  br i1 %t2513, label %str_loop_body409, label %str_loop_end413
str_loop_body409:
  %t2514 = icmp slt i32 %t2512, 5
  br i1 %t2514, label %str_copy410, label %str_pad411
str_copy410:
  %t2515 = getelementptr i8, ptr %t2505, i32 %t2512
  %t2516 = load i8, ptr %t2515
  %t2517 = getelementptr i8, ptr %t2, i32 %t2512
  store i8 %t2516, ptr %t2517
  br label %str_loop_inc412
str_pad411:
  %t2518 = getelementptr i8, ptr %t2, i32 %t2512
  store i8 32, ptr %t2518
  br label %str_loop_inc412
str_loop_inc412:
  %t2519 = add i32 %t2512, 1
  store i32 %t2519, ptr %t2511
  br label %str_loop_cond408
str_loop_end413:
  %t2520 = load float, ptr %t31
  %t2521 = load i32, ptr %t0
  %t2522 = trunc i32 %t2521 to i1
  %t2523 = load i32, ptr %t28
  %t2524 = fpext float %t2520 to double
  %t2525 = call ptr @col6forge_fmt_f(i32 7, i32 3, i32 0, double %t2524)
  %t2526 = select i1 %t2522, i32 84, i32 70
  %t2527 = getelementptr [45 x i8], ptr @str34, i32 0, i32 0
  %t2528 = alloca i32, i32 4
  %t2529 = getelementptr i32, ptr %t2528, i32 0
  store i32 %t2526, ptr %t2529
  %t2530 = getelementptr i32, ptr %t2528, i32 1
  store i32 %t2523, ptr %t2530
  %t2531 = getelementptr i32, ptr %t2528, i32 2
  store i32 5, ptr %t2531
  %t2532 = getelementptr i32, ptr %t2528, i32 3
  store i32 5, ptr %t2532
  %t2533 = alloca ptr, i32 6
  %t2534 = getelementptr ptr, ptr %t2533, i32 0
  store ptr %t2525, ptr %t2534
  %t2535 = getelementptr ptr, ptr %t2533, i32 1
  store ptr %t2529, ptr %t2535
  %t2536 = getelementptr ptr, ptr %t2533, i32 2
  store ptr %t2530, ptr %t2536
  %t2537 = getelementptr ptr, ptr %t2533, i32 3
  store ptr %t2531, ptr %t2537
  %t2538 = getelementptr ptr, ptr %t2533, i32 4
  store ptr %t2532, ptr %t2538
  %t2539 = getelementptr ptr, ptr %t2533, i32 5
  store ptr %t2, ptr %t2539
  %t2540 = getelementptr [7 x i8], ptr @str35, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t4, i32 38, i32 1, ptr %t2527, ptr %t2533, ptr %t2540, i32 6)
  br label %L39112
L39112:
  br label %bb244
bb244:
  store i32 0, ptr %t29
  %t2541 = sext i32 1 to i64
  %t2542 = sub i64 %t2541, 1
  %t2543 = mul i64 %t2542, 1
  %t2544 = add i64 0, %t2543
  %t2545 = mul i64 %t2544, 38
  %t2546 = getelementptr i8, ptr %t6, i64 %t2545
  %t2547 = alloca i8, i32 38
  %t2548 = getelementptr i8, ptr %t2547, i32 0
  store i8 32, ptr %t2548
  %t2549 = getelementptr i8, ptr %t2547, i32 1
  store i8 50, ptr %t2549
  %t2550 = getelementptr i8, ptr %t2547, i32 2
  store i8 51, ptr %t2550
  %t2551 = getelementptr i8, ptr %t2547, i32 3
  store i8 46, ptr %t2551
  %t2552 = getelementptr i8, ptr %t2547, i32 4
  store i8 52, ptr %t2552
  %t2553 = getelementptr i8, ptr %t2547, i32 5
  store i8 53, ptr %t2553
  %t2554 = getelementptr i8, ptr %t2547, i32 6
  store i8 54, ptr %t2554
  %t2555 = getelementptr i8, ptr %t2547, i32 7
  store i8 32, ptr %t2555
  %t2556 = getelementptr i8, ptr %t2547, i32 8
  store i8 32, ptr %t2556
  %t2557 = getelementptr i8, ptr %t2547, i32 9
  store i8 32, ptr %t2557
  %t2558 = getelementptr i8, ptr %t2547, i32 10
  store i8 32, ptr %t2558
  %t2559 = getelementptr i8, ptr %t2547, i32 11
  store i8 32, ptr %t2559
  %t2560 = getelementptr i8, ptr %t2547, i32 12
  store i8 70, ptr %t2560
  %t2561 = getelementptr i8, ptr %t2547, i32 13
  store i8 32, ptr %t2561
  %t2562 = getelementptr i8, ptr %t2547, i32 14
  store i8 32, ptr %t2562
  %t2563 = getelementptr i8, ptr %t2547, i32 15
  store i8 32, ptr %t2563
  %t2564 = getelementptr i8, ptr %t2547, i32 16
  store i8 32, ptr %t2564
  %t2565 = getelementptr i8, ptr %t2547, i32 17
  store i8 57, ptr %t2565
  %t2566 = getelementptr i8, ptr %t2547, i32 18
  store i8 56, ptr %t2566
  %t2567 = getelementptr i8, ptr %t2547, i32 19
  store i8 32, ptr %t2567
  %t2568 = getelementptr i8, ptr %t2547, i32 20
  store i8 89, ptr %t2568
  %t2569 = getelementptr i8, ptr %t2547, i32 21
  store i8 79, ptr %t2569
  %t2570 = getelementptr i8, ptr %t2547, i32 22
  store i8 85, ptr %t2570
  %t2571 = getelementptr i8, ptr %t2547, i32 23
  store i8 82, ptr %t2571
  %t2572 = getelementptr i8, ptr %t2547, i32 24
  store i8 83, ptr %t2572
  %t2573 = getelementptr i8, ptr %t2547, i32 25
  store i8 32, ptr %t2573
  %t2574 = getelementptr i8, ptr %t2547, i32 26
  store i8 80, ptr %t2574
  %t2575 = getelementptr i8, ptr %t2547, i32 27
  store i8 82, ptr %t2575
  %t2576 = getelementptr i8, ptr %t2547, i32 28
  store i8 79, ptr %t2576
  %t2577 = getelementptr i8, ptr %t2547, i32 29
  store i8 71, ptr %t2577
  %t2578 = getelementptr i8, ptr %t2547, i32 30
  store i8 82, ptr %t2578
  %t2579 = getelementptr i8, ptr %t2547, i32 31
  store i8 65, ptr %t2579
  %t2580 = getelementptr i8, ptr %t2547, i32 32
  store i8 77, ptr %t2580
  %t2581 = getelementptr i8, ptr %t2547, i32 33
  store i8 83, ptr %t2581
  %t2582 = getelementptr i8, ptr %t2547, i32 34
  store i8 32, ptr %t2582
  %t2583 = getelementptr i8, ptr %t2547, i32 35
  store i8 79, ptr %t2583
  %t2584 = getelementptr i8, ptr %t2547, i32 36
  store i8 78, ptr %t2584
  %t2585 = getelementptr i8, ptr %t2547, i32 37
  store i8 69, ptr %t2585
  %t2586 = alloca i32
  store i32 0, ptr %t2586
  br label %str_loop_cond414
str_loop_cond414:
  %t2587 = load i32, ptr %t2586
  %t2588 = icmp slt i32 %t2587, 38
  br i1 %t2588, label %str_loop_body415, label %str_loop_end419
str_loop_body415:
  %t2589 = icmp slt i32 %t2587, 38
  br i1 %t2589, label %str_copy416, label %str_pad417
str_copy416:
  %t2590 = getelementptr i8, ptr %t2547, i32 %t2587
  %t2591 = load i8, ptr %t2590
  %t2592 = getelementptr i8, ptr %t2546, i32 %t2587
  store i8 %t2591, ptr %t2592
  br label %str_loop_inc418
str_pad417:
  %t2593 = getelementptr i8, ptr %t2546, i32 %t2587
  store i8 32, ptr %t2593
  br label %str_loop_inc418
str_loop_inc418:
  %t2594 = add i32 %t2587, 1
  store i32 %t2594, ptr %t2586
  br label %str_loop_cond414
str_loop_end419:
  %t2595 = sext i32 2 to i64
  %t2596 = sub i64 %t2595, 1
  %t2597 = mul i64 %t2596, 1
  %t2598 = add i64 0, %t2597
  %t2599 = mul i64 %t2598, 38
  %t2600 = getelementptr i8, ptr %t6, i64 %t2599
  %t2601 = alloca i8, i32 38
  %t2602 = getelementptr i8, ptr %t2601, i32 0
  store i8 43, ptr %t2602
  %t2603 = getelementptr i8, ptr %t2601, i32 1
  store i8 50, ptr %t2603
  %t2604 = getelementptr i8, ptr %t2601, i32 2
  store i8 51, ptr %t2604
  %t2605 = getelementptr i8, ptr %t2601, i32 3
  store i8 46, ptr %t2605
  %t2606 = getelementptr i8, ptr %t2601, i32 4
  store i8 52, ptr %t2606
  %t2607 = getelementptr i8, ptr %t2601, i32 5
  store i8 53, ptr %t2607
  %t2608 = getelementptr i8, ptr %t2601, i32 6
  store i8 54, ptr %t2608
  %t2609 = getelementptr i8, ptr %t2601, i32 7
  store i8 32, ptr %t2609
  %t2610 = getelementptr i8, ptr %t2601, i32 8
  store i8 32, ptr %t2610
  %t2611 = getelementptr i8, ptr %t2601, i32 9
  store i8 32, ptr %t2611
  %t2612 = getelementptr i8, ptr %t2601, i32 10
  store i8 32, ptr %t2612
  %t2613 = getelementptr i8, ptr %t2601, i32 11
  store i8 32, ptr %t2613
  %t2614 = getelementptr i8, ptr %t2601, i32 12
  store i8 70, ptr %t2614
  %t2615 = getelementptr i8, ptr %t2601, i32 13
  store i8 32, ptr %t2615
  %t2616 = getelementptr i8, ptr %t2601, i32 14
  store i8 32, ptr %t2616
  %t2617 = getelementptr i8, ptr %t2601, i32 15
  store i8 32, ptr %t2617
  %t2618 = getelementptr i8, ptr %t2601, i32 16
  store i8 43, ptr %t2618
  %t2619 = getelementptr i8, ptr %t2601, i32 17
  store i8 57, ptr %t2619
  %t2620 = getelementptr i8, ptr %t2601, i32 18
  store i8 56, ptr %t2620
  %t2621 = getelementptr i8, ptr %t2601, i32 19
  store i8 32, ptr %t2621
  %t2622 = getelementptr i8, ptr %t2601, i32 20
  store i8 89, ptr %t2622
  %t2623 = getelementptr i8, ptr %t2601, i32 21
  store i8 79, ptr %t2623
  %t2624 = getelementptr i8, ptr %t2601, i32 22
  store i8 85, ptr %t2624
  %t2625 = getelementptr i8, ptr %t2601, i32 23
  store i8 82, ptr %t2625
  %t2626 = getelementptr i8, ptr %t2601, i32 24
  store i8 83, ptr %t2626
  %t2627 = getelementptr i8, ptr %t2601, i32 25
  store i8 32, ptr %t2627
  %t2628 = getelementptr i8, ptr %t2601, i32 26
  store i8 80, ptr %t2628
  %t2629 = getelementptr i8, ptr %t2601, i32 27
  store i8 82, ptr %t2629
  %t2630 = getelementptr i8, ptr %t2601, i32 28
  store i8 79, ptr %t2630
  %t2631 = getelementptr i8, ptr %t2601, i32 29
  store i8 71, ptr %t2631
  %t2632 = getelementptr i8, ptr %t2601, i32 30
  store i8 82, ptr %t2632
  %t2633 = getelementptr i8, ptr %t2601, i32 31
  store i8 65, ptr %t2633
  %t2634 = getelementptr i8, ptr %t2601, i32 32
  store i8 77, ptr %t2634
  %t2635 = getelementptr i8, ptr %t2601, i32 33
  store i8 83, ptr %t2635
  %t2636 = getelementptr i8, ptr %t2601, i32 34
  store i8 32, ptr %t2636
  %t2637 = getelementptr i8, ptr %t2601, i32 35
  store i8 79, ptr %t2637
  %t2638 = getelementptr i8, ptr %t2601, i32 36
  store i8 78, ptr %t2638
  %t2639 = getelementptr i8, ptr %t2601, i32 37
  store i8 69, ptr %t2639
  %t2640 = alloca i32
  store i32 0, ptr %t2640
  br label %str_loop_cond420
str_loop_cond420:
  %t2641 = load i32, ptr %t2640
  %t2642 = icmp slt i32 %t2641, 38
  br i1 %t2642, label %str_loop_body421, label %str_loop_end425
str_loop_body421:
  %t2643 = icmp slt i32 %t2641, 38
  br i1 %t2643, label %str_copy422, label %str_pad423
str_copy422:
  %t2644 = getelementptr i8, ptr %t2601, i32 %t2641
  %t2645 = load i8, ptr %t2644
  %t2646 = getelementptr i8, ptr %t2600, i32 %t2641
  store i8 %t2645, ptr %t2646
  br label %str_loop_inc424
str_pad423:
  %t2647 = getelementptr i8, ptr %t2600, i32 %t2641
  store i8 32, ptr %t2647
  br label %str_loop_inc424
str_loop_inc424:
  %t2648 = add i32 %t2641, 1
  store i32 %t2648, ptr %t2640
  br label %str_loop_cond420
str_loop_end425:
  %t2649 = sext i32 3 to i64
  %t2650 = sub i64 %t2649, 1
  %t2651 = mul i64 %t2650, 1
  %t2652 = add i64 0, %t2651
  %t2653 = mul i64 %t2652, 38
  %t2654 = getelementptr i8, ptr %t6, i64 %t2653
  %t2655 = alloca i8, i32 38
  %t2656 = getelementptr i8, ptr %t2655, i32 0
  store i8 32, ptr %t2656
  %t2657 = getelementptr i8, ptr %t2655, i32 1
  store i8 50, ptr %t2657
  %t2658 = getelementptr i8, ptr %t2655, i32 2
  store i8 51, ptr %t2658
  %t2659 = getelementptr i8, ptr %t2655, i32 3
  store i8 46, ptr %t2659
  %t2660 = getelementptr i8, ptr %t2655, i32 4
  store i8 52, ptr %t2660
  %t2661 = getelementptr i8, ptr %t2655, i32 5
  store i8 53, ptr %t2661
  %t2662 = getelementptr i8, ptr %t2655, i32 6
  store i8 54, ptr %t2662
  %t2663 = getelementptr i8, ptr %t2655, i32 7
  store i8 32, ptr %t2663
  %t2664 = getelementptr i8, ptr %t2655, i32 8
  store i8 32, ptr %t2664
  %t2665 = getelementptr i8, ptr %t2655, i32 9
  store i8 32, ptr %t2665
  %t2666 = getelementptr i8, ptr %t2655, i32 10
  store i8 32, ptr %t2666
  %t2667 = getelementptr i8, ptr %t2655, i32 11
  store i8 32, ptr %t2667
  %t2668 = getelementptr i8, ptr %t2655, i32 12
  store i8 70, ptr %t2668
  %t2669 = getelementptr i8, ptr %t2655, i32 13
  store i8 32, ptr %t2669
  %t2670 = getelementptr i8, ptr %t2655, i32 14
  store i8 32, ptr %t2670
  %t2671 = getelementptr i8, ptr %t2655, i32 15
  store i8 32, ptr %t2671
  %t2672 = getelementptr i8, ptr %t2655, i32 16
  store i8 43, ptr %t2672
  %t2673 = getelementptr i8, ptr %t2655, i32 17
  store i8 57, ptr %t2673
  %t2674 = getelementptr i8, ptr %t2655, i32 18
  store i8 56, ptr %t2674
  %t2675 = getelementptr i8, ptr %t2655, i32 19
  store i8 32, ptr %t2675
  %t2676 = getelementptr i8, ptr %t2655, i32 20
  store i8 89, ptr %t2676
  %t2677 = getelementptr i8, ptr %t2655, i32 21
  store i8 79, ptr %t2677
  %t2678 = getelementptr i8, ptr %t2655, i32 22
  store i8 85, ptr %t2678
  %t2679 = getelementptr i8, ptr %t2655, i32 23
  store i8 82, ptr %t2679
  %t2680 = getelementptr i8, ptr %t2655, i32 24
  store i8 83, ptr %t2680
  %t2681 = getelementptr i8, ptr %t2655, i32 25
  store i8 32, ptr %t2681
  %t2682 = getelementptr i8, ptr %t2655, i32 26
  store i8 80, ptr %t2682
  %t2683 = getelementptr i8, ptr %t2655, i32 27
  store i8 82, ptr %t2683
  %t2684 = getelementptr i8, ptr %t2655, i32 28
  store i8 79, ptr %t2684
  %t2685 = getelementptr i8, ptr %t2655, i32 29
  store i8 71, ptr %t2685
  %t2686 = getelementptr i8, ptr %t2655, i32 30
  store i8 82, ptr %t2686
  %t2687 = getelementptr i8, ptr %t2655, i32 31
  store i8 65, ptr %t2687
  %t2688 = getelementptr i8, ptr %t2655, i32 32
  store i8 77, ptr %t2688
  %t2689 = getelementptr i8, ptr %t2655, i32 33
  store i8 83, ptr %t2689
  %t2690 = getelementptr i8, ptr %t2655, i32 34
  store i8 32, ptr %t2690
  %t2691 = getelementptr i8, ptr %t2655, i32 35
  store i8 79, ptr %t2691
  %t2692 = getelementptr i8, ptr %t2655, i32 36
  store i8 78, ptr %t2692
  %t2693 = getelementptr i8, ptr %t2655, i32 37
  store i8 69, ptr %t2693
  %t2694 = alloca i32
  store i32 0, ptr %t2694
  br label %str_loop_cond426
str_loop_cond426:
  %t2695 = load i32, ptr %t2694
  %t2696 = icmp slt i32 %t2695, 38
  br i1 %t2696, label %str_loop_body427, label %str_loop_end431
str_loop_body427:
  %t2697 = icmp slt i32 %t2695, 38
  br i1 %t2697, label %str_copy428, label %str_pad429
str_copy428:
  %t2698 = getelementptr i8, ptr %t2655, i32 %t2695
  %t2699 = load i8, ptr %t2698
  %t2700 = getelementptr i8, ptr %t2654, i32 %t2695
  store i8 %t2699, ptr %t2700
  br label %str_loop_inc430
str_pad429:
  %t2701 = getelementptr i8, ptr %t2654, i32 %t2695
  store i8 32, ptr %t2701
  br label %str_loop_inc430
str_loop_inc430:
  %t2702 = add i32 %t2695, 1
  store i32 %t2702, ptr %t2694
  br label %str_loop_cond426
str_loop_end431:
  %t2703 = sext i32 4 to i64
  %t2704 = sub i64 %t2703, 1
  %t2705 = mul i64 %t2704, 1
  %t2706 = add i64 0, %t2705
  %t2707 = mul i64 %t2706, 38
  %t2708 = getelementptr i8, ptr %t6, i64 %t2707
  %t2709 = alloca i8, i32 38
  %t2710 = getelementptr i8, ptr %t2709, i32 0
  store i8 43, ptr %t2710
  %t2711 = getelementptr i8, ptr %t2709, i32 1
  store i8 50, ptr %t2711
  %t2712 = getelementptr i8, ptr %t2709, i32 2
  store i8 51, ptr %t2712
  %t2713 = getelementptr i8, ptr %t2709, i32 3
  store i8 46, ptr %t2713
  %t2714 = getelementptr i8, ptr %t2709, i32 4
  store i8 52, ptr %t2714
  %t2715 = getelementptr i8, ptr %t2709, i32 5
  store i8 53, ptr %t2715
  %t2716 = getelementptr i8, ptr %t2709, i32 6
  store i8 54, ptr %t2716
  %t2717 = getelementptr i8, ptr %t2709, i32 7
  store i8 32, ptr %t2717
  %t2718 = getelementptr i8, ptr %t2709, i32 8
  store i8 32, ptr %t2718
  %t2719 = getelementptr i8, ptr %t2709, i32 9
  store i8 32, ptr %t2719
  %t2720 = getelementptr i8, ptr %t2709, i32 10
  store i8 32, ptr %t2720
  %t2721 = getelementptr i8, ptr %t2709, i32 11
  store i8 32, ptr %t2721
  %t2722 = getelementptr i8, ptr %t2709, i32 12
  store i8 70, ptr %t2722
  %t2723 = getelementptr i8, ptr %t2709, i32 13
  store i8 32, ptr %t2723
  %t2724 = getelementptr i8, ptr %t2709, i32 14
  store i8 32, ptr %t2724
  %t2725 = getelementptr i8, ptr %t2709, i32 15
  store i8 32, ptr %t2725
  %t2726 = getelementptr i8, ptr %t2709, i32 16
  store i8 32, ptr %t2726
  %t2727 = getelementptr i8, ptr %t2709, i32 17
  store i8 57, ptr %t2727
  %t2728 = getelementptr i8, ptr %t2709, i32 18
  store i8 56, ptr %t2728
  %t2729 = getelementptr i8, ptr %t2709, i32 19
  store i8 32, ptr %t2729
  %t2730 = getelementptr i8, ptr %t2709, i32 20
  store i8 89, ptr %t2730
  %t2731 = getelementptr i8, ptr %t2709, i32 21
  store i8 79, ptr %t2731
  %t2732 = getelementptr i8, ptr %t2709, i32 22
  store i8 85, ptr %t2732
  %t2733 = getelementptr i8, ptr %t2709, i32 23
  store i8 82, ptr %t2733
  %t2734 = getelementptr i8, ptr %t2709, i32 24
  store i8 83, ptr %t2734
  %t2735 = getelementptr i8, ptr %t2709, i32 25
  store i8 32, ptr %t2735
  %t2736 = getelementptr i8, ptr %t2709, i32 26
  store i8 80, ptr %t2736
  %t2737 = getelementptr i8, ptr %t2709, i32 27
  store i8 82, ptr %t2737
  %t2738 = getelementptr i8, ptr %t2709, i32 28
  store i8 79, ptr %t2738
  %t2739 = getelementptr i8, ptr %t2709, i32 29
  store i8 71, ptr %t2739
  %t2740 = getelementptr i8, ptr %t2709, i32 30
  store i8 82, ptr %t2740
  %t2741 = getelementptr i8, ptr %t2709, i32 31
  store i8 65, ptr %t2741
  %t2742 = getelementptr i8, ptr %t2709, i32 32
  store i8 77, ptr %t2742
  %t2743 = getelementptr i8, ptr %t2709, i32 33
  store i8 83, ptr %t2743
  %t2744 = getelementptr i8, ptr %t2709, i32 34
  store i8 32, ptr %t2744
  %t2745 = getelementptr i8, ptr %t2709, i32 35
  store i8 79, ptr %t2745
  %t2746 = getelementptr i8, ptr %t2709, i32 36
  store i8 78, ptr %t2746
  %t2747 = getelementptr i8, ptr %t2709, i32 37
  store i8 69, ptr %t2747
  %t2748 = alloca i32
  store i32 0, ptr %t2748
  br label %str_loop_cond432
str_loop_cond432:
  %t2749 = load i32, ptr %t2748
  %t2750 = icmp slt i32 %t2749, 38
  br i1 %t2750, label %str_loop_body433, label %str_loop_end437
str_loop_body433:
  %t2751 = icmp slt i32 %t2749, 38
  br i1 %t2751, label %str_copy434, label %str_pad435
str_copy434:
  %t2752 = getelementptr i8, ptr %t2709, i32 %t2749
  %t2753 = load i8, ptr %t2752
  %t2754 = getelementptr i8, ptr %t2708, i32 %t2749
  store i8 %t2753, ptr %t2754
  br label %str_loop_inc436
str_pad435:
  %t2755 = getelementptr i8, ptr %t2708, i32 %t2749
  store i8 32, ptr %t2755
  br label %str_loop_inc436
str_loop_inc436:
  %t2756 = add i32 %t2749, 1
  store i32 %t2756, ptr %t2748
  br label %str_loop_cond432
str_loop_end437:
  br label %do_prelude438
do_prelude438:
  store i32 1, ptr %t30
  %t2757 = icmp sle i32 1, 4
  %t2758 = icmp ne i32 1, 0
  br i1 %t2758, label %do_trip_range441, label %do_trip_zero_step442
do_trip_zero_step442:
  %t2759 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2759, i32 354, i32 7)
  %t2760 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t2760)
  call void @llvm.trap()
  unreachable
do_trip_range441:
  br i1 %t2757, label %do_trip_calc439, label %do_trip_empty440
do_trip_calc439:
  %t2761 = sub i32 4, 1
  %t2762 = add i32 %t2761, 1
  %t2763 = sdiv i32 %t2762, 1
  %t2764 = sext i32 %t2763 to i64
  br label %do_trip_done443
do_trip_empty440:
  br label %do_trip_done443
do_trip_done443:
  %t2765 = phi i64 [ %t2764, %do_trip_calc439 ], [ 0, %do_trip_empty440 ]
  br label %do_test444
do_test444:
  %t2766 = phi i64 [ 0, %do_trip_done443 ], [ %t2767, %do_inc445 ]
  %t2768 = icmp slt i64 %t2766, %t2765
  br i1 %t2768, label %bb250, label %bb253
bb250:
  %t2769 = load i32, ptr %t30
  %t2770 = sext i32 %t2769 to i64
  %t2771 = sub i64 %t2770, 1
  %t2772 = mul i64 %t2771, 1
  %t2773 = add i64 0, %t2772
  %t2774 = mul i64 %t2773, 38
  %t2775 = getelementptr i8, ptr %t6, i64 %t2774
  %t2776 = call i32 @col6forge_char_compare(ptr %t4, i32 38, ptr %t2775, i32 38)
  %t2777 = icmp eq i32 %t2776, 0
  br i1 %t2777, label %if_then446, label %bb251
if_then446:
  store i32 1, ptr %t29
  br label %bb251
bb251:
  %t2778 = load i32, ptr %t29
  %t2779 = sub i32 %t2778, 1
  %t2780 = icmp slt i32 %t2779, 0
  br i1 %t2780, label %L40111, label %arith_if_zero447
arith_if_zero447:
  %t2781 = icmp eq i32 %t2779, 0
  br i1 %t2781, label %L10110, label %L40111
L40111:
  br label %do_inc445
do_inc445:
  %t2782 = load i32, ptr %t30
  %t2783 = add i32 %t2782, 1
  store i32 %t2783, ptr %t30
  %t2767 = add i64 %t2766, 1
  br label %do_test444
bb253:
  br label %L20110
L10110:
  %t2784 = load i32, ptr %t17
  %t2785 = add i32 %t2784, 1
  store i32 %t2785, ptr %t17
  br label %bb255
bb255:
  %t2786 = load i32, ptr %t26
  %t2787 = load i32, ptr %t27
  %t2788 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t2789 = alloca i32, i32 1
  %t2790 = getelementptr i32, ptr %t2789, i32 0
  store i32 %t2787, ptr %t2790
  %t2791 = alloca ptr, i32 1
  %t2792 = getelementptr ptr, ptr %t2791, i32 0
  store ptr %t2790, ptr %t2792
  %t2793 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2786, ptr %t2788, ptr %t2791, ptr %t2793, i32 1, i32 0)
  br label %bb256
bb256:
  br label %L111
L20110:
  %t2794 = load i32, ptr %t18
  %t2795 = add i32 %t2794, 1
  store i32 %t2795, ptr %t18
  br label %bb258
bb258:
  %t2796 = alloca i8, i32 38
  %t2797 = getelementptr i8, ptr %t2796, i32 0
  store i8 32, ptr %t2797
  %t2798 = getelementptr i8, ptr %t2796, i32 1
  store i8 50, ptr %t2798
  %t2799 = getelementptr i8, ptr %t2796, i32 2
  store i8 51, ptr %t2799
  %t2800 = getelementptr i8, ptr %t2796, i32 3
  store i8 46, ptr %t2800
  %t2801 = getelementptr i8, ptr %t2796, i32 4
  store i8 52, ptr %t2801
  %t2802 = getelementptr i8, ptr %t2796, i32 5
  store i8 53, ptr %t2802
  %t2803 = getelementptr i8, ptr %t2796, i32 6
  store i8 54, ptr %t2803
  %t2804 = getelementptr i8, ptr %t2796, i32 7
  store i8 32, ptr %t2804
  %t2805 = getelementptr i8, ptr %t2796, i32 8
  store i8 32, ptr %t2805
  %t2806 = getelementptr i8, ptr %t2796, i32 9
  store i8 32, ptr %t2806
  %t2807 = getelementptr i8, ptr %t2796, i32 10
  store i8 32, ptr %t2807
  %t2808 = getelementptr i8, ptr %t2796, i32 11
  store i8 32, ptr %t2808
  %t2809 = getelementptr i8, ptr %t2796, i32 12
  store i8 70, ptr %t2809
  %t2810 = getelementptr i8, ptr %t2796, i32 13
  store i8 32, ptr %t2810
  %t2811 = getelementptr i8, ptr %t2796, i32 14
  store i8 32, ptr %t2811
  %t2812 = getelementptr i8, ptr %t2796, i32 15
  store i8 32, ptr %t2812
  %t2813 = getelementptr i8, ptr %t2796, i32 16
  store i8 32, ptr %t2813
  %t2814 = getelementptr i8, ptr %t2796, i32 17
  store i8 57, ptr %t2814
  %t2815 = getelementptr i8, ptr %t2796, i32 18
  store i8 56, ptr %t2815
  %t2816 = getelementptr i8, ptr %t2796, i32 19
  store i8 32, ptr %t2816
  %t2817 = getelementptr i8, ptr %t2796, i32 20
  store i8 89, ptr %t2817
  %t2818 = getelementptr i8, ptr %t2796, i32 21
  store i8 79, ptr %t2818
  %t2819 = getelementptr i8, ptr %t2796, i32 22
  store i8 85, ptr %t2819
  %t2820 = getelementptr i8, ptr %t2796, i32 23
  store i8 82, ptr %t2820
  %t2821 = getelementptr i8, ptr %t2796, i32 24
  store i8 83, ptr %t2821
  %t2822 = getelementptr i8, ptr %t2796, i32 25
  store i8 32, ptr %t2822
  %t2823 = getelementptr i8, ptr %t2796, i32 26
  store i8 80, ptr %t2823
  %t2824 = getelementptr i8, ptr %t2796, i32 27
  store i8 82, ptr %t2824
  %t2825 = getelementptr i8, ptr %t2796, i32 28
  store i8 79, ptr %t2825
  %t2826 = getelementptr i8, ptr %t2796, i32 29
  store i8 71, ptr %t2826
  %t2827 = getelementptr i8, ptr %t2796, i32 30
  store i8 82, ptr %t2827
  %t2828 = getelementptr i8, ptr %t2796, i32 31
  store i8 65, ptr %t2828
  %t2829 = getelementptr i8, ptr %t2796, i32 32
  store i8 77, ptr %t2829
  %t2830 = getelementptr i8, ptr %t2796, i32 33
  store i8 83, ptr %t2830
  %t2831 = getelementptr i8, ptr %t2796, i32 34
  store i8 32, ptr %t2831
  %t2832 = getelementptr i8, ptr %t2796, i32 35
  store i8 79, ptr %t2832
  %t2833 = getelementptr i8, ptr %t2796, i32 36
  store i8 78, ptr %t2833
  %t2834 = getelementptr i8, ptr %t2796, i32 37
  store i8 69, ptr %t2834
  %t2835 = alloca i32
  store i32 0, ptr %t2835
  br label %str_loop_cond448
str_loop_cond448:
  %t2836 = load i32, ptr %t2835
  %t2837 = icmp slt i32 %t2836, 38
  br i1 %t2837, label %str_loop_body449, label %str_loop_end453
str_loop_body449:
  %t2838 = icmp slt i32 %t2836, 38
  br i1 %t2838, label %str_copy450, label %str_pad451
str_copy450:
  %t2839 = getelementptr i8, ptr %t2796, i32 %t2836
  %t2840 = load i8, ptr %t2839
  %t2841 = getelementptr i8, ptr %t5, i32 %t2836
  store i8 %t2840, ptr %t2841
  br label %str_loop_inc452
str_pad451:
  %t2842 = getelementptr i8, ptr %t5, i32 %t2836
  store i8 32, ptr %t2842
  br label %str_loop_inc452
str_loop_inc452:
  %t2843 = add i32 %t2836, 1
  store i32 %t2843, ptr %t2835
  br label %str_loop_cond448
str_loop_end453:
  %t2844 = alloca i8, i32 29
  %t2845 = getelementptr i8, ptr %t2844, i32 0
  store i8 67, ptr %t2845
  %t2846 = getelementptr i8, ptr %t2844, i32 1
  store i8 79, ptr %t2846
  %t2847 = getelementptr i8, ptr %t2844, i32 2
  store i8 77, ptr %t2847
  %t2848 = getelementptr i8, ptr %t2844, i32 3
  store i8 80, ptr %t2848
  %t2849 = getelementptr i8, ptr %t2844, i32 4
  store i8 85, ptr %t2849
  %t2850 = getelementptr i8, ptr %t2844, i32 5
  store i8 84, ptr %t2850
  %t2851 = getelementptr i8, ptr %t2844, i32 6
  store i8 69, ptr %t2851
  %t2852 = getelementptr i8, ptr %t2844, i32 7
  store i8 68, ptr %t2852
  %t2853 = getelementptr i8, ptr %t2844, i32 8
  store i8 32, ptr %t2853
  %t2854 = getelementptr i8, ptr %t2844, i32 9
  store i8 86, ptr %t2854
  %t2855 = getelementptr i8, ptr %t2844, i32 10
  store i8 65, ptr %t2855
  %t2856 = getelementptr i8, ptr %t2844, i32 11
  store i8 76, ptr %t2856
  %t2857 = getelementptr i8, ptr %t2844, i32 12
  store i8 85, ptr %t2857
  %t2858 = getelementptr i8, ptr %t2844, i32 13
  store i8 69, ptr %t2858
  %t2859 = getelementptr i8, ptr %t2844, i32 14
  store i8 32, ptr %t2859
  %t2860 = getelementptr i8, ptr %t2844, i32 15
  store i8 78, ptr %t2860
  %t2861 = getelementptr i8, ptr %t2844, i32 16
  store i8 79, ptr %t2861
  %t2862 = getelementptr i8, ptr %t2844, i32 17
  store i8 84, ptr %t2862
  %t2863 = getelementptr i8, ptr %t2844, i32 18
  store i8 32, ptr %t2863
  %t2864 = getelementptr i8, ptr %t2844, i32 19
  store i8 67, ptr %t2864
  %t2865 = getelementptr i8, ptr %t2844, i32 20
  store i8 79, ptr %t2865
  %t2866 = getelementptr i8, ptr %t2844, i32 21
  store i8 78, ptr %t2866
  %t2867 = getelementptr i8, ptr %t2844, i32 22
  store i8 83, ptr %t2867
  %t2868 = getelementptr i8, ptr %t2844, i32 23
  store i8 73, ptr %t2868
  %t2869 = getelementptr i8, ptr %t2844, i32 24
  store i8 83, ptr %t2869
  %t2870 = getelementptr i8, ptr %t2844, i32 25
  store i8 84, ptr %t2870
  %t2871 = getelementptr i8, ptr %t2844, i32 26
  store i8 69, ptr %t2871
  %t2872 = getelementptr i8, ptr %t2844, i32 27
  store i8 78, ptr %t2872
  %t2873 = getelementptr i8, ptr %t2844, i32 28
  store i8 84, ptr %t2873
  %t2874 = alloca i32
  store i32 0, ptr %t2874
  br label %str_loop_cond454
str_loop_cond454:
  %t2875 = load i32, ptr %t2874
  %t2876 = icmp slt i32 %t2875, 31
  br i1 %t2876, label %str_loop_body455, label %str_loop_end459
str_loop_body455:
  %t2877 = icmp slt i32 %t2875, 29
  br i1 %t2877, label %str_copy456, label %str_pad457
str_copy456:
  %t2878 = getelementptr i8, ptr %t2844, i32 %t2875
  %t2879 = load i8, ptr %t2878
  %t2880 = getelementptr i8, ptr %t15, i32 %t2875
  store i8 %t2879, ptr %t2880
  br label %str_loop_inc458
str_pad457:
  %t2881 = getelementptr i8, ptr %t15, i32 %t2875
  store i8 32, ptr %t2881
  br label %str_loop_inc458
str_loop_inc458:
  %t2882 = add i32 %t2875, 1
  store i32 %t2882, ptr %t2874
  br label %str_loop_cond454
str_loop_end459:
  %t2883 = load i32, ptr %t26
  %t2884 = load i32, ptr %t27
  %t2885 = load i32, ptr %t27
  %t2886 = getelementptr [56 x i8], ptr @str18, i32 0, i32 0
  %t2887 = alloca i32, i32 3
  %t2888 = getelementptr i32, ptr %t2887, i32 0
  store i32 %t2885, ptr %t2888
  %t2889 = getelementptr i32, ptr %t2887, i32 1
  store i32 31, ptr %t2889
  %t2890 = getelementptr i32, ptr %t2887, i32 2
  store i32 31, ptr %t2890
  %t2891 = alloca ptr, i32 4
  %t2892 = getelementptr ptr, ptr %t2891, i32 0
  store ptr %t2888, ptr %t2892
  %t2893 = getelementptr ptr, ptr %t2891, i32 1
  store ptr %t2889, ptr %t2893
  %t2894 = getelementptr ptr, ptr %t2891, i32 2
  store ptr %t2890, ptr %t2894
  %t2895 = getelementptr ptr, ptr %t2891, i32 3
  store ptr %t15, ptr %t2895
  %t2896 = getelementptr [5 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2883, ptr %t2886, ptr %t2891, ptr %t2896, i32 4, i32 0)
  br label %bb261
bb261:
  %t2897 = alloca i8, i32 30
  %t2898 = getelementptr i8, ptr %t2897, i32 0
  store i8 87, ptr %t2898
  %t2899 = getelementptr i8, ptr %t2897, i32 1
  store i8 73, ptr %t2899
  %t2900 = getelementptr i8, ptr %t2897, i32 2
  store i8 84, ptr %t2900
  %t2901 = getelementptr i8, ptr %t2897, i32 3
  store i8 72, ptr %t2901
  %t2902 = getelementptr i8, ptr %t2897, i32 4
  store i8 32, ptr %t2902
  %t2903 = getelementptr i8, ptr %t2897, i32 5
  store i8 80, ptr %t2903
  %t2904 = getelementptr i8, ptr %t2897, i32 6
  store i8 69, ptr %t2904
  %t2905 = getelementptr i8, ptr %t2897, i32 7
  store i8 82, ptr %t2905
  %t2906 = getelementptr i8, ptr %t2897, i32 8
  store i8 77, ptr %t2906
  %t2907 = getelementptr i8, ptr %t2897, i32 9
  store i8 73, ptr %t2907
  %t2908 = getelementptr i8, ptr %t2897, i32 10
  store i8 83, ptr %t2908
  %t2909 = getelementptr i8, ptr %t2897, i32 11
  store i8 83, ptr %t2909
  %t2910 = getelementptr i8, ptr %t2897, i32 12
  store i8 73, ptr %t2910
  %t2911 = getelementptr i8, ptr %t2897, i32 13
  store i8 66, ptr %t2911
  %t2912 = getelementptr i8, ptr %t2897, i32 14
  store i8 76, ptr %t2912
  %t2913 = getelementptr i8, ptr %t2897, i32 15
  store i8 69, ptr %t2913
  %t2914 = getelementptr i8, ptr %t2897, i32 16
  store i8 32, ptr %t2914
  %t2915 = getelementptr i8, ptr %t2897, i32 17
  store i8 79, ptr %t2915
  %t2916 = getelementptr i8, ptr %t2897, i32 18
  store i8 80, ptr %t2916
  %t2917 = getelementptr i8, ptr %t2897, i32 19
  store i8 84, ptr %t2917
  %t2918 = getelementptr i8, ptr %t2897, i32 20
  store i8 73, ptr %t2918
  %t2919 = getelementptr i8, ptr %t2897, i32 21
  store i8 79, ptr %t2919
  %t2920 = getelementptr i8, ptr %t2897, i32 22
  store i8 78, ptr %t2920
  %t2921 = getelementptr i8, ptr %t2897, i32 23
  store i8 83, ptr %t2921
  %t2922 = getelementptr i8, ptr %t2897, i32 24
  store i8 32, ptr %t2922
  %t2923 = getelementptr i8, ptr %t2897, i32 25
  store i8 65, ptr %t2923
  %t2924 = getelementptr i8, ptr %t2897, i32 26
  store i8 66, ptr %t2924
  %t2925 = getelementptr i8, ptr %t2897, i32 27
  store i8 79, ptr %t2925
  %t2926 = getelementptr i8, ptr %t2897, i32 28
  store i8 86, ptr %t2926
  %t2927 = getelementptr i8, ptr %t2897, i32 29
  store i8 69, ptr %t2927
  %t2928 = alloca i32
  store i32 0, ptr %t2928
  br label %str_loop_cond460
str_loop_cond460:
  %t2929 = load i32, ptr %t2928
  %t2930 = icmp slt i32 %t2929, 31
  br i1 %t2930, label %str_loop_body461, label %str_loop_end465
str_loop_body461:
  %t2931 = icmp slt i32 %t2929, 30
  br i1 %t2931, label %str_copy462, label %str_pad463
str_copy462:
  %t2932 = getelementptr i8, ptr %t2897, i32 %t2929
  %t2933 = load i8, ptr %t2932
  %t2934 = getelementptr i8, ptr %t15, i32 %t2929
  store i8 %t2933, ptr %t2934
  br label %str_loop_inc464
str_pad463:
  %t2935 = getelementptr i8, ptr %t15, i32 %t2929
  store i8 32, ptr %t2935
  br label %str_loop_inc464
str_loop_inc464:
  %t2936 = add i32 %t2929, 1
  store i32 %t2936, ptr %t2928
  br label %str_loop_cond460
str_loop_end465:
  %t2937 = load i32, ptr %t26
  %t2938 = getelementptr [56 x i8], ptr @str20, i32 0, i32 0
  %t2939 = alloca i32, i32 2
  %t2940 = getelementptr i32, ptr %t2939, i32 0
  store i32 31, ptr %t2940
  %t2941 = getelementptr i32, ptr %t2939, i32 1
  store i32 31, ptr %t2941
  %t2942 = alloca ptr, i32 3
  %t2943 = getelementptr ptr, ptr %t2942, i32 0
  store ptr %t2940, ptr %t2943
  %t2944 = getelementptr ptr, ptr %t2942, i32 1
  store ptr %t2941, ptr %t2944
  %t2945 = getelementptr ptr, ptr %t2942, i32 2
  store ptr %t15, ptr %t2945
  %t2946 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2937, ptr %t2938, ptr %t2942, ptr %t2946, i32 3, i32 0)
  br label %bb263
bb263:
  %t2947 = load i32, ptr %t26
  %t2948 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t2949 = alloca i32, i32 2
  %t2950 = getelementptr i32, ptr %t2949, i32 0
  store i32 21, ptr %t2950
  %t2951 = getelementptr i32, ptr %t2949, i32 1
  store i32 21, ptr %t2951
  %t2952 = alloca ptr, i32 3
  %t2953 = getelementptr ptr, ptr %t2952, i32 0
  store ptr %t2950, ptr %t2953
  %t2954 = getelementptr ptr, ptr %t2952, i32 1
  store ptr %t2951, ptr %t2954
  %t2955 = getelementptr ptr, ptr %t2952, i32 2
  store ptr %t4, ptr %t2955
  %t2956 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2947, ptr %t2948, ptr %t2952, ptr %t2956, i32 3, i32 0)
  br label %bb264
bb264:
  %t2957 = load i32, ptr %t26
  %t2958 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t2959 = alloca i32, i32 2
  %t2960 = getelementptr i32, ptr %t2959, i32 0
  store i32 21, ptr %t2960
  %t2961 = getelementptr i32, ptr %t2959, i32 1
  store i32 21, ptr %t2961
  %t2962 = alloca ptr, i32 3
  %t2963 = getelementptr ptr, ptr %t2962, i32 0
  store ptr %t2960, ptr %t2963
  %t2964 = getelementptr ptr, ptr %t2962, i32 1
  store ptr %t2961, ptr %t2964
  %t2965 = getelementptr ptr, ptr %t2962, i32 2
  store ptr %t5, ptr %t2965
  %t2966 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2957, ptr %t2958, ptr %t2962, ptr %t2966, i32 3, i32 0)
  br label %L111
L111:
  br label %bb266
bb266:
  store i32 12, ptr %t27
  %t2967 = alloca i8, i32 38
  %t2968 = getelementptr i8, ptr %t2967, i32 0
  store i8 88, ptr %t2968
  %t2969 = getelementptr i8, ptr %t2967, i32 1
  store i8 88, ptr %t2969
  %t2970 = getelementptr i8, ptr %t2967, i32 2
  store i8 88, ptr %t2970
  %t2971 = getelementptr i8, ptr %t2967, i32 3
  store i8 88, ptr %t2971
  %t2972 = getelementptr i8, ptr %t2967, i32 4
  store i8 88, ptr %t2972
  %t2973 = getelementptr i8, ptr %t2967, i32 5
  store i8 88, ptr %t2973
  %t2974 = getelementptr i8, ptr %t2967, i32 6
  store i8 88, ptr %t2974
  %t2975 = getelementptr i8, ptr %t2967, i32 7
  store i8 88, ptr %t2975
  %t2976 = getelementptr i8, ptr %t2967, i32 8
  store i8 88, ptr %t2976
  %t2977 = getelementptr i8, ptr %t2967, i32 9
  store i8 88, ptr %t2977
  %t2978 = getelementptr i8, ptr %t2967, i32 10
  store i8 88, ptr %t2978
  %t2979 = getelementptr i8, ptr %t2967, i32 11
  store i8 88, ptr %t2979
  %t2980 = getelementptr i8, ptr %t2967, i32 12
  store i8 88, ptr %t2980
  %t2981 = getelementptr i8, ptr %t2967, i32 13
  store i8 88, ptr %t2981
  %t2982 = getelementptr i8, ptr %t2967, i32 14
  store i8 88, ptr %t2982
  %t2983 = getelementptr i8, ptr %t2967, i32 15
  store i8 88, ptr %t2983
  %t2984 = getelementptr i8, ptr %t2967, i32 16
  store i8 88, ptr %t2984
  %t2985 = getelementptr i8, ptr %t2967, i32 17
  store i8 88, ptr %t2985
  %t2986 = getelementptr i8, ptr %t2967, i32 18
  store i8 88, ptr %t2986
  %t2987 = getelementptr i8, ptr %t2967, i32 19
  store i8 88, ptr %t2987
  %t2988 = getelementptr i8, ptr %t2967, i32 20
  store i8 88, ptr %t2988
  %t2989 = getelementptr i8, ptr %t2967, i32 21
  store i8 88, ptr %t2989
  %t2990 = getelementptr i8, ptr %t2967, i32 22
  store i8 88, ptr %t2990
  %t2991 = getelementptr i8, ptr %t2967, i32 23
  store i8 88, ptr %t2991
  %t2992 = getelementptr i8, ptr %t2967, i32 24
  store i8 88, ptr %t2992
  %t2993 = getelementptr i8, ptr %t2967, i32 25
  store i8 88, ptr %t2993
  %t2994 = getelementptr i8, ptr %t2967, i32 26
  store i8 88, ptr %t2994
  %t2995 = getelementptr i8, ptr %t2967, i32 27
  store i8 88, ptr %t2995
  %t2996 = getelementptr i8, ptr %t2967, i32 28
  store i8 88, ptr %t2996
  %t2997 = getelementptr i8, ptr %t2967, i32 29
  store i8 88, ptr %t2997
  %t2998 = getelementptr i8, ptr %t2967, i32 30
  store i8 88, ptr %t2998
  %t2999 = getelementptr i8, ptr %t2967, i32 31
  store i8 88, ptr %t2999
  %t3000 = getelementptr i8, ptr %t2967, i32 32
  store i8 88, ptr %t3000
  %t3001 = getelementptr i8, ptr %t2967, i32 33
  store i8 88, ptr %t3001
  %t3002 = getelementptr i8, ptr %t2967, i32 34
  store i8 88, ptr %t3002
  %t3003 = getelementptr i8, ptr %t2967, i32 35
  store i8 88, ptr %t3003
  %t3004 = getelementptr i8, ptr %t2967, i32 36
  store i8 88, ptr %t3004
  %t3005 = getelementptr i8, ptr %t2967, i32 37
  store i8 88, ptr %t3005
  %t3006 = alloca i32
  store i32 0, ptr %t3006
  br label %str_loop_cond466
str_loop_cond466:
  %t3007 = load i32, ptr %t3006
  %t3008 = icmp slt i32 %t3007, 38
  br i1 %t3008, label %str_loop_body467, label %str_loop_end471
str_loop_body467:
  %t3009 = icmp slt i32 %t3007, 38
  br i1 %t3009, label %str_copy468, label %str_pad469
str_copy468:
  %t3010 = getelementptr i8, ptr %t2967, i32 %t3007
  %t3011 = load i8, ptr %t3010
  %t3012 = getelementptr i8, ptr %t4, i32 %t3007
  store i8 %t3011, ptr %t3012
  br label %str_loop_inc470
str_pad469:
  %t3013 = getelementptr i8, ptr %t4, i32 %t3007
  store i8 32, ptr %t3013
  br label %str_loop_inc470
str_loop_inc470:
  %t3014 = add i32 %t3007, 1
  store i32 %t3014, ptr %t3006
  br label %str_loop_cond466
str_loop_end471:
  store float 5.234499931335449e0, ptr %t31
  store float 1.2345000505447388e0, ptr %t32
  %t3015 = zext i1 1 to i32
  store i32 %t3015, ptr %t0
  %t3016 = load float, ptr %t31
  %t3017 = load float, ptr %t32
  %t3018 = sitofp i32 2 to float
  %t3019 = fmul float %t3017, %t3018
  %t3020 = load i32, ptr %t0
  %t3021 = trunc i32 %t3020 to i1
  %t3022 = getelementptr [4 x i8], ptr @str36, i32 0, i32 0
  %t3023 = fpext float %t3016 to double
  %t3024 = call ptr @col6forge_fmt_f(i32 9, i32 4, i32 0, double %t3023)
  %t3025 = fpext float %t3019 to double
  %t3026 = call ptr @col6forge_fmt_f(i32 9, i32 4, i32 0, double %t3025)
  %t3027 = select i1 %t3021, i32 84, i32 70
  %t3028 = getelementptr [39 x i8], ptr @str37, i32 0, i32 0
  %t3029 = alloca i32, i32 4
  %t3030 = getelementptr i32, ptr %t3029, i32 0
  store i32 5, ptr %t3030
  %t3031 = getelementptr i32, ptr %t3029, i32 1
  store i32 %t3027, ptr %t3031
  %t3032 = getelementptr i32, ptr %t3029, i32 2
  store i32 3, ptr %t3032
  %t3033 = getelementptr i32, ptr %t3029, i32 3
  store i32 3, ptr %t3033
  %t3034 = alloca ptr, i32 7
  %t3035 = getelementptr ptr, ptr %t3034, i32 0
  store ptr %t3024, ptr %t3035
  %t3036 = getelementptr ptr, ptr %t3034, i32 1
  store ptr %t3030, ptr %t3036
  %t3037 = getelementptr ptr, ptr %t3034, i32 2
  store ptr %t3026, ptr %t3037
  %t3038 = getelementptr ptr, ptr %t3034, i32 3
  store ptr %t3031, ptr %t3038
  %t3039 = getelementptr ptr, ptr %t3034, i32 4
  store ptr %t3032, ptr %t3039
  %t3040 = getelementptr ptr, ptr %t3034, i32 5
  store ptr %t3033, ptr %t3040
  %t3041 = getelementptr ptr, ptr %t3034, i32 6
  store ptr %t3022, ptr %t3041
  %t3042 = getelementptr [8 x i8], ptr @str38, i32 0, i32 0
  call void @col6forge_write_internal_v(ptr %t4, i32 38, i32 1, ptr %t3028, ptr %t3034, ptr %t3042, i32 7)
  br label %L39113
L39113:
  br label %bb273
bb273:
  store i32 0, ptr %t29
  %t3043 = sext i32 1 to i64
  %t3044 = sub i64 %t3043, 1
  %t3045 = mul i64 %t3044, 1
  %t3046 = add i64 0, %t3045
  %t3047 = mul i64 %t3046, 38
  %t3048 = getelementptr i8, ptr %t6, i64 %t3047
  %t3049 = alloca i8, i32 38
  %t3050 = getelementptr i8, ptr %t3049, i32 0
  store i8 32, ptr %t3050
  %t3051 = getelementptr i8, ptr %t3049, i32 1
  store i8 32, ptr %t3051
  %t3052 = getelementptr i8, ptr %t3049, i32 2
  store i8 32, ptr %t3052
  %t3053 = getelementptr i8, ptr %t3049, i32 3
  store i8 53, ptr %t3053
  %t3054 = getelementptr i8, ptr %t3049, i32 4
  store i8 46, ptr %t3054
  %t3055 = getelementptr i8, ptr %t3049, i32 5
  store i8 50, ptr %t3055
  %t3056 = getelementptr i8, ptr %t3049, i32 6
  store i8 51, ptr %t3056
  %t3057 = getelementptr i8, ptr %t3049, i32 7
  store i8 52, ptr %t3057
  %t3058 = getelementptr i8, ptr %t3049, i32 8
  store i8 53, ptr %t3058
  %t3059 = getelementptr i8, ptr %t3049, i32 9
  store i8 32, ptr %t3059
  %t3060 = getelementptr i8, ptr %t3049, i32 10
  store i8 32, ptr %t3060
  %t3061 = getelementptr i8, ptr %t3049, i32 11
  store i8 32, ptr %t3061
  %t3062 = getelementptr i8, ptr %t3049, i32 12
  store i8 32, ptr %t3062
  %t3063 = getelementptr i8, ptr %t3049, i32 13
  store i8 53, ptr %t3063
  %t3064 = getelementptr i8, ptr %t3049, i32 14
  store i8 32, ptr %t3064
  %t3065 = getelementptr i8, ptr %t3049, i32 15
  store i8 66, ptr %t3065
  %t3066 = getelementptr i8, ptr %t3049, i32 16
  store i8 86, ptr %t3066
  %t3067 = getelementptr i8, ptr %t3049, i32 17
  store i8 83, ptr %t3067
  %t3068 = getelementptr i8, ptr %t3049, i32 18
  store i8 32, ptr %t3068
  %t3069 = getelementptr i8, ptr %t3049, i32 19
  store i8 32, ptr %t3069
  %t3070 = getelementptr i8, ptr %t3049, i32 20
  store i8 32, ptr %t3070
  %t3071 = getelementptr i8, ptr %t3049, i32 21
  store i8 32, ptr %t3071
  %t3072 = getelementptr i8, ptr %t3049, i32 22
  store i8 50, ptr %t3072
  %t3073 = getelementptr i8, ptr %t3049, i32 23
  store i8 46, ptr %t3073
  %t3074 = getelementptr i8, ptr %t3049, i32 24
  store i8 52, ptr %t3074
  %t3075 = getelementptr i8, ptr %t3049, i32 25
  store i8 54, ptr %t3075
  %t3076 = getelementptr i8, ptr %t3049, i32 26
  store i8 57, ptr %t3076
  %t3077 = getelementptr i8, ptr %t3049, i32 27
  store i8 48, ptr %t3077
  %t3078 = getelementptr i8, ptr %t3049, i32 28
  store i8 32, ptr %t3078
  %t3079 = getelementptr i8, ptr %t3049, i32 29
  store i8 84, ptr %t3079
  %t3080 = getelementptr i8, ptr %t3049, i32 30
  store i8 32, ptr %t3080
  %t3081 = getelementptr i8, ptr %t3049, i32 31
  store i8 84, ptr %t3081
  %t3082 = getelementptr i8, ptr %t3049, i32 32
  store i8 87, ptr %t3082
  %t3083 = getelementptr i8, ptr %t3049, i32 33
  store i8 79, ptr %t3083
  %t3084 = getelementptr i8, ptr %t3049, i32 34
  store i8 32, ptr %t3084
  %t3085 = getelementptr i8, ptr %t3049, i32 35
  store i8 32, ptr %t3085
  %t3086 = getelementptr i8, ptr %t3049, i32 36
  store i8 32, ptr %t3086
  %t3087 = getelementptr i8, ptr %t3049, i32 37
  store i8 32, ptr %t3087
  %t3088 = alloca i32
  store i32 0, ptr %t3088
  br label %str_loop_cond472
str_loop_cond472:
  %t3089 = load i32, ptr %t3088
  %t3090 = icmp slt i32 %t3089, 38
  br i1 %t3090, label %str_loop_body473, label %str_loop_end477
str_loop_body473:
  %t3091 = icmp slt i32 %t3089, 38
  br i1 %t3091, label %str_copy474, label %str_pad475
str_copy474:
  %t3092 = getelementptr i8, ptr %t3049, i32 %t3089
  %t3093 = load i8, ptr %t3092
  %t3094 = getelementptr i8, ptr %t3048, i32 %t3089
  store i8 %t3093, ptr %t3094
  br label %str_loop_inc476
str_pad475:
  %t3095 = getelementptr i8, ptr %t3048, i32 %t3089
  store i8 32, ptr %t3095
  br label %str_loop_inc476
str_loop_inc476:
  %t3096 = add i32 %t3089, 1
  store i32 %t3096, ptr %t3088
  br label %str_loop_cond472
str_loop_end477:
  %t3097 = sext i32 2 to i64
  %t3098 = sub i64 %t3097, 1
  %t3099 = mul i64 %t3098, 1
  %t3100 = add i64 0, %t3099
  %t3101 = mul i64 %t3100, 38
  %t3102 = getelementptr i8, ptr %t6, i64 %t3101
  %t3103 = alloca i8, i32 38
  %t3104 = getelementptr i8, ptr %t3103, i32 0
  store i8 32, ptr %t3104
  %t3105 = getelementptr i8, ptr %t3103, i32 1
  store i8 32, ptr %t3105
  %t3106 = getelementptr i8, ptr %t3103, i32 2
  store i8 32, ptr %t3106
  %t3107 = getelementptr i8, ptr %t3103, i32 3
  store i8 53, ptr %t3107
  %t3108 = getelementptr i8, ptr %t3103, i32 4
  store i8 46, ptr %t3108
  %t3109 = getelementptr i8, ptr %t3103, i32 5
  store i8 50, ptr %t3109
  %t3110 = getelementptr i8, ptr %t3103, i32 6
  store i8 51, ptr %t3110
  %t3111 = getelementptr i8, ptr %t3103, i32 7
  store i8 52, ptr %t3111
  %t3112 = getelementptr i8, ptr %t3103, i32 8
  store i8 53, ptr %t3112
  %t3113 = getelementptr i8, ptr %t3103, i32 9
  store i8 32, ptr %t3113
  %t3114 = getelementptr i8, ptr %t3103, i32 10
  store i8 32, ptr %t3114
  %t3115 = getelementptr i8, ptr %t3103, i32 11
  store i8 32, ptr %t3115
  %t3116 = getelementptr i8, ptr %t3103, i32 12
  store i8 32, ptr %t3116
  %t3117 = getelementptr i8, ptr %t3103, i32 13
  store i8 53, ptr %t3117
  %t3118 = getelementptr i8, ptr %t3103, i32 14
  store i8 32, ptr %t3118
  %t3119 = getelementptr i8, ptr %t3103, i32 15
  store i8 66, ptr %t3119
  %t3120 = getelementptr i8, ptr %t3103, i32 16
  store i8 86, ptr %t3120
  %t3121 = getelementptr i8, ptr %t3103, i32 17
  store i8 83, ptr %t3121
  %t3122 = getelementptr i8, ptr %t3103, i32 18
  store i8 32, ptr %t3122
  %t3123 = getelementptr i8, ptr %t3103, i32 19
  store i8 32, ptr %t3123
  %t3124 = getelementptr i8, ptr %t3103, i32 20
  store i8 32, ptr %t3124
  %t3125 = getelementptr i8, ptr %t3103, i32 21
  store i8 43, ptr %t3125
  %t3126 = getelementptr i8, ptr %t3103, i32 22
  store i8 50, ptr %t3126
  %t3127 = getelementptr i8, ptr %t3103, i32 23
  store i8 46, ptr %t3127
  %t3128 = getelementptr i8, ptr %t3103, i32 24
  store i8 52, ptr %t3128
  %t3129 = getelementptr i8, ptr %t3103, i32 25
  store i8 54, ptr %t3129
  %t3130 = getelementptr i8, ptr %t3103, i32 26
  store i8 57, ptr %t3130
  %t3131 = getelementptr i8, ptr %t3103, i32 27
  store i8 48, ptr %t3131
  %t3132 = getelementptr i8, ptr %t3103, i32 28
  store i8 32, ptr %t3132
  %t3133 = getelementptr i8, ptr %t3103, i32 29
  store i8 84, ptr %t3133
  %t3134 = getelementptr i8, ptr %t3103, i32 30
  store i8 32, ptr %t3134
  %t3135 = getelementptr i8, ptr %t3103, i32 31
  store i8 84, ptr %t3135
  %t3136 = getelementptr i8, ptr %t3103, i32 32
  store i8 87, ptr %t3136
  %t3137 = getelementptr i8, ptr %t3103, i32 33
  store i8 79, ptr %t3137
  %t3138 = getelementptr i8, ptr %t3103, i32 34
  store i8 32, ptr %t3138
  %t3139 = getelementptr i8, ptr %t3103, i32 35
  store i8 32, ptr %t3139
  %t3140 = getelementptr i8, ptr %t3103, i32 36
  store i8 32, ptr %t3140
  %t3141 = getelementptr i8, ptr %t3103, i32 37
  store i8 32, ptr %t3141
  %t3142 = alloca i32
  store i32 0, ptr %t3142
  br label %str_loop_cond478
str_loop_cond478:
  %t3143 = load i32, ptr %t3142
  %t3144 = icmp slt i32 %t3143, 38
  br i1 %t3144, label %str_loop_body479, label %str_loop_end483
str_loop_body479:
  %t3145 = icmp slt i32 %t3143, 38
  br i1 %t3145, label %str_copy480, label %str_pad481
str_copy480:
  %t3146 = getelementptr i8, ptr %t3103, i32 %t3143
  %t3147 = load i8, ptr %t3146
  %t3148 = getelementptr i8, ptr %t3102, i32 %t3143
  store i8 %t3147, ptr %t3148
  br label %str_loop_inc482
str_pad481:
  %t3149 = getelementptr i8, ptr %t3102, i32 %t3143
  store i8 32, ptr %t3149
  br label %str_loop_inc482
str_loop_inc482:
  %t3150 = add i32 %t3143, 1
  store i32 %t3150, ptr %t3142
  br label %str_loop_cond478
str_loop_end483:
  %t3151 = sext i32 3 to i64
  %t3152 = sub i64 %t3151, 1
  %t3153 = mul i64 %t3152, 1
  %t3154 = add i64 0, %t3153
  %t3155 = mul i64 %t3154, 38
  %t3156 = getelementptr i8, ptr %t6, i64 %t3155
  %t3157 = alloca i8, i32 38
  %t3158 = getelementptr i8, ptr %t3157, i32 0
  store i8 32, ptr %t3158
  %t3159 = getelementptr i8, ptr %t3157, i32 1
  store i8 32, ptr %t3159
  %t3160 = getelementptr i8, ptr %t3157, i32 2
  store i8 32, ptr %t3160
  %t3161 = getelementptr i8, ptr %t3157, i32 3
  store i8 53, ptr %t3161
  %t3162 = getelementptr i8, ptr %t3157, i32 4
  store i8 46, ptr %t3162
  %t3163 = getelementptr i8, ptr %t3157, i32 5
  store i8 50, ptr %t3163
  %t3164 = getelementptr i8, ptr %t3157, i32 6
  store i8 51, ptr %t3164
  %t3165 = getelementptr i8, ptr %t3157, i32 7
  store i8 52, ptr %t3165
  %t3166 = getelementptr i8, ptr %t3157, i32 8
  store i8 53, ptr %t3166
  %t3167 = getelementptr i8, ptr %t3157, i32 9
  store i8 32, ptr %t3167
  %t3168 = getelementptr i8, ptr %t3157, i32 10
  store i8 32, ptr %t3168
  %t3169 = getelementptr i8, ptr %t3157, i32 11
  store i8 32, ptr %t3169
  %t3170 = getelementptr i8, ptr %t3157, i32 12
  store i8 43, ptr %t3170
  %t3171 = getelementptr i8, ptr %t3157, i32 13
  store i8 53, ptr %t3171
  %t3172 = getelementptr i8, ptr %t3157, i32 14
  store i8 32, ptr %t3172
  %t3173 = getelementptr i8, ptr %t3157, i32 15
  store i8 66, ptr %t3173
  %t3174 = getelementptr i8, ptr %t3157, i32 16
  store i8 86, ptr %t3174
  %t3175 = getelementptr i8, ptr %t3157, i32 17
  store i8 83, ptr %t3175
  %t3176 = getelementptr i8, ptr %t3157, i32 18
  store i8 32, ptr %t3176
  %t3177 = getelementptr i8, ptr %t3157, i32 19
  store i8 32, ptr %t3177
  %t3178 = getelementptr i8, ptr %t3157, i32 20
  store i8 32, ptr %t3178
  %t3179 = getelementptr i8, ptr %t3157, i32 21
  store i8 32, ptr %t3179
  %t3180 = getelementptr i8, ptr %t3157, i32 22
  store i8 50, ptr %t3180
  %t3181 = getelementptr i8, ptr %t3157, i32 23
  store i8 46, ptr %t3181
  %t3182 = getelementptr i8, ptr %t3157, i32 24
  store i8 52, ptr %t3182
  %t3183 = getelementptr i8, ptr %t3157, i32 25
  store i8 54, ptr %t3183
  %t3184 = getelementptr i8, ptr %t3157, i32 26
  store i8 57, ptr %t3184
  %t3185 = getelementptr i8, ptr %t3157, i32 27
  store i8 48, ptr %t3185
  %t3186 = getelementptr i8, ptr %t3157, i32 28
  store i8 32, ptr %t3186
  %t3187 = getelementptr i8, ptr %t3157, i32 29
  store i8 84, ptr %t3187
  %t3188 = getelementptr i8, ptr %t3157, i32 30
  store i8 32, ptr %t3188
  %t3189 = getelementptr i8, ptr %t3157, i32 31
  store i8 84, ptr %t3189
  %t3190 = getelementptr i8, ptr %t3157, i32 32
  store i8 87, ptr %t3190
  %t3191 = getelementptr i8, ptr %t3157, i32 33
  store i8 79, ptr %t3191
  %t3192 = getelementptr i8, ptr %t3157, i32 34
  store i8 32, ptr %t3192
  %t3193 = getelementptr i8, ptr %t3157, i32 35
  store i8 32, ptr %t3193
  %t3194 = getelementptr i8, ptr %t3157, i32 36
  store i8 32, ptr %t3194
  %t3195 = getelementptr i8, ptr %t3157, i32 37
  store i8 32, ptr %t3195
  %t3196 = alloca i32
  store i32 0, ptr %t3196
  br label %str_loop_cond484
str_loop_cond484:
  %t3197 = load i32, ptr %t3196
  %t3198 = icmp slt i32 %t3197, 38
  br i1 %t3198, label %str_loop_body485, label %str_loop_end489
str_loop_body485:
  %t3199 = icmp slt i32 %t3197, 38
  br i1 %t3199, label %str_copy486, label %str_pad487
str_copy486:
  %t3200 = getelementptr i8, ptr %t3157, i32 %t3197
  %t3201 = load i8, ptr %t3200
  %t3202 = getelementptr i8, ptr %t3156, i32 %t3197
  store i8 %t3201, ptr %t3202
  br label %str_loop_inc488
str_pad487:
  %t3203 = getelementptr i8, ptr %t3156, i32 %t3197
  store i8 32, ptr %t3203
  br label %str_loop_inc488
str_loop_inc488:
  %t3204 = add i32 %t3197, 1
  store i32 %t3204, ptr %t3196
  br label %str_loop_cond484
str_loop_end489:
  %t3205 = sext i32 4 to i64
  %t3206 = sub i64 %t3205, 1
  %t3207 = mul i64 %t3206, 1
  %t3208 = add i64 0, %t3207
  %t3209 = mul i64 %t3208, 38
  %t3210 = getelementptr i8, ptr %t6, i64 %t3209
  %t3211 = alloca i8, i32 38
  %t3212 = getelementptr i8, ptr %t3211, i32 0
  store i8 32, ptr %t3212
  %t3213 = getelementptr i8, ptr %t3211, i32 1
  store i8 32, ptr %t3213
  %t3214 = getelementptr i8, ptr %t3211, i32 2
  store i8 32, ptr %t3214
  %t3215 = getelementptr i8, ptr %t3211, i32 3
  store i8 53, ptr %t3215
  %t3216 = getelementptr i8, ptr %t3211, i32 4
  store i8 46, ptr %t3216
  %t3217 = getelementptr i8, ptr %t3211, i32 5
  store i8 50, ptr %t3217
  %t3218 = getelementptr i8, ptr %t3211, i32 6
  store i8 51, ptr %t3218
  %t3219 = getelementptr i8, ptr %t3211, i32 7
  store i8 52, ptr %t3219
  %t3220 = getelementptr i8, ptr %t3211, i32 8
  store i8 53, ptr %t3220
  %t3221 = getelementptr i8, ptr %t3211, i32 9
  store i8 32, ptr %t3221
  %t3222 = getelementptr i8, ptr %t3211, i32 10
  store i8 32, ptr %t3222
  %t3223 = getelementptr i8, ptr %t3211, i32 11
  store i8 32, ptr %t3223
  %t3224 = getelementptr i8, ptr %t3211, i32 12
  store i8 43, ptr %t3224
  %t3225 = getelementptr i8, ptr %t3211, i32 13
  store i8 53, ptr %t3225
  %t3226 = getelementptr i8, ptr %t3211, i32 14
  store i8 32, ptr %t3226
  %t3227 = getelementptr i8, ptr %t3211, i32 15
  store i8 66, ptr %t3227
  %t3228 = getelementptr i8, ptr %t3211, i32 16
  store i8 86, ptr %t3228
  %t3229 = getelementptr i8, ptr %t3211, i32 17
  store i8 83, ptr %t3229
  %t3230 = getelementptr i8, ptr %t3211, i32 18
  store i8 32, ptr %t3230
  %t3231 = getelementptr i8, ptr %t3211, i32 19
  store i8 32, ptr %t3231
  %t3232 = getelementptr i8, ptr %t3211, i32 20
  store i8 32, ptr %t3232
  %t3233 = getelementptr i8, ptr %t3211, i32 21
  store i8 43, ptr %t3233
  %t3234 = getelementptr i8, ptr %t3211, i32 22
  store i8 50, ptr %t3234
  %t3235 = getelementptr i8, ptr %t3211, i32 23
  store i8 46, ptr %t3235
  %t3236 = getelementptr i8, ptr %t3211, i32 24
  store i8 52, ptr %t3236
  %t3237 = getelementptr i8, ptr %t3211, i32 25
  store i8 54, ptr %t3237
  %t3238 = getelementptr i8, ptr %t3211, i32 26
  store i8 57, ptr %t3238
  %t3239 = getelementptr i8, ptr %t3211, i32 27
  store i8 48, ptr %t3239
  %t3240 = getelementptr i8, ptr %t3211, i32 28
  store i8 32, ptr %t3240
  %t3241 = getelementptr i8, ptr %t3211, i32 29
  store i8 84, ptr %t3241
  %t3242 = getelementptr i8, ptr %t3211, i32 30
  store i8 32, ptr %t3242
  %t3243 = getelementptr i8, ptr %t3211, i32 31
  store i8 84, ptr %t3243
  %t3244 = getelementptr i8, ptr %t3211, i32 32
  store i8 87, ptr %t3244
  %t3245 = getelementptr i8, ptr %t3211, i32 33
  store i8 79, ptr %t3245
  %t3246 = getelementptr i8, ptr %t3211, i32 34
  store i8 32, ptr %t3246
  %t3247 = getelementptr i8, ptr %t3211, i32 35
  store i8 32, ptr %t3247
  %t3248 = getelementptr i8, ptr %t3211, i32 36
  store i8 32, ptr %t3248
  %t3249 = getelementptr i8, ptr %t3211, i32 37
  store i8 32, ptr %t3249
  %t3250 = alloca i32
  store i32 0, ptr %t3250
  br label %str_loop_cond490
str_loop_cond490:
  %t3251 = load i32, ptr %t3250
  %t3252 = icmp slt i32 %t3251, 38
  br i1 %t3252, label %str_loop_body491, label %str_loop_end495
str_loop_body491:
  %t3253 = icmp slt i32 %t3251, 38
  br i1 %t3253, label %str_copy492, label %str_pad493
str_copy492:
  %t3254 = getelementptr i8, ptr %t3211, i32 %t3251
  %t3255 = load i8, ptr %t3254
  %t3256 = getelementptr i8, ptr %t3210, i32 %t3251
  store i8 %t3255, ptr %t3256
  br label %str_loop_inc494
str_pad493:
  %t3257 = getelementptr i8, ptr %t3210, i32 %t3251
  store i8 32, ptr %t3257
  br label %str_loop_inc494
str_loop_inc494:
  %t3258 = add i32 %t3251, 1
  store i32 %t3258, ptr %t3250
  br label %str_loop_cond490
str_loop_end495:
  %t3259 = sext i32 5 to i64
  %t3260 = sub i64 %t3259, 1
  %t3261 = mul i64 %t3260, 1
  %t3262 = add i64 0, %t3261
  %t3263 = mul i64 %t3262, 38
  %t3264 = getelementptr i8, ptr %t6, i64 %t3263
  %t3265 = alloca i8, i32 38
  %t3266 = getelementptr i8, ptr %t3265, i32 0
  store i8 32, ptr %t3266
  %t3267 = getelementptr i8, ptr %t3265, i32 1
  store i8 32, ptr %t3267
  %t3268 = getelementptr i8, ptr %t3265, i32 2
  store i8 43, ptr %t3268
  %t3269 = getelementptr i8, ptr %t3265, i32 3
  store i8 53, ptr %t3269
  %t3270 = getelementptr i8, ptr %t3265, i32 4
  store i8 46, ptr %t3270
  %t3271 = getelementptr i8, ptr %t3265, i32 5
  store i8 50, ptr %t3271
  %t3272 = getelementptr i8, ptr %t3265, i32 6
  store i8 51, ptr %t3272
  %t3273 = getelementptr i8, ptr %t3265, i32 7
  store i8 52, ptr %t3273
  %t3274 = getelementptr i8, ptr %t3265, i32 8
  store i8 53, ptr %t3274
  %t3275 = getelementptr i8, ptr %t3265, i32 9
  store i8 32, ptr %t3275
  %t3276 = getelementptr i8, ptr %t3265, i32 10
  store i8 32, ptr %t3276
  %t3277 = getelementptr i8, ptr %t3265, i32 11
  store i8 32, ptr %t3277
  %t3278 = getelementptr i8, ptr %t3265, i32 12
  store i8 32, ptr %t3278
  %t3279 = getelementptr i8, ptr %t3265, i32 13
  store i8 53, ptr %t3279
  %t3280 = getelementptr i8, ptr %t3265, i32 14
  store i8 32, ptr %t3280
  %t3281 = getelementptr i8, ptr %t3265, i32 15
  store i8 66, ptr %t3281
  %t3282 = getelementptr i8, ptr %t3265, i32 16
  store i8 86, ptr %t3282
  %t3283 = getelementptr i8, ptr %t3265, i32 17
  store i8 83, ptr %t3283
  %t3284 = getelementptr i8, ptr %t3265, i32 18
  store i8 32, ptr %t3284
  %t3285 = getelementptr i8, ptr %t3265, i32 19
  store i8 32, ptr %t3285
  %t3286 = getelementptr i8, ptr %t3265, i32 20
  store i8 32, ptr %t3286
  %t3287 = getelementptr i8, ptr %t3265, i32 21
  store i8 32, ptr %t3287
  %t3288 = getelementptr i8, ptr %t3265, i32 22
  store i8 50, ptr %t3288
  %t3289 = getelementptr i8, ptr %t3265, i32 23
  store i8 46, ptr %t3289
  %t3290 = getelementptr i8, ptr %t3265, i32 24
  store i8 52, ptr %t3290
  %t3291 = getelementptr i8, ptr %t3265, i32 25
  store i8 54, ptr %t3291
  %t3292 = getelementptr i8, ptr %t3265, i32 26
  store i8 57, ptr %t3292
  %t3293 = getelementptr i8, ptr %t3265, i32 27
  store i8 48, ptr %t3293
  %t3294 = getelementptr i8, ptr %t3265, i32 28
  store i8 32, ptr %t3294
  %t3295 = getelementptr i8, ptr %t3265, i32 29
  store i8 84, ptr %t3295
  %t3296 = getelementptr i8, ptr %t3265, i32 30
  store i8 32, ptr %t3296
  %t3297 = getelementptr i8, ptr %t3265, i32 31
  store i8 84, ptr %t3297
  %t3298 = getelementptr i8, ptr %t3265, i32 32
  store i8 87, ptr %t3298
  %t3299 = getelementptr i8, ptr %t3265, i32 33
  store i8 79, ptr %t3299
  %t3300 = getelementptr i8, ptr %t3265, i32 34
  store i8 32, ptr %t3300
  %t3301 = getelementptr i8, ptr %t3265, i32 35
  store i8 32, ptr %t3301
  %t3302 = getelementptr i8, ptr %t3265, i32 36
  store i8 32, ptr %t3302
  %t3303 = getelementptr i8, ptr %t3265, i32 37
  store i8 32, ptr %t3303
  %t3304 = alloca i32
  store i32 0, ptr %t3304
  br label %str_loop_cond496
str_loop_cond496:
  %t3305 = load i32, ptr %t3304
  %t3306 = icmp slt i32 %t3305, 38
  br i1 %t3306, label %str_loop_body497, label %str_loop_end501
str_loop_body497:
  %t3307 = icmp slt i32 %t3305, 38
  br i1 %t3307, label %str_copy498, label %str_pad499
str_copy498:
  %t3308 = getelementptr i8, ptr %t3265, i32 %t3305
  %t3309 = load i8, ptr %t3308
  %t3310 = getelementptr i8, ptr %t3264, i32 %t3305
  store i8 %t3309, ptr %t3310
  br label %str_loop_inc500
str_pad499:
  %t3311 = getelementptr i8, ptr %t3264, i32 %t3305
  store i8 32, ptr %t3311
  br label %str_loop_inc500
str_loop_inc500:
  %t3312 = add i32 %t3305, 1
  store i32 %t3312, ptr %t3304
  br label %str_loop_cond496
str_loop_end501:
  %t3313 = sext i32 6 to i64
  %t3314 = sub i64 %t3313, 1
  %t3315 = mul i64 %t3314, 1
  %t3316 = add i64 0, %t3315
  %t3317 = mul i64 %t3316, 38
  %t3318 = getelementptr i8, ptr %t6, i64 %t3317
  %t3319 = alloca i8, i32 38
  %t3320 = getelementptr i8, ptr %t3319, i32 0
  store i8 32, ptr %t3320
  %t3321 = getelementptr i8, ptr %t3319, i32 1
  store i8 32, ptr %t3321
  %t3322 = getelementptr i8, ptr %t3319, i32 2
  store i8 43, ptr %t3322
  %t3323 = getelementptr i8, ptr %t3319, i32 3
  store i8 53, ptr %t3323
  %t3324 = getelementptr i8, ptr %t3319, i32 4
  store i8 46, ptr %t3324
  %t3325 = getelementptr i8, ptr %t3319, i32 5
  store i8 50, ptr %t3325
  %t3326 = getelementptr i8, ptr %t3319, i32 6
  store i8 51, ptr %t3326
  %t3327 = getelementptr i8, ptr %t3319, i32 7
  store i8 52, ptr %t3327
  %t3328 = getelementptr i8, ptr %t3319, i32 8
  store i8 53, ptr %t3328
  %t3329 = getelementptr i8, ptr %t3319, i32 9
  store i8 32, ptr %t3329
  %t3330 = getelementptr i8, ptr %t3319, i32 10
  store i8 32, ptr %t3330
  %t3331 = getelementptr i8, ptr %t3319, i32 11
  store i8 32, ptr %t3331
  %t3332 = getelementptr i8, ptr %t3319, i32 12
  store i8 32, ptr %t3332
  %t3333 = getelementptr i8, ptr %t3319, i32 13
  store i8 53, ptr %t3333
  %t3334 = getelementptr i8, ptr %t3319, i32 14
  store i8 32, ptr %t3334
  %t3335 = getelementptr i8, ptr %t3319, i32 15
  store i8 66, ptr %t3335
  %t3336 = getelementptr i8, ptr %t3319, i32 16
  store i8 86, ptr %t3336
  %t3337 = getelementptr i8, ptr %t3319, i32 17
  store i8 83, ptr %t3337
  %t3338 = getelementptr i8, ptr %t3319, i32 18
  store i8 32, ptr %t3338
  %t3339 = getelementptr i8, ptr %t3319, i32 19
  store i8 32, ptr %t3339
  %t3340 = getelementptr i8, ptr %t3319, i32 20
  store i8 32, ptr %t3340
  %t3341 = getelementptr i8, ptr %t3319, i32 21
  store i8 43, ptr %t3341
  %t3342 = getelementptr i8, ptr %t3319, i32 22
  store i8 50, ptr %t3342
  %t3343 = getelementptr i8, ptr %t3319, i32 23
  store i8 46, ptr %t3343
  %t3344 = getelementptr i8, ptr %t3319, i32 24
  store i8 52, ptr %t3344
  %t3345 = getelementptr i8, ptr %t3319, i32 25
  store i8 54, ptr %t3345
  %t3346 = getelementptr i8, ptr %t3319, i32 26
  store i8 57, ptr %t3346
  %t3347 = getelementptr i8, ptr %t3319, i32 27
  store i8 48, ptr %t3347
  %t3348 = getelementptr i8, ptr %t3319, i32 28
  store i8 32, ptr %t3348
  %t3349 = getelementptr i8, ptr %t3319, i32 29
  store i8 84, ptr %t3349
  %t3350 = getelementptr i8, ptr %t3319, i32 30
  store i8 32, ptr %t3350
  %t3351 = getelementptr i8, ptr %t3319, i32 31
  store i8 84, ptr %t3351
  %t3352 = getelementptr i8, ptr %t3319, i32 32
  store i8 87, ptr %t3352
  %t3353 = getelementptr i8, ptr %t3319, i32 33
  store i8 79, ptr %t3353
  %t3354 = getelementptr i8, ptr %t3319, i32 34
  store i8 32, ptr %t3354
  %t3355 = getelementptr i8, ptr %t3319, i32 35
  store i8 32, ptr %t3355
  %t3356 = getelementptr i8, ptr %t3319, i32 36
  store i8 32, ptr %t3356
  %t3357 = getelementptr i8, ptr %t3319, i32 37
  store i8 32, ptr %t3357
  %t3358 = alloca i32
  store i32 0, ptr %t3358
  br label %str_loop_cond502
str_loop_cond502:
  %t3359 = load i32, ptr %t3358
  %t3360 = icmp slt i32 %t3359, 38
  br i1 %t3360, label %str_loop_body503, label %str_loop_end507
str_loop_body503:
  %t3361 = icmp slt i32 %t3359, 38
  br i1 %t3361, label %str_copy504, label %str_pad505
str_copy504:
  %t3362 = getelementptr i8, ptr %t3319, i32 %t3359
  %t3363 = load i8, ptr %t3362
  %t3364 = getelementptr i8, ptr %t3318, i32 %t3359
  store i8 %t3363, ptr %t3364
  br label %str_loop_inc506
str_pad505:
  %t3365 = getelementptr i8, ptr %t3318, i32 %t3359
  store i8 32, ptr %t3365
  br label %str_loop_inc506
str_loop_inc506:
  %t3366 = add i32 %t3359, 1
  store i32 %t3366, ptr %t3358
  br label %str_loop_cond502
str_loop_end507:
  %t3367 = sext i32 7 to i64
  %t3368 = sub i64 %t3367, 1
  %t3369 = mul i64 %t3368, 1
  %t3370 = add i64 0, %t3369
  %t3371 = mul i64 %t3370, 38
  %t3372 = getelementptr i8, ptr %t6, i64 %t3371
  %t3373 = alloca i8, i32 38
  %t3374 = getelementptr i8, ptr %t3373, i32 0
  store i8 32, ptr %t3374
  %t3375 = getelementptr i8, ptr %t3373, i32 1
  store i8 32, ptr %t3375
  %t3376 = getelementptr i8, ptr %t3373, i32 2
  store i8 43, ptr %t3376
  %t3377 = getelementptr i8, ptr %t3373, i32 3
  store i8 53, ptr %t3377
  %t3378 = getelementptr i8, ptr %t3373, i32 4
  store i8 46, ptr %t3378
  %t3379 = getelementptr i8, ptr %t3373, i32 5
  store i8 50, ptr %t3379
  %t3380 = getelementptr i8, ptr %t3373, i32 6
  store i8 51, ptr %t3380
  %t3381 = getelementptr i8, ptr %t3373, i32 7
  store i8 52, ptr %t3381
  %t3382 = getelementptr i8, ptr %t3373, i32 8
  store i8 53, ptr %t3382
  %t3383 = getelementptr i8, ptr %t3373, i32 9
  store i8 32, ptr %t3383
  %t3384 = getelementptr i8, ptr %t3373, i32 10
  store i8 32, ptr %t3384
  %t3385 = getelementptr i8, ptr %t3373, i32 11
  store i8 32, ptr %t3385
  %t3386 = getelementptr i8, ptr %t3373, i32 12
  store i8 43, ptr %t3386
  %t3387 = getelementptr i8, ptr %t3373, i32 13
  store i8 53, ptr %t3387
  %t3388 = getelementptr i8, ptr %t3373, i32 14
  store i8 32, ptr %t3388
  %t3389 = getelementptr i8, ptr %t3373, i32 15
  store i8 66, ptr %t3389
  %t3390 = getelementptr i8, ptr %t3373, i32 16
  store i8 86, ptr %t3390
  %t3391 = getelementptr i8, ptr %t3373, i32 17
  store i8 83, ptr %t3391
  %t3392 = getelementptr i8, ptr %t3373, i32 18
  store i8 32, ptr %t3392
  %t3393 = getelementptr i8, ptr %t3373, i32 19
  store i8 32, ptr %t3393
  %t3394 = getelementptr i8, ptr %t3373, i32 20
  store i8 32, ptr %t3394
  %t3395 = getelementptr i8, ptr %t3373, i32 21
  store i8 32, ptr %t3395
  %t3396 = getelementptr i8, ptr %t3373, i32 22
  store i8 50, ptr %t3396
  %t3397 = getelementptr i8, ptr %t3373, i32 23
  store i8 46, ptr %t3397
  %t3398 = getelementptr i8, ptr %t3373, i32 24
  store i8 52, ptr %t3398
  %t3399 = getelementptr i8, ptr %t3373, i32 25
  store i8 54, ptr %t3399
  %t3400 = getelementptr i8, ptr %t3373, i32 26
  store i8 57, ptr %t3400
  %t3401 = getelementptr i8, ptr %t3373, i32 27
  store i8 48, ptr %t3401
  %t3402 = getelementptr i8, ptr %t3373, i32 28
  store i8 32, ptr %t3402
  %t3403 = getelementptr i8, ptr %t3373, i32 29
  store i8 84, ptr %t3403
  %t3404 = getelementptr i8, ptr %t3373, i32 30
  store i8 32, ptr %t3404
  %t3405 = getelementptr i8, ptr %t3373, i32 31
  store i8 84, ptr %t3405
  %t3406 = getelementptr i8, ptr %t3373, i32 32
  store i8 87, ptr %t3406
  %t3407 = getelementptr i8, ptr %t3373, i32 33
  store i8 79, ptr %t3407
  %t3408 = getelementptr i8, ptr %t3373, i32 34
  store i8 32, ptr %t3408
  %t3409 = getelementptr i8, ptr %t3373, i32 35
  store i8 32, ptr %t3409
  %t3410 = getelementptr i8, ptr %t3373, i32 36
  store i8 32, ptr %t3410
  %t3411 = getelementptr i8, ptr %t3373, i32 37
  store i8 32, ptr %t3411
  %t3412 = alloca i32
  store i32 0, ptr %t3412
  br label %str_loop_cond508
str_loop_cond508:
  %t3413 = load i32, ptr %t3412
  %t3414 = icmp slt i32 %t3413, 38
  br i1 %t3414, label %str_loop_body509, label %str_loop_end513
str_loop_body509:
  %t3415 = icmp slt i32 %t3413, 38
  br i1 %t3415, label %str_copy510, label %str_pad511
str_copy510:
  %t3416 = getelementptr i8, ptr %t3373, i32 %t3413
  %t3417 = load i8, ptr %t3416
  %t3418 = getelementptr i8, ptr %t3372, i32 %t3413
  store i8 %t3417, ptr %t3418
  br label %str_loop_inc512
str_pad511:
  %t3419 = getelementptr i8, ptr %t3372, i32 %t3413
  store i8 32, ptr %t3419
  br label %str_loop_inc512
str_loop_inc512:
  %t3420 = add i32 %t3413, 1
  store i32 %t3420, ptr %t3412
  br label %str_loop_cond508
str_loop_end513:
  %t3421 = sext i32 8 to i64
  %t3422 = sub i64 %t3421, 1
  %t3423 = mul i64 %t3422, 1
  %t3424 = add i64 0, %t3423
  %t3425 = mul i64 %t3424, 38
  %t3426 = getelementptr i8, ptr %t6, i64 %t3425
  %t3427 = alloca i8, i32 38
  %t3428 = getelementptr i8, ptr %t3427, i32 0
  store i8 32, ptr %t3428
  %t3429 = getelementptr i8, ptr %t3427, i32 1
  store i8 32, ptr %t3429
  %t3430 = getelementptr i8, ptr %t3427, i32 2
  store i8 43, ptr %t3430
  %t3431 = getelementptr i8, ptr %t3427, i32 3
  store i8 53, ptr %t3431
  %t3432 = getelementptr i8, ptr %t3427, i32 4
  store i8 46, ptr %t3432
  %t3433 = getelementptr i8, ptr %t3427, i32 5
  store i8 50, ptr %t3433
  %t3434 = getelementptr i8, ptr %t3427, i32 6
  store i8 51, ptr %t3434
  %t3435 = getelementptr i8, ptr %t3427, i32 7
  store i8 52, ptr %t3435
  %t3436 = getelementptr i8, ptr %t3427, i32 8
  store i8 53, ptr %t3436
  %t3437 = getelementptr i8, ptr %t3427, i32 9
  store i8 32, ptr %t3437
  %t3438 = getelementptr i8, ptr %t3427, i32 10
  store i8 32, ptr %t3438
  %t3439 = getelementptr i8, ptr %t3427, i32 11
  store i8 32, ptr %t3439
  %t3440 = getelementptr i8, ptr %t3427, i32 12
  store i8 43, ptr %t3440
  %t3441 = getelementptr i8, ptr %t3427, i32 13
  store i8 53, ptr %t3441
  %t3442 = getelementptr i8, ptr %t3427, i32 14
  store i8 32, ptr %t3442
  %t3443 = getelementptr i8, ptr %t3427, i32 15
  store i8 66, ptr %t3443
  %t3444 = getelementptr i8, ptr %t3427, i32 16
  store i8 86, ptr %t3444
  %t3445 = getelementptr i8, ptr %t3427, i32 17
  store i8 83, ptr %t3445
  %t3446 = getelementptr i8, ptr %t3427, i32 18
  store i8 32, ptr %t3446
  %t3447 = getelementptr i8, ptr %t3427, i32 19
  store i8 32, ptr %t3447
  %t3448 = getelementptr i8, ptr %t3427, i32 20
  store i8 32, ptr %t3448
  %t3449 = getelementptr i8, ptr %t3427, i32 21
  store i8 43, ptr %t3449
  %t3450 = getelementptr i8, ptr %t3427, i32 22
  store i8 50, ptr %t3450
  %t3451 = getelementptr i8, ptr %t3427, i32 23
  store i8 46, ptr %t3451
  %t3452 = getelementptr i8, ptr %t3427, i32 24
  store i8 52, ptr %t3452
  %t3453 = getelementptr i8, ptr %t3427, i32 25
  store i8 54, ptr %t3453
  %t3454 = getelementptr i8, ptr %t3427, i32 26
  store i8 57, ptr %t3454
  %t3455 = getelementptr i8, ptr %t3427, i32 27
  store i8 48, ptr %t3455
  %t3456 = getelementptr i8, ptr %t3427, i32 28
  store i8 32, ptr %t3456
  %t3457 = getelementptr i8, ptr %t3427, i32 29
  store i8 84, ptr %t3457
  %t3458 = getelementptr i8, ptr %t3427, i32 30
  store i8 32, ptr %t3458
  %t3459 = getelementptr i8, ptr %t3427, i32 31
  store i8 84, ptr %t3459
  %t3460 = getelementptr i8, ptr %t3427, i32 32
  store i8 87, ptr %t3460
  %t3461 = getelementptr i8, ptr %t3427, i32 33
  store i8 79, ptr %t3461
  %t3462 = getelementptr i8, ptr %t3427, i32 34
  store i8 32, ptr %t3462
  %t3463 = getelementptr i8, ptr %t3427, i32 35
  store i8 32, ptr %t3463
  %t3464 = getelementptr i8, ptr %t3427, i32 36
  store i8 32, ptr %t3464
  %t3465 = getelementptr i8, ptr %t3427, i32 37
  store i8 32, ptr %t3465
  %t3466 = alloca i32
  store i32 0, ptr %t3466
  br label %str_loop_cond514
str_loop_cond514:
  %t3467 = load i32, ptr %t3466
  %t3468 = icmp slt i32 %t3467, 38
  br i1 %t3468, label %str_loop_body515, label %str_loop_end519
str_loop_body515:
  %t3469 = icmp slt i32 %t3467, 38
  br i1 %t3469, label %str_copy516, label %str_pad517
str_copy516:
  %t3470 = getelementptr i8, ptr %t3427, i32 %t3467
  %t3471 = load i8, ptr %t3470
  %t3472 = getelementptr i8, ptr %t3426, i32 %t3467
  store i8 %t3471, ptr %t3472
  br label %str_loop_inc518
str_pad517:
  %t3473 = getelementptr i8, ptr %t3426, i32 %t3467
  store i8 32, ptr %t3473
  br label %str_loop_inc518
str_loop_inc518:
  %t3474 = add i32 %t3467, 1
  store i32 %t3474, ptr %t3466
  br label %str_loop_cond514
str_loop_end519:
  br label %do_prelude520
do_prelude520:
  store i32 1, ptr %t30
  %t3475 = icmp sle i32 1, 8
  %t3476 = icmp ne i32 1, 0
  br i1 %t3476, label %do_trip_range523, label %do_trip_zero_step524
do_trip_zero_step524:
  %t3477 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t3477, i32 388, i32 7)
  %t3478 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t3478)
  call void @llvm.trap()
  unreachable
do_trip_range523:
  br i1 %t3475, label %do_trip_calc521, label %do_trip_empty522
do_trip_calc521:
  %t3479 = sub i32 8, 1
  %t3480 = add i32 %t3479, 1
  %t3481 = sdiv i32 %t3480, 1
  %t3482 = sext i32 %t3481 to i64
  br label %do_trip_done525
do_trip_empty522:
  br label %do_trip_done525
do_trip_done525:
  %t3483 = phi i64 [ %t3482, %do_trip_calc521 ], [ 0, %do_trip_empty522 ]
  br label %do_test526
do_test526:
  %t3484 = phi i64 [ 0, %do_trip_done525 ], [ %t3485, %do_inc527 ]
  %t3486 = icmp slt i64 %t3484, %t3483
  br i1 %t3486, label %bb283, label %bb286
bb283:
  %t3487 = load i32, ptr %t30
  %t3488 = sext i32 %t3487 to i64
  %t3489 = sub i64 %t3488, 1
  %t3490 = mul i64 %t3489, 1
  %t3491 = add i64 0, %t3490
  %t3492 = mul i64 %t3491, 38
  %t3493 = getelementptr i8, ptr %t6, i64 %t3492
  %t3494 = call i32 @col6forge_char_compare(ptr %t4, i32 38, ptr %t3493, i32 38)
  %t3495 = icmp eq i32 %t3494, 0
  br i1 %t3495, label %if_then528, label %bb284
if_then528:
  store i32 1, ptr %t29
  br label %bb284
bb284:
  %t3496 = load i32, ptr %t29
  %t3497 = sub i32 %t3496, 1
  %t3498 = icmp slt i32 %t3497, 0
  br i1 %t3498, label %L40121, label %arith_if_zero529
arith_if_zero529:
  %t3499 = icmp eq i32 %t3497, 0
  br i1 %t3499, label %L10120, label %L40121
L40121:
  br label %do_inc527
do_inc527:
  %t3500 = load i32, ptr %t30
  %t3501 = add i32 %t3500, 1
  store i32 %t3501, ptr %t30
  %t3485 = add i64 %t3484, 1
  br label %do_test526
bb286:
  br label %L20120
L10120:
  %t3502 = load i32, ptr %t17
  %t3503 = add i32 %t3502, 1
  store i32 %t3503, ptr %t17
  br label %bb288
bb288:
  %t3504 = load i32, ptr %t26
  %t3505 = load i32, ptr %t27
  %t3506 = getelementptr [19 x i8], ptr @str17, i32 0, i32 0
  %t3507 = alloca i32, i32 1
  %t3508 = getelementptr i32, ptr %t3507, i32 0
  store i32 %t3505, ptr %t3508
  %t3509 = alloca ptr, i32 1
  %t3510 = getelementptr ptr, ptr %t3509, i32 0
  store ptr %t3508, ptr %t3510
  %t3511 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3504, ptr %t3506, ptr %t3509, ptr %t3511, i32 1, i32 0)
  br label %bb289
bb289:
  br label %L121
L20120:
  %t3512 = load i32, ptr %t18
  %t3513 = add i32 %t3512, 1
  store i32 %t3513, ptr %t18
  br label %bb291
bb291:
  %t3514 = alloca i8, i32 38
  %t3515 = getelementptr i8, ptr %t3514, i32 0
  store i8 32, ptr %t3515
  %t3516 = getelementptr i8, ptr %t3514, i32 1
  store i8 32, ptr %t3516
  %t3517 = getelementptr i8, ptr %t3514, i32 2
  store i8 32, ptr %t3517
  %t3518 = getelementptr i8, ptr %t3514, i32 3
  store i8 53, ptr %t3518
  %t3519 = getelementptr i8, ptr %t3514, i32 4
  store i8 46, ptr %t3519
  %t3520 = getelementptr i8, ptr %t3514, i32 5
  store i8 50, ptr %t3520
  %t3521 = getelementptr i8, ptr %t3514, i32 6
  store i8 51, ptr %t3521
  %t3522 = getelementptr i8, ptr %t3514, i32 7
  store i8 52, ptr %t3522
  %t3523 = getelementptr i8, ptr %t3514, i32 8
  store i8 53, ptr %t3523
  %t3524 = getelementptr i8, ptr %t3514, i32 9
  store i8 32, ptr %t3524
  %t3525 = getelementptr i8, ptr %t3514, i32 10
  store i8 32, ptr %t3525
  %t3526 = getelementptr i8, ptr %t3514, i32 11
  store i8 32, ptr %t3526
  %t3527 = getelementptr i8, ptr %t3514, i32 12
  store i8 32, ptr %t3527
  %t3528 = getelementptr i8, ptr %t3514, i32 13
  store i8 53, ptr %t3528
  %t3529 = getelementptr i8, ptr %t3514, i32 14
  store i8 32, ptr %t3529
  %t3530 = getelementptr i8, ptr %t3514, i32 15
  store i8 66, ptr %t3530
  %t3531 = getelementptr i8, ptr %t3514, i32 16
  store i8 86, ptr %t3531
  %t3532 = getelementptr i8, ptr %t3514, i32 17
  store i8 83, ptr %t3532
  %t3533 = getelementptr i8, ptr %t3514, i32 18
  store i8 32, ptr %t3533
  %t3534 = getelementptr i8, ptr %t3514, i32 19
  store i8 32, ptr %t3534
  %t3535 = getelementptr i8, ptr %t3514, i32 20
  store i8 32, ptr %t3535
  %t3536 = getelementptr i8, ptr %t3514, i32 21
  store i8 32, ptr %t3536
  %t3537 = getelementptr i8, ptr %t3514, i32 22
  store i8 50, ptr %t3537
  %t3538 = getelementptr i8, ptr %t3514, i32 23
  store i8 46, ptr %t3538
  %t3539 = getelementptr i8, ptr %t3514, i32 24
  store i8 52, ptr %t3539
  %t3540 = getelementptr i8, ptr %t3514, i32 25
  store i8 54, ptr %t3540
  %t3541 = getelementptr i8, ptr %t3514, i32 26
  store i8 57, ptr %t3541
  %t3542 = getelementptr i8, ptr %t3514, i32 27
  store i8 48, ptr %t3542
  %t3543 = getelementptr i8, ptr %t3514, i32 28
  store i8 32, ptr %t3543
  %t3544 = getelementptr i8, ptr %t3514, i32 29
  store i8 84, ptr %t3544
  %t3545 = getelementptr i8, ptr %t3514, i32 30
  store i8 32, ptr %t3545
  %t3546 = getelementptr i8, ptr %t3514, i32 31
  store i8 84, ptr %t3546
  %t3547 = getelementptr i8, ptr %t3514, i32 32
  store i8 87, ptr %t3547
  %t3548 = getelementptr i8, ptr %t3514, i32 33
  store i8 79, ptr %t3548
  %t3549 = getelementptr i8, ptr %t3514, i32 34
  store i8 32, ptr %t3549
  %t3550 = getelementptr i8, ptr %t3514, i32 35
  store i8 32, ptr %t3550
  %t3551 = getelementptr i8, ptr %t3514, i32 36
  store i8 32, ptr %t3551
  %t3552 = getelementptr i8, ptr %t3514, i32 37
  store i8 32, ptr %t3552
  %t3553 = alloca i32
  store i32 0, ptr %t3553
  br label %str_loop_cond530
str_loop_cond530:
  %t3554 = load i32, ptr %t3553
  %t3555 = icmp slt i32 %t3554, 38
  br i1 %t3555, label %str_loop_body531, label %str_loop_end535
str_loop_body531:
  %t3556 = icmp slt i32 %t3554, 38
  br i1 %t3556, label %str_copy532, label %str_pad533
str_copy532:
  %t3557 = getelementptr i8, ptr %t3514, i32 %t3554
  %t3558 = load i8, ptr %t3557
  %t3559 = getelementptr i8, ptr %t5, i32 %t3554
  store i8 %t3558, ptr %t3559
  br label %str_loop_inc534
str_pad533:
  %t3560 = getelementptr i8, ptr %t5, i32 %t3554
  store i8 32, ptr %t3560
  br label %str_loop_inc534
str_loop_inc534:
  %t3561 = add i32 %t3554, 1
  store i32 %t3561, ptr %t3553
  br label %str_loop_cond530
str_loop_end535:
  %t3562 = alloca i8, i32 29
  %t3563 = getelementptr i8, ptr %t3562, i32 0
  store i8 67, ptr %t3563
  %t3564 = getelementptr i8, ptr %t3562, i32 1
  store i8 79, ptr %t3564
  %t3565 = getelementptr i8, ptr %t3562, i32 2
  store i8 77, ptr %t3565
  %t3566 = getelementptr i8, ptr %t3562, i32 3
  store i8 80, ptr %t3566
  %t3567 = getelementptr i8, ptr %t3562, i32 4
  store i8 85, ptr %t3567
  %t3568 = getelementptr i8, ptr %t3562, i32 5
  store i8 84, ptr %t3568
  %t3569 = getelementptr i8, ptr %t3562, i32 6
  store i8 69, ptr %t3569
  %t3570 = getelementptr i8, ptr %t3562, i32 7
  store i8 68, ptr %t3570
  %t3571 = getelementptr i8, ptr %t3562, i32 8
  store i8 32, ptr %t3571
  %t3572 = getelementptr i8, ptr %t3562, i32 9
  store i8 86, ptr %t3572
  %t3573 = getelementptr i8, ptr %t3562, i32 10
  store i8 65, ptr %t3573
  %t3574 = getelementptr i8, ptr %t3562, i32 11
  store i8 76, ptr %t3574
  %t3575 = getelementptr i8, ptr %t3562, i32 12
  store i8 85, ptr %t3575
  %t3576 = getelementptr i8, ptr %t3562, i32 13
  store i8 69, ptr %t3576
  %t3577 = getelementptr i8, ptr %t3562, i32 14
  store i8 32, ptr %t3577
  %t3578 = getelementptr i8, ptr %t3562, i32 15
  store i8 78, ptr %t3578
  %t3579 = getelementptr i8, ptr %t3562, i32 16
  store i8 79, ptr %t3579
  %t3580 = getelementptr i8, ptr %t3562, i32 17
  store i8 84, ptr %t3580
  %t3581 = getelementptr i8, ptr %t3562, i32 18
  store i8 32, ptr %t3581
  %t3582 = getelementptr i8, ptr %t3562, i32 19
  store i8 67, ptr %t3582
  %t3583 = getelementptr i8, ptr %t3562, i32 20
  store i8 79, ptr %t3583
  %t3584 = getelementptr i8, ptr %t3562, i32 21
  store i8 78, ptr %t3584
  %t3585 = getelementptr i8, ptr %t3562, i32 22
  store i8 83, ptr %t3585
  %t3586 = getelementptr i8, ptr %t3562, i32 23
  store i8 73, ptr %t3586
  %t3587 = getelementptr i8, ptr %t3562, i32 24
  store i8 83, ptr %t3587
  %t3588 = getelementptr i8, ptr %t3562, i32 25
  store i8 84, ptr %t3588
  %t3589 = getelementptr i8, ptr %t3562, i32 26
  store i8 69, ptr %t3589
  %t3590 = getelementptr i8, ptr %t3562, i32 27
  store i8 78, ptr %t3590
  %t3591 = getelementptr i8, ptr %t3562, i32 28
  store i8 84, ptr %t3591
  %t3592 = alloca i32
  store i32 0, ptr %t3592
  br label %str_loop_cond536
str_loop_cond536:
  %t3593 = load i32, ptr %t3592
  %t3594 = icmp slt i32 %t3593, 31
  br i1 %t3594, label %str_loop_body537, label %str_loop_end541
str_loop_body537:
  %t3595 = icmp slt i32 %t3593, 29
  br i1 %t3595, label %str_copy538, label %str_pad539
str_copy538:
  %t3596 = getelementptr i8, ptr %t3562, i32 %t3593
  %t3597 = load i8, ptr %t3596
  %t3598 = getelementptr i8, ptr %t15, i32 %t3593
  store i8 %t3597, ptr %t3598
  br label %str_loop_inc540
str_pad539:
  %t3599 = getelementptr i8, ptr %t15, i32 %t3593
  store i8 32, ptr %t3599
  br label %str_loop_inc540
str_loop_inc540:
  %t3600 = add i32 %t3593, 1
  store i32 %t3600, ptr %t3592
  br label %str_loop_cond536
str_loop_end541:
  %t3601 = load i32, ptr %t26
  %t3602 = load i32, ptr %t27
  %t3603 = load i32, ptr %t27
  %t3604 = getelementptr [56 x i8], ptr @str18, i32 0, i32 0
  %t3605 = alloca i32, i32 3
  %t3606 = getelementptr i32, ptr %t3605, i32 0
  store i32 %t3603, ptr %t3606
  %t3607 = getelementptr i32, ptr %t3605, i32 1
  store i32 31, ptr %t3607
  %t3608 = getelementptr i32, ptr %t3605, i32 2
  store i32 31, ptr %t3608
  %t3609 = alloca ptr, i32 4
  %t3610 = getelementptr ptr, ptr %t3609, i32 0
  store ptr %t3606, ptr %t3610
  %t3611 = getelementptr ptr, ptr %t3609, i32 1
  store ptr %t3607, ptr %t3611
  %t3612 = getelementptr ptr, ptr %t3609, i32 2
  store ptr %t3608, ptr %t3612
  %t3613 = getelementptr ptr, ptr %t3609, i32 3
  store ptr %t15, ptr %t3613
  %t3614 = getelementptr [5 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3601, ptr %t3604, ptr %t3609, ptr %t3614, i32 4, i32 0)
  br label %bb294
bb294:
  %t3615 = alloca i8, i32 30
  %t3616 = getelementptr i8, ptr %t3615, i32 0
  store i8 87, ptr %t3616
  %t3617 = getelementptr i8, ptr %t3615, i32 1
  store i8 73, ptr %t3617
  %t3618 = getelementptr i8, ptr %t3615, i32 2
  store i8 84, ptr %t3618
  %t3619 = getelementptr i8, ptr %t3615, i32 3
  store i8 72, ptr %t3619
  %t3620 = getelementptr i8, ptr %t3615, i32 4
  store i8 32, ptr %t3620
  %t3621 = getelementptr i8, ptr %t3615, i32 5
  store i8 80, ptr %t3621
  %t3622 = getelementptr i8, ptr %t3615, i32 6
  store i8 69, ptr %t3622
  %t3623 = getelementptr i8, ptr %t3615, i32 7
  store i8 82, ptr %t3623
  %t3624 = getelementptr i8, ptr %t3615, i32 8
  store i8 77, ptr %t3624
  %t3625 = getelementptr i8, ptr %t3615, i32 9
  store i8 73, ptr %t3625
  %t3626 = getelementptr i8, ptr %t3615, i32 10
  store i8 83, ptr %t3626
  %t3627 = getelementptr i8, ptr %t3615, i32 11
  store i8 83, ptr %t3627
  %t3628 = getelementptr i8, ptr %t3615, i32 12
  store i8 73, ptr %t3628
  %t3629 = getelementptr i8, ptr %t3615, i32 13
  store i8 66, ptr %t3629
  %t3630 = getelementptr i8, ptr %t3615, i32 14
  store i8 76, ptr %t3630
  %t3631 = getelementptr i8, ptr %t3615, i32 15
  store i8 69, ptr %t3631
  %t3632 = getelementptr i8, ptr %t3615, i32 16
  store i8 32, ptr %t3632
  %t3633 = getelementptr i8, ptr %t3615, i32 17
  store i8 79, ptr %t3633
  %t3634 = getelementptr i8, ptr %t3615, i32 18
  store i8 80, ptr %t3634
  %t3635 = getelementptr i8, ptr %t3615, i32 19
  store i8 84, ptr %t3635
  %t3636 = getelementptr i8, ptr %t3615, i32 20
  store i8 73, ptr %t3636
  %t3637 = getelementptr i8, ptr %t3615, i32 21
  store i8 79, ptr %t3637
  %t3638 = getelementptr i8, ptr %t3615, i32 22
  store i8 78, ptr %t3638
  %t3639 = getelementptr i8, ptr %t3615, i32 23
  store i8 83, ptr %t3639
  %t3640 = getelementptr i8, ptr %t3615, i32 24
  store i8 32, ptr %t3640
  %t3641 = getelementptr i8, ptr %t3615, i32 25
  store i8 65, ptr %t3641
  %t3642 = getelementptr i8, ptr %t3615, i32 26
  store i8 66, ptr %t3642
  %t3643 = getelementptr i8, ptr %t3615, i32 27
  store i8 79, ptr %t3643
  %t3644 = getelementptr i8, ptr %t3615, i32 28
  store i8 86, ptr %t3644
  %t3645 = getelementptr i8, ptr %t3615, i32 29
  store i8 69, ptr %t3645
  %t3646 = alloca i32
  store i32 0, ptr %t3646
  br label %str_loop_cond542
str_loop_cond542:
  %t3647 = load i32, ptr %t3646
  %t3648 = icmp slt i32 %t3647, 31
  br i1 %t3648, label %str_loop_body543, label %str_loop_end547
str_loop_body543:
  %t3649 = icmp slt i32 %t3647, 30
  br i1 %t3649, label %str_copy544, label %str_pad545
str_copy544:
  %t3650 = getelementptr i8, ptr %t3615, i32 %t3647
  %t3651 = load i8, ptr %t3650
  %t3652 = getelementptr i8, ptr %t15, i32 %t3647
  store i8 %t3651, ptr %t3652
  br label %str_loop_inc546
str_pad545:
  %t3653 = getelementptr i8, ptr %t15, i32 %t3647
  store i8 32, ptr %t3653
  br label %str_loop_inc546
str_loop_inc546:
  %t3654 = add i32 %t3647, 1
  store i32 %t3654, ptr %t3646
  br label %str_loop_cond542
str_loop_end547:
  %t3655 = load i32, ptr %t26
  %t3656 = getelementptr [56 x i8], ptr @str20, i32 0, i32 0
  %t3657 = alloca i32, i32 2
  %t3658 = getelementptr i32, ptr %t3657, i32 0
  store i32 31, ptr %t3658
  %t3659 = getelementptr i32, ptr %t3657, i32 1
  store i32 31, ptr %t3659
  %t3660 = alloca ptr, i32 3
  %t3661 = getelementptr ptr, ptr %t3660, i32 0
  store ptr %t3658, ptr %t3661
  %t3662 = getelementptr ptr, ptr %t3660, i32 1
  store ptr %t3659, ptr %t3662
  %t3663 = getelementptr ptr, ptr %t3660, i32 2
  store ptr %t15, ptr %t3663
  %t3664 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3655, ptr %t3656, ptr %t3660, ptr %t3664, i32 3, i32 0)
  br label %bb296
bb296:
  %t3665 = load i32, ptr %t26
  %t3666 = getelementptr [34 x i8], ptr @str22, i32 0, i32 0
  %t3667 = alloca i32, i32 2
  %t3668 = getelementptr i32, ptr %t3667, i32 0
  store i32 21, ptr %t3668
  %t3669 = getelementptr i32, ptr %t3667, i32 1
  store i32 21, ptr %t3669
  %t3670 = alloca ptr, i32 3
  %t3671 = getelementptr ptr, ptr %t3670, i32 0
  store ptr %t3668, ptr %t3671
  %t3672 = getelementptr ptr, ptr %t3670, i32 1
  store ptr %t3669, ptr %t3672
  %t3673 = getelementptr ptr, ptr %t3670, i32 2
  store ptr %t4, ptr %t3673
  %t3674 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3665, ptr %t3666, ptr %t3670, ptr %t3674, i32 3, i32 0)
  br label %bb297
bb297:
  %t3675 = load i32, ptr %t26
  %t3676 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t3677 = alloca i32, i32 2
  %t3678 = getelementptr i32, ptr %t3677, i32 0
  store i32 21, ptr %t3678
  %t3679 = getelementptr i32, ptr %t3677, i32 1
  store i32 21, ptr %t3679
  %t3680 = alloca ptr, i32 3
  %t3681 = getelementptr ptr, ptr %t3680, i32 0
  store ptr %t3678, ptr %t3681
  %t3682 = getelementptr ptr, ptr %t3680, i32 1
  store ptr %t3679, ptr %t3682
  %t3683 = getelementptr ptr, ptr %t3680, i32 2
  store ptr %t5, ptr %t3683
  %t3684 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3675, ptr %t3676, ptr %t3680, ptr %t3684, i32 3, i32 0)
  br label %L121
L121:
  br label %bb299
bb299:
  %t3685 = load i32, ptr %t17
  %t3686 = load i32, ptr %t18
  %t3687 = add i32 %t3685, %t3686
  %t3688 = load i32, ptr %t19
  %t3689 = add i32 %t3687, %t3688
  %t3690 = load i32, ptr %t20
  %t3691 = add i32 %t3689, %t3690
  store i32 %t3691, ptr %t22
  %t3692 = load i32, ptr %t25
  %t3693 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3692, ptr %t3693, ptr null, ptr null, i32 0, i32 0)
  br label %bb301
bb301:
  %t3694 = load i32, ptr %t25
  %t3695 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3694, ptr %t3695, ptr null, ptr null, i32 0, i32 0)
  br label %bb302
bb302:
  %t3696 = load i32, ptr %t25
  %t3697 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3696, ptr %t3697, ptr null, ptr null, i32 0, i32 0)
  br label %bb303
bb303:
  %t3698 = load i32, ptr %t25
  %t3699 = load i32, ptr %t17
  %t3700 = getelementptr [40 x i8], ptr @str39, i32 0, i32 0
  %t3701 = alloca i32, i32 1
  %t3702 = getelementptr i32, ptr %t3701, i32 0
  store i32 %t3699, ptr %t3702
  %t3703 = alloca ptr, i32 1
  %t3704 = getelementptr ptr, ptr %t3703, i32 0
  store ptr %t3702, ptr %t3704
  %t3705 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3698, ptr %t3700, ptr %t3703, ptr %t3705, i32 1, i32 0)
  br label %bb304
bb304:
  %t3706 = load i32, ptr %t25
  %t3707 = load i32, ptr %t18
  %t3708 = getelementptr [40 x i8], ptr @str40, i32 0, i32 0
  %t3709 = alloca i32, i32 1
  %t3710 = getelementptr i32, ptr %t3709, i32 0
  store i32 %t3707, ptr %t3710
  %t3711 = alloca ptr, i32 1
  %t3712 = getelementptr ptr, ptr %t3711, i32 0
  store ptr %t3710, ptr %t3712
  %t3713 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3706, ptr %t3708, ptr %t3711, ptr %t3713, i32 1, i32 0)
  br label %bb305
bb305:
  %t3714 = load i32, ptr %t25
  %t3715 = load i32, ptr %t19
  %t3716 = getelementptr [41 x i8], ptr @str41, i32 0, i32 0
  %t3717 = alloca i32, i32 1
  %t3718 = getelementptr i32, ptr %t3717, i32 0
  store i32 %t3715, ptr %t3718
  %t3719 = alloca ptr, i32 1
  %t3720 = getelementptr ptr, ptr %t3719, i32 0
  store ptr %t3718, ptr %t3720
  %t3721 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3714, ptr %t3716, ptr %t3719, ptr %t3721, i32 1, i32 0)
  br label %bb306
bb306:
  %t3722 = load i32, ptr %t25
  %t3723 = load i32, ptr %t20
  %t3724 = getelementptr [52 x i8], ptr @str42, i32 0, i32 0
  %t3725 = alloca i32, i32 1
  %t3726 = getelementptr i32, ptr %t3725, i32 0
  store i32 %t3723, ptr %t3726
  %t3727 = alloca ptr, i32 1
  %t3728 = getelementptr ptr, ptr %t3727, i32 0
  store ptr %t3726, ptr %t3728
  %t3729 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3722, ptr %t3724, ptr %t3727, ptr %t3729, i32 1, i32 0)
  br label %bb307
bb307:
  %t3730 = load i32, ptr %t25
  %t3731 = load i32, ptr %t22
  %t3732 = load i32, ptr %t22
  %t3733 = load i32, ptr %t21
  %t3734 = getelementptr [49 x i8], ptr @str43, i32 0, i32 0
  %t3735 = alloca i32, i32 2
  %t3736 = getelementptr i32, ptr %t3735, i32 0
  store i32 %t3732, ptr %t3736
  %t3737 = getelementptr i32, ptr %t3735, i32 1
  store i32 %t3733, ptr %t3737
  %t3738 = alloca ptr, i32 2
  %t3739 = getelementptr ptr, ptr %t3738, i32 0
  store ptr %t3736, ptr %t3739
  %t3740 = getelementptr ptr, ptr %t3738, i32 1
  store ptr %t3737, ptr %t3740
  %t3741 = getelementptr [3 x i8], ptr @str44, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3730, ptr %t3734, ptr %t3738, ptr %t3741, i32 2, i32 0)
  br label %bb308
bb308:
  %t3742 = load i32, ptr %t25
  %t3743 = getelementptr [49 x i8], ptr @str45, i32 0, i32 0
  %t3744 = alloca i32, i32 4
  %t3745 = getelementptr i32, ptr %t3744, i32 0
  store i32 5, ptr %t3745
  %t3746 = getelementptr i32, ptr %t3744, i32 1
  store i32 5, ptr %t3746
  %t3747 = getelementptr i32, ptr %t3744, i32 2
  store i32 5, ptr %t3747
  %t3748 = getelementptr i32, ptr %t3744, i32 3
  store i32 5, ptr %t3748
  %t3749 = alloca ptr, i32 6
  %t3750 = getelementptr ptr, ptr %t3749, i32 0
  store ptr %t3745, ptr %t3750
  %t3751 = getelementptr ptr, ptr %t3749, i32 1
  store ptr %t3746, ptr %t3751
  %t3752 = getelementptr ptr, ptr %t3749, i32 2
  store ptr %t10, ptr %t3752
  %t3753 = getelementptr ptr, ptr %t3749, i32 3
  store ptr %t3747, ptr %t3753
  %t3754 = getelementptr ptr, ptr %t3749, i32 4
  store ptr %t3748, ptr %t3754
  %t3755 = getelementptr ptr, ptr %t3749, i32 5
  store ptr %t10, ptr %t3755
  %t3756 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3742, ptr %t3743, ptr %t3749, ptr %t3756, i32 6, i32 0)
  br label %bb309
bb309:
  %t3757 = load i32, ptr %t25
  %t3758 = getelementptr [44 x i8], ptr @str46, i32 0, i32 0
  %t3759 = alloca i32, i32 8
  %t3760 = getelementptr i32, ptr %t3759, i32 0
  store i32 13, ptr %t3760
  %t3761 = getelementptr i32, ptr %t3759, i32 1
  store i32 13, ptr %t3761
  %t3762 = getelementptr i32, ptr %t3759, i32 2
  store i32 20, ptr %t3762
  %t3763 = getelementptr i32, ptr %t3759, i32 3
  store i32 20, ptr %t3763
  %t3764 = getelementptr i32, ptr %t3759, i32 4
  store i32 10, ptr %t3764
  %t3765 = getelementptr i32, ptr %t3759, i32 5
  store i32 10, ptr %t3765
  %t3766 = getelementptr i32, ptr %t3759, i32 6
  store i32 13, ptr %t3766
  %t3767 = getelementptr i32, ptr %t3759, i32 7
  store i32 13, ptr %t3767
  %t3768 = alloca ptr, i32 12
  %t3769 = getelementptr ptr, ptr %t3768, i32 0
  store ptr %t3760, ptr %t3769
  %t3770 = getelementptr ptr, ptr %t3768, i32 1
  store ptr %t3761, ptr %t3770
  %t3771 = getelementptr ptr, ptr %t3768, i32 2
  store ptr %t14, ptr %t3771
  %t3772 = getelementptr ptr, ptr %t3768, i32 3
  store ptr %t3762, ptr %t3772
  %t3773 = getelementptr ptr, ptr %t3768, i32 4
  store ptr %t3763, ptr %t3773
  %t3774 = getelementptr ptr, ptr %t3768, i32 5
  store ptr %t12, ptr %t3774
  %t3775 = getelementptr ptr, ptr %t3768, i32 6
  store ptr %t3764, ptr %t3775
  %t3776 = getelementptr ptr, ptr %t3768, i32 7
  store ptr %t3765, ptr %t3776
  %t3777 = getelementptr ptr, ptr %t3768, i32 8
  store ptr %t13, ptr %t3777
  %t3778 = getelementptr ptr, ptr %t3768, i32 9
  store ptr %t3766, ptr %t3778
  %t3779 = getelementptr ptr, ptr %t3768, i32 10
  store ptr %t3767, ptr %t3779
  %t3780 = getelementptr ptr, ptr %t3768, i32 11
  store ptr %t16, ptr %t3780
  %t3781 = getelementptr [13 x i8], ptr @str47, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3757, ptr %t3758, ptr %t3768, ptr %t3781, i32 12, i32 0)
  br label %bb310
bb310:
  %t3782 = load i32, ptr %t25
  %t3783 = getelementptr [79 x i8], ptr @str48, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3782, ptr %t3783, ptr null, ptr null, i32 0, i32 0)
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
  br label %bb343
bb343:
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
@str7 = private unnamed_addr constant [72 x i8] c" \0A INTER2 - (391) INTERNAL FILES -- USING WRITE\0A\0A SUBSET REF. - 12.2.5\0A\00", align 1
@str8 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str9 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str10 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str11 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [568 x i8] c"                                                 NOTE 1: OPTIONAL LEADING ZERO  \0A                                                    MAY BE BLANK FOR ABSOLUTE   \0A                                                    VALUE < 1                   \0A                                                 NOTE 2: LEADING PLUS SIGN IS   \0A                                                    OPTIONAL                    \0A                                                 NOTE 3: E EXPONENT MAY BE E+   \0A                                                    OR +0 BEFORE VALUE          \0A\00", align 1
@str14 = private unnamed_addr constant [4 x i8] c"%2d\00", align 1
@str15 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM406.f\00", align 1
@str16 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str17 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str18 = private unnamed_addr constant [56 x i8] c"   %3d     FAIL                                  %*.*s\0A\00", align 1
@str19 = private unnamed_addr constant [5 x i8] c"iiis\00", align 1
@str20 = private unnamed_addr constant [56 x i8] c"                                                 %*.*s\0A\00", align 1
@str21 = private unnamed_addr constant [4 x i8] c"iis\00", align 1
@str22 = private unnamed_addr constant [34 x i8] c"                 COMPUTED= %*.*s\0A\00", align 1
@str23 = private unnamed_addr constant [34 x i8] c"                 CORRECT=  %*.*s\0A\00", align 1
@str24 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@str25 = private unnamed_addr constant [2 x i8] c"s\00", align 1
@str26 = private unnamed_addr constant [85 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %*.*s\0A                 CORRECT=  %*.*s\0A\00", align 1
@str27 = private unnamed_addr constant [8 x i8] c"iiisiis\00", align 1
@str28 = private unnamed_addr constant [7 x i8] c"\01R1\02%s\00", align 1
@str29 = private unnamed_addr constant [4 x i8] c"%6c\00", align 1
@str30 = private unnamed_addr constant [6 x i8] c"%*.*s\00", align 1
@str31 = private unnamed_addr constant [1 x i8] c"\00", align 1
@str32 = private unnamed_addr constant [26 x i8] c"%5d\01R1\02%s\01R1\02%5c\01R1\02%*.*s\00", align 1
@str33 = private unnamed_addr constant [7 x i8] c"isiiis\00", align 1
@str34 = private unnamed_addr constant [45 x i8] c"%s\01R1\02%5c\01R1\02%5d\01R1\02%*.*s\01R1\02PROGRAMS\01R1\02ONE\00", align 1
@str35 = private unnamed_addr constant [7 x i8] c"siiiis\00", align 1
@str36 = private unnamed_addr constant [4 x i8] c"TWO\00", align 1
@str37 = private unnamed_addr constant [39 x i8] c"%s\01R1\02%4d\01R1\02BVS\01R1\02%s\01R1\02%1c\01R1\02%*.*s\00", align 1
@str38 = private unnamed_addr constant [8 x i8] c"sisiiis\00", align 1
@str39 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@str40 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@str41 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@str42 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@str43 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
@str44 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str45 = private unnamed_addr constant [49 x i8] c" \0A *%*.*sEND*              END OF TEST - %*.*s\0A\0A\00", align 1
@str46 = private unnamed_addr constant [44 x i8] c" %*.*s             %*.*s   *   %*.*s/%*.*s\0A\00", align 1
@str47 = private unnamed_addr constant [13 x i8] c"iisiisiisiis\00", align 1
@str48 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
define i32 @main() {
entry:
  call void @fm406_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @col6forge_write_internal_v(ptr, i32, i32, ptr, ptr, ptr, i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare void @exit(i32)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare void @llvm.trap()
declare ptr @col6forge_fmt_e(i32, i32, i32, i32, i32, double)
declare void @col6forge_report_runtime_check_failure(ptr)
declare ptr @col6forge_fmt_f(i32, i32, i32, double)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
