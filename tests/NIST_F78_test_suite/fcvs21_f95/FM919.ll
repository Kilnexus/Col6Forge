; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM919.f"
@fmt_fm919_43800 = private unnamed_addr constant [102 x i8] c" \0A INQF1 - (438) INQUIRE BY FILE\0A\0A SEQUENTIAL FORMATTED FILE, CONNECTED BY OPEN\0A\0A ANS REF. - 12.10.3\0A\00", align 1
@fmt_fm919_20015 = private unnamed_addr constant [76 x i8] c"   %3d     FAIL            ERROR IN EXECUTION OF INQUIRE STATEMENT (ERR=)\0A\0A\00", align 1
@fmt_fm919_20011 = private unnamed_addr constant [59 x i8] c"   %3d     FAIL            ERROR IN AN INQUIRE SPECIFIER\0A\0A\00", align 1
@fmt_fm919_20012 = private unnamed_addr constant [193 x i8] c"                 COMPUTED: IOSTAT=%1d, EXIST=%1c ,OPENED=%1c, NUMBER=%4d,\0A                           ACCESS=%10s, SEQUENTIAL=%3s, FORM=%9s,\0A                           FORMATTED=%3s, BLANK=%4s\0A\00", align 1
@fmt_fm919_20013 = private unnamed_addr constant [200 x i8] c"                 CORRECT:  IOSTAT=0, EXIST=T, OPENED=T, NUMBER=%4d,\0A                           ACCESS=SEQUENTIAL, SEQUENTIAL=YES, FORM=FORMATTED,\0A                           FORMATTED=YES, BLANK=NULL\0A\00", align 1
@fmt_fm919_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm919_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm919_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm919_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm919_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm919_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm919_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm919_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm919_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm919_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm919_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm919_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm919_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm919_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm919_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm919_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm919_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm919_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm919_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm919_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm919_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm919_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm919_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm919_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm919_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm919_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm919_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm919_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm919_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm919_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm919_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm919_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm919_() {
entry:
  %t0 = alloca i32
  %t1 = alloca i32
  %t2 = alloca i8, i32 10
  %t3 = alloca i8, i32 10
  %t4 = alloca i8, i32 11
  %t5 = alloca i8, i32 10
  %t6 = alloca i8, i32 10
  %t7 = alloca i8, i32 15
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
  %t31 = alloca i32
  %t32 = alloca i32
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
  %t53 = getelementptr i8, ptr %t8, i32 %t48
  store i8 %t52, ptr %t53
  br label %str_loop_inc4
str_pad3:
  %t54 = getelementptr i8, ptr %t8, i32 %t48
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
  %t80 = getelementptr i8, ptr %t9, i32 %t75
  store i8 %t79, ptr %t80
  br label %str_loop_inc10
str_pad9:
  %t81 = getelementptr i8, ptr %t9, i32 %t75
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
  %t103 = getelementptr i8, ptr %t10, i32 %t98
  store i8 %t102, ptr %t103
  br label %str_loop_inc16
str_pad15:
  %t104 = getelementptr i8, ptr %t10, i32 %t98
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
  %t129 = getelementptr i8, ptr %t12, i32 %t124
  store i8 %t128, ptr %t129
  br label %str_loop_inc22
str_pad21:
  %t130 = getelementptr i8, ptr %t12, i32 %t124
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
  %t156 = getelementptr i8, ptr %t13, i32 %t151
  store i8 %t155, ptr %t156
  br label %str_loop_inc28
str_pad27:
  %t157 = getelementptr i8, ptr %t13, i32 %t151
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
  %t175 = getelementptr i8, ptr %t14, i32 %t170
  store i8 %t174, ptr %t175
  br label %str_loop_inc34
str_pad33:
  %t176 = getelementptr i8, ptr %t14, i32 %t170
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
  %t197 = getelementptr i8, ptr %t15, i32 %t192
  store i8 %t196, ptr %t197
  br label %str_loop_inc40
str_pad39:
  %t198 = getelementptr i8, ptr %t15, i32 %t192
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
  %t220 = getelementptr i8, ptr %t17, i32 %t215
  store i8 %t219, ptr %t220
  br label %str_loop_inc46
str_pad45:
  %t221 = getelementptr i8, ptr %t17, i32 %t215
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
  %t235 = getelementptr i8, ptr %t11, i32 %t230
  store i8 %t234, ptr %t235
  br label %str_loop_inc52
str_pad51:
  %t236 = getelementptr i8, ptr %t11, i32 %t230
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
  %t276 = getelementptr i8, ptr %t16, i32 %t271
  store i8 %t275, ptr %t276
  br label %str_loop_inc58
str_pad57:
  %t277 = getelementptr i8, ptr %t16, i32 %t271
  store i8 32, ptr %t277
  br label %str_loop_inc58
str_loop_inc58:
  %t278 = add i32 %t271, 1
  store i32 %t278, ptr %t270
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
  store i32 14, ptr %t27
  %t279 = alloca i8, i32 15
  %t280 = getelementptr i8, ptr %t279, i32 0
  store i8 32, ptr %t280
  %t281 = getelementptr i8, ptr %t279, i32 1
  store i8 32, ptr %t281
  %t282 = getelementptr i8, ptr %t279, i32 2
  store i8 32, ptr %t282
  %t283 = getelementptr i8, ptr %t279, i32 3
  store i8 32, ptr %t283
  %t284 = getelementptr i8, ptr %t279, i32 4
  store i8 32, ptr %t284
  %t285 = getelementptr i8, ptr %t279, i32 5
  store i8 32, ptr %t285
  %t286 = getelementptr i8, ptr %t279, i32 6
  store i8 32, ptr %t286
  %t287 = getelementptr i8, ptr %t279, i32 7
  store i8 32, ptr %t287
  %t288 = getelementptr i8, ptr %t279, i32 8
  store i8 83, ptr %t288
  %t289 = getelementptr i8, ptr %t279, i32 9
  store i8 69, ptr %t289
  %t290 = getelementptr i8, ptr %t279, i32 10
  store i8 81, ptr %t290
  %t291 = getelementptr i8, ptr %t279, i32 11
  store i8 70, ptr %t291
  %t292 = getelementptr i8, ptr %t279, i32 12
  store i8 73, ptr %t292
  %t293 = getelementptr i8, ptr %t279, i32 13
  store i8 76, ptr %t293
  %t294 = getelementptr i8, ptr %t279, i32 14
  store i8 69, ptr %t294
  %t295 = alloca i32
  store i32 0, ptr %t295
  br label %str_loop_cond60
str_loop_cond60:
  %t296 = load i32, ptr %t295
  %t297 = icmp slt i32 %t296, 15
  br i1 %t297, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t298 = icmp slt i32 %t296, 15
  br i1 %t298, label %str_copy62, label %str_pad63
str_copy62:
  %t299 = getelementptr i8, ptr %t279, i32 %t296
  %t300 = load i8, ptr %t299
  %t301 = getelementptr i8, ptr %t7, i32 %t296
  store i8 %t300, ptr %t301
  br label %str_loop_inc64
str_pad63:
  %t302 = getelementptr i8, ptr %t7, i32 %t296
  store i8 32, ptr %t302
  br label %str_loop_inc64
str_loop_inc64:
  %t303 = add i32 %t296, 1
  store i32 %t303, ptr %t295
  br label %str_loop_cond60
str_loop_end65:
  %t304 = load i32, ptr %t26
  store i32 %t304, ptr %t28
  %t305 = load i32, ptr %t27
  store i32 %t305, ptr %t29
  %t306 = alloca i8, i32 5
  %t307 = getelementptr i8, ptr %t306, i32 0
  store i8 70, ptr %t307
  %t308 = getelementptr i8, ptr %t306, i32 1
  store i8 77, ptr %t308
  %t309 = getelementptr i8, ptr %t306, i32 2
  store i8 57, ptr %t309
  %t310 = getelementptr i8, ptr %t306, i32 3
  store i8 49, ptr %t310
  %t311 = getelementptr i8, ptr %t306, i32 4
  store i8 57, ptr %t311
  %t312 = alloca i32
  store i32 0, ptr %t312
  br label %str_loop_cond66
str_loop_cond66:
  %t313 = load i32, ptr %t312
  %t314 = icmp slt i32 %t313, 5
  br i1 %t314, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t315 = icmp slt i32 %t313, 5
  br i1 %t315, label %str_copy68, label %str_pad69
str_copy68:
  %t316 = getelementptr i8, ptr %t306, i32 %t313
  %t317 = load i8, ptr %t316
  %t318 = getelementptr i8, ptr %t11, i32 %t313
  store i8 %t317, ptr %t318
  br label %str_loop_inc70
str_pad69:
  %t319 = getelementptr i8, ptr %t11, i32 %t313
  store i8 32, ptr %t319
  br label %str_loop_inc70
str_loop_inc70:
  %t320 = add i32 %t313, 1
  store i32 %t320, ptr %t312
  br label %str_loop_cond66
str_loop_end71:
  store i32 1, ptr %t22
  %t321 = load i32, ptr %t26
  %t322 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t321, ptr %t322, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t323 = load i32, ptr %t26
  %t324 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t323, ptr %t324, ptr null, ptr null, i32 0, i32 0)
  br label %bb21
bb21:
  %t325 = load i32, ptr %t26
  %t326 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t325, ptr %t326, ptr null, ptr null, i32 0, i32 0)
  br label %bb22
bb22:
  %t327 = load i32, ptr %t26
  %t328 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t329 = alloca i32, i32 4
  %t330 = getelementptr i32, ptr %t329, i32 0
  store i32 13, ptr %t330
  %t331 = getelementptr i32, ptr %t329, i32 1
  store i32 13, ptr %t331
  %t332 = getelementptr i32, ptr %t329, i32 2
  store i32 17, ptr %t332
  %t333 = getelementptr i32, ptr %t329, i32 3
  store i32 17, ptr %t333
  %t334 = alloca ptr, i32 6
  %t335 = getelementptr ptr, ptr %t334, i32 0
  store ptr %t330, ptr %t335
  %t336 = getelementptr ptr, ptr %t334, i32 1
  store ptr %t331, ptr %t336
  %t337 = getelementptr ptr, ptr %t334, i32 2
  store ptr %t8, ptr %t337
  %t338 = getelementptr ptr, ptr %t334, i32 3
  store ptr %t332, ptr %t338
  %t339 = getelementptr ptr, ptr %t334, i32 4
  store ptr %t333, ptr %t339
  %t340 = getelementptr ptr, ptr %t334, i32 5
  store ptr %t9, ptr %t340
  %t341 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t327, ptr %t328, ptr %t334, ptr %t341, i32 6, i32 0)
  br label %bb23
bb23:
  %t342 = load i32, ptr %t26
  %t343 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t344 = alloca i32, i32 4
  %t345 = getelementptr i32, ptr %t344, i32 0
  store i32 5, ptr %t345
  %t346 = getelementptr i32, ptr %t344, i32 1
  store i32 5, ptr %t346
  %t347 = getelementptr i32, ptr %t344, i32 2
  store i32 5, ptr %t347
  %t348 = getelementptr i32, ptr %t344, i32 3
  store i32 5, ptr %t348
  %t349 = alloca ptr, i32 6
  %t350 = getelementptr ptr, ptr %t349, i32 0
  store ptr %t345, ptr %t350
  %t351 = getelementptr ptr, ptr %t349, i32 1
  store ptr %t346, ptr %t351
  %t352 = getelementptr ptr, ptr %t349, i32 2
  store ptr %t11, ptr %t352
  %t353 = getelementptr ptr, ptr %t349, i32 3
  store ptr %t347, ptr %t353
  %t354 = getelementptr ptr, ptr %t349, i32 4
  store ptr %t348, ptr %t354
  %t355 = getelementptr ptr, ptr %t349, i32 5
  store ptr %t11, ptr %t355
  %t356 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t342, ptr %t343, ptr %t349, ptr %t356, i32 6, i32 0)
  br label %bb24
bb24:
  %t357 = load i32, ptr %t26
  %t358 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t359 = alloca i32, i32 4
  %t360 = getelementptr i32, ptr %t359, i32 0
  store i32 17, ptr %t360
  %t361 = getelementptr i32, ptr %t359, i32 1
  store i32 17, ptr %t361
  %t362 = getelementptr i32, ptr %t359, i32 2
  store i32 20, ptr %t362
  %t363 = getelementptr i32, ptr %t359, i32 3
  store i32 20, ptr %t363
  %t364 = alloca ptr, i32 6
  %t365 = getelementptr ptr, ptr %t364, i32 0
  store ptr %t360, ptr %t365
  %t366 = getelementptr ptr, ptr %t364, i32 1
  store ptr %t361, ptr %t366
  %t367 = getelementptr ptr, ptr %t364, i32 2
  store ptr %t10, ptr %t367
  %t368 = getelementptr ptr, ptr %t364, i32 3
  store ptr %t362, ptr %t368
  %t369 = getelementptr ptr, ptr %t364, i32 4
  store ptr %t363, ptr %t369
  %t370 = getelementptr ptr, ptr %t364, i32 5
  store ptr %t12, ptr %t370
  %t371 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t357, ptr %t358, ptr %t364, ptr %t371, i32 6, i32 0)
  br label %bb25
bb25:
  %t372 = load i32, ptr %t28
  %t373 = getelementptr [102 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t372, ptr %t373, ptr null, ptr null, i32 0, i32 0)
  br label %L43800
L43800:
  br label %bb27
bb27:
  %t374 = load i32, ptr %t26
  %t375 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t374, ptr %t375, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t376 = load i32, ptr %t26
  %t377 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t376, ptr %t377, ptr null, ptr null, i32 0, i32 0)
  br label %bb29
bb29:
  %t378 = load i32, ptr %t26
  %t379 = getelementptr [58 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t378, ptr %t379, ptr null, ptr null, i32 0, i32 0)
  br label %bb30
bb30:
  %t380 = load i32, ptr %t26
  %t381 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t380, ptr %t381, ptr null, ptr null, i32 0, i32 0)
  br label %bb31
bb31:
  %t382 = load i32, ptr %t26
  %t383 = load i32, ptr %t22
  %t384 = getelementptr [78 x i8], ptr @str11, i32 0, i32 0
  %t385 = alloca i32, i32 1
  %t386 = getelementptr i32, ptr %t385, i32 0
  store i32 %t383, ptr %t386
  %t387 = alloca ptr, i32 1
  %t388 = getelementptr ptr, ptr %t387, i32 0
  store ptr %t386, ptr %t388
  %t389 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t382, ptr %t384, ptr %t387, ptr %t389, i32 1, i32 0)
  br label %bb32
bb32:
  %t390 = load i32, ptr %t29
  %t391 = getelementptr [11 x i8], ptr @str13, i32 0, i32 0
  %t392 = getelementptr [10 x i8], ptr @str14, i32 0, i32 0
  %t393 = getelementptr [5 x i8], ptr @str15, i32 0, i32 0
  %t394 = call i32 @col6forge_open_ex(i32 %t390, ptr %t7, i32 15, ptr %t391, i32 10, ptr %t392, i32 9, ptr %t393, i32 4, ptr null, i32 0, i32 0, i32 0)
  br label %bb33
bb33:
  store i32 1, ptr %t30
  %t395 = alloca i32
  store i32 0, ptr %t395
  %t396 = alloca i32
  store i32 0, ptr %t396
  call void @col6forge_inquire_file(ptr %t7, i32 15, ptr %t32, ptr %t395, ptr %t396, ptr %t31, ptr %t2, i32 10, ptr %t3, i32 10, ptr null, i32 0, ptr %t4, i32 11, ptr %t5, i32 10, ptr null, i32 0, ptr %t6, i32 10, ptr null, ptr null)
  %t397 = load i32, ptr %t395
  %t398 = icmp ne i32 %t397, 0
  %t399 = zext i1 %t398 to i32
  store i32 %t399, ptr %t0
  %t400 = load i32, ptr %t396
  %t401 = icmp ne i32 %t400, 0
  %t402 = zext i1 %t401 to i32
  store i32 %t402, ptr %t1
  br label %bb35
bb35:
  %t403 = load i32, ptr %t32
  %t404 = icmp ne i32 %t403, 0
  br i1 %t404, label %if_then72, label %bb36
if_then72:
  br label %L20010
bb36:
  %t405 = load i32, ptr %t0
  %t406 = trunc i32 %t405 to i1
  %t407 = xor i1 %t406, true
  br i1 %t407, label %if_then73, label %bb37
if_then73:
  br label %L20010
bb37:
  %t408 = load i32, ptr %t1
  %t409 = trunc i32 %t408 to i1
  %t410 = xor i1 %t409, true
  br i1 %t410, label %if_then74, label %bb38
if_then74:
  br label %L20010
bb38:
  %t411 = load i32, ptr %t31
  %t412 = load i32, ptr %t29
  %t413 = icmp ne i32 %t411, %t412
  br i1 %t413, label %if_then75, label %bb39
if_then75:
  br label %L20010
bb39:
  %t414 = alloca i8, i32 10
  %t415 = getelementptr i8, ptr %t414, i32 0
  store i8 83, ptr %t415
  %t416 = getelementptr i8, ptr %t414, i32 1
  store i8 69, ptr %t416
  %t417 = getelementptr i8, ptr %t414, i32 2
  store i8 81, ptr %t417
  %t418 = getelementptr i8, ptr %t414, i32 3
  store i8 85, ptr %t418
  %t419 = getelementptr i8, ptr %t414, i32 4
  store i8 69, ptr %t419
  %t420 = getelementptr i8, ptr %t414, i32 5
  store i8 78, ptr %t420
  %t421 = getelementptr i8, ptr %t414, i32 6
  store i8 84, ptr %t421
  %t422 = getelementptr i8, ptr %t414, i32 7
  store i8 73, ptr %t422
  %t423 = getelementptr i8, ptr %t414, i32 8
  store i8 65, ptr %t423
  %t424 = getelementptr i8, ptr %t414, i32 9
  store i8 76, ptr %t424
  %t425 = call i32 @col6forge_char_compare(ptr %t2, i32 10, ptr %t414, i32 10)
  %t426 = icmp ne i32 %t425, 0
  br i1 %t426, label %if_then76, label %bb40
if_then76:
  br label %L20010
bb40:
  %t427 = alloca i8, i32 3
  %t428 = getelementptr i8, ptr %t427, i32 0
  store i8 89, ptr %t428
  %t429 = getelementptr i8, ptr %t427, i32 1
  store i8 69, ptr %t429
  %t430 = getelementptr i8, ptr %t427, i32 2
  store i8 83, ptr %t430
  %t431 = call i32 @col6forge_char_compare(ptr %t3, i32 10, ptr %t427, i32 3)
  %t432 = icmp ne i32 %t431, 0
  br i1 %t432, label %if_then77, label %bb41
if_then77:
  br label %L20010
bb41:
  %t433 = alloca i8, i32 9
  %t434 = getelementptr i8, ptr %t433, i32 0
  store i8 70, ptr %t434
  %t435 = getelementptr i8, ptr %t433, i32 1
  store i8 79, ptr %t435
  %t436 = getelementptr i8, ptr %t433, i32 2
  store i8 82, ptr %t436
  %t437 = getelementptr i8, ptr %t433, i32 3
  store i8 77, ptr %t437
  %t438 = getelementptr i8, ptr %t433, i32 4
  store i8 65, ptr %t438
  %t439 = getelementptr i8, ptr %t433, i32 5
  store i8 84, ptr %t439
  %t440 = getelementptr i8, ptr %t433, i32 6
  store i8 84, ptr %t440
  %t441 = getelementptr i8, ptr %t433, i32 7
  store i8 69, ptr %t441
  %t442 = getelementptr i8, ptr %t433, i32 8
  store i8 68, ptr %t442
  %t443 = call i32 @col6forge_char_compare(ptr %t4, i32 11, ptr %t433, i32 9)
  %t444 = icmp ne i32 %t443, 0
  br i1 %t444, label %if_then78, label %bb42
if_then78:
  br label %L20010
bb42:
  %t445 = alloca i8, i32 3
  %t446 = getelementptr i8, ptr %t445, i32 0
  store i8 89, ptr %t446
  %t447 = getelementptr i8, ptr %t445, i32 1
  store i8 69, ptr %t447
  %t448 = getelementptr i8, ptr %t445, i32 2
  store i8 83, ptr %t448
  %t449 = call i32 @col6forge_char_compare(ptr %t5, i32 10, ptr %t445, i32 3)
  %t450 = icmp ne i32 %t449, 0
  br i1 %t450, label %if_then79, label %bb43
if_then79:
  br label %L20010
bb43:
  %t451 = alloca i8, i32 4
  %t452 = getelementptr i8, ptr %t451, i32 0
  store i8 78, ptr %t452
  %t453 = getelementptr i8, ptr %t451, i32 1
  store i8 85, ptr %t453
  %t454 = getelementptr i8, ptr %t451, i32 2
  store i8 76, ptr %t454
  %t455 = getelementptr i8, ptr %t451, i32 3
  store i8 76, ptr %t455
  %t456 = call i32 @col6forge_char_compare(ptr %t6, i32 10, ptr %t451, i32 4)
  %t457 = icmp ne i32 %t456, 0
  br i1 %t457, label %if_then80, label %bb44
if_then80:
  br label %L20010
bb44:
  %t458 = load i32, ptr %t28
  %t459 = load i32, ptr %t30
  %t460 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t461 = alloca i32, i32 1
  %t462 = getelementptr i32, ptr %t461, i32 0
  store i32 %t459, ptr %t462
  %t463 = alloca ptr, i32 1
  %t464 = getelementptr ptr, ptr %t463, i32 0
  store ptr %t462, ptr %t464
  %t465 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t458, ptr %t460, ptr %t463, ptr %t465, i32 1, i32 0)
  br label %bb45
bb45:
  %t466 = load i32, ptr %t18
  %t467 = add i32 %t466, 1
  store i32 %t467, ptr %t18
  br label %L11
L20014:
  br label %bb48
bb48:
  %t468 = load i32, ptr %t28
  %t469 = load i32, ptr %t30
  %t470 = getelementptr [76 x i8], ptr @str17, i32 0, i32 0
  %t471 = alloca i32, i32 1
  %t472 = getelementptr i32, ptr %t471, i32 0
  store i32 %t469, ptr %t472
  %t473 = alloca ptr, i32 1
  %t474 = getelementptr ptr, ptr %t473, i32 0
  store ptr %t472, ptr %t474
  %t475 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t468, ptr %t470, ptr %t473, ptr %t475, i32 1, i32 0)
  br label %L20015
L20015:
  br label %bb50
bb50:
  br label %L20016
L20010:
  br label %bb52
bb52:
  %t476 = load i32, ptr %t28
  %t477 = load i32, ptr %t30
  %t478 = getelementptr [59 x i8], ptr @str18, i32 0, i32 0
  %t479 = alloca i32, i32 1
  %t480 = getelementptr i32, ptr %t479, i32 0
  store i32 %t477, ptr %t480
  %t481 = alloca ptr, i32 1
  %t482 = getelementptr ptr, ptr %t481, i32 0
  store ptr %t480, ptr %t482
  %t483 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t476, ptr %t478, ptr %t481, ptr %t483, i32 1, i32 0)
  br label %L20011
L20011:
  br label %L20016
L20016:
  %t484 = load i32, ptr %t19
  %t485 = add i32 %t484, 1
  store i32 %t485, ptr %t19
  br label %bb55
bb55:
  %t486 = load i32, ptr %t28
  %t487 = load i32, ptr %t32
  %t488 = load i32, ptr %t0
  %t489 = trunc i32 %t488 to i1
  %t490 = load i32, ptr %t1
  %t491 = trunc i32 %t490 to i1
  %t492 = load i32, ptr %t31
  %t493 = select i1 %t489, i32 84, i32 70
  %t494 = select i1 %t491, i32 84, i32 70
  %t495 = getelementptr [202 x i8], ptr @str19, i32 0, i32 0
  %t496 = alloca i32, i32 14
  %t497 = getelementptr i32, ptr %t496, i32 0
  store i32 %t487, ptr %t497
  %t498 = getelementptr i32, ptr %t496, i32 1
  store i32 %t493, ptr %t498
  %t499 = getelementptr i32, ptr %t496, i32 2
  store i32 %t494, ptr %t499
  %t500 = getelementptr i32, ptr %t496, i32 3
  store i32 %t492, ptr %t500
  %t501 = getelementptr i32, ptr %t496, i32 4
  store i32 10, ptr %t501
  %t502 = getelementptr i32, ptr %t496, i32 5
  store i32 10, ptr %t502
  %t503 = getelementptr i32, ptr %t496, i32 6
  store i32 3, ptr %t503
  %t504 = getelementptr i32, ptr %t496, i32 7
  store i32 3, ptr %t504
  %t505 = getelementptr i32, ptr %t496, i32 8
  store i32 9, ptr %t505
  %t506 = getelementptr i32, ptr %t496, i32 9
  store i32 9, ptr %t506
  %t507 = getelementptr i32, ptr %t496, i32 10
  store i32 3, ptr %t507
  %t508 = getelementptr i32, ptr %t496, i32 11
  store i32 3, ptr %t508
  %t509 = getelementptr i32, ptr %t496, i32 12
  store i32 4, ptr %t509
  %t510 = getelementptr i32, ptr %t496, i32 13
  store i32 4, ptr %t510
  %t511 = alloca ptr, i32 19
  %t512 = getelementptr ptr, ptr %t511, i32 0
  store ptr %t497, ptr %t512
  %t513 = getelementptr ptr, ptr %t511, i32 1
  store ptr %t498, ptr %t513
  %t514 = getelementptr ptr, ptr %t511, i32 2
  store ptr %t499, ptr %t514
  %t515 = getelementptr ptr, ptr %t511, i32 3
  store ptr %t500, ptr %t515
  %t516 = getelementptr ptr, ptr %t511, i32 4
  store ptr %t501, ptr %t516
  %t517 = getelementptr ptr, ptr %t511, i32 5
  store ptr %t502, ptr %t517
  %t518 = getelementptr ptr, ptr %t511, i32 6
  store ptr %t2, ptr %t518
  %t519 = getelementptr ptr, ptr %t511, i32 7
  store ptr %t503, ptr %t519
  %t520 = getelementptr ptr, ptr %t511, i32 8
  store ptr %t504, ptr %t520
  %t521 = getelementptr ptr, ptr %t511, i32 9
  store ptr %t3, ptr %t521
  %t522 = getelementptr ptr, ptr %t511, i32 10
  store ptr %t505, ptr %t522
  %t523 = getelementptr ptr, ptr %t511, i32 11
  store ptr %t506, ptr %t523
  %t524 = getelementptr ptr, ptr %t511, i32 12
  store ptr %t4, ptr %t524
  %t525 = getelementptr ptr, ptr %t511, i32 13
  store ptr %t507, ptr %t525
  %t526 = getelementptr ptr, ptr %t511, i32 14
  store ptr %t508, ptr %t526
  %t527 = getelementptr ptr, ptr %t511, i32 15
  store ptr %t5, ptr %t527
  %t528 = getelementptr ptr, ptr %t511, i32 16
  store ptr %t509, ptr %t528
  %t529 = getelementptr ptr, ptr %t511, i32 17
  store ptr %t510, ptr %t529
  %t530 = getelementptr ptr, ptr %t511, i32 18
  store ptr %t6, ptr %t530
  %t531 = getelementptr [20 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t486, ptr %t495, ptr %t511, ptr %t531, i32 19, i32 0)
  br label %L20012
L20012:
  br label %bb57
bb57:
  %t532 = load i32, ptr %t28
  %t533 = load i32, ptr %t29
  %t534 = getelementptr [200 x i8], ptr @str21, i32 0, i32 0
  %t535 = alloca i32, i32 1
  %t536 = getelementptr i32, ptr %t535, i32 0
  store i32 %t533, ptr %t536
  %t537 = alloca ptr, i32 1
  %t538 = getelementptr ptr, ptr %t537, i32 0
  store ptr %t536, ptr %t538
  %t539 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t532, ptr %t534, ptr %t537, ptr %t539, i32 1, i32 0)
  br label %L20013
L20013:
  br label %L11
L11:
  br label %L43803
L43803:
  %t540 = load i32, ptr %t29
  %t541 = getelementptr [7 x i8], ptr @str22, i32 0, i32 0
  %t542 = call i32 @col6forge_close_ex(i32 %t540, ptr %t541, i32 6)
  br label %bb61
bb61:
  %t543 = load i32, ptr %t18
  %t544 = load i32, ptr %t19
  %t545 = add i32 %t543, %t544
  %t546 = load i32, ptr %t20
  %t547 = add i32 %t545, %t546
  %t548 = load i32, ptr %t21
  %t549 = add i32 %t547, %t548
  store i32 %t549, ptr %t23
  %t550 = load i32, ptr %t26
  %t551 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t550, ptr %t551, ptr null, ptr null, i32 0, i32 0)
  br label %bb63
bb63:
  %t552 = load i32, ptr %t26
  %t553 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t552, ptr %t553, ptr null, ptr null, i32 0, i32 0)
  br label %bb64
bb64:
  %t554 = load i32, ptr %t26
  %t555 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t554, ptr %t555, ptr null, ptr null, i32 0, i32 0)
  br label %bb65
bb65:
  %t556 = load i32, ptr %t26
  %t557 = load i32, ptr %t18
  %t558 = getelementptr [40 x i8], ptr @str23, i32 0, i32 0
  %t559 = alloca i32, i32 1
  %t560 = getelementptr i32, ptr %t559, i32 0
  store i32 %t557, ptr %t560
  %t561 = alloca ptr, i32 1
  %t562 = getelementptr ptr, ptr %t561, i32 0
  store ptr %t560, ptr %t562
  %t563 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t556, ptr %t558, ptr %t561, ptr %t563, i32 1, i32 0)
  br label %bb66
bb66:
  %t564 = load i32, ptr %t26
  %t565 = load i32, ptr %t19
  %t566 = getelementptr [40 x i8], ptr @str24, i32 0, i32 0
  %t567 = alloca i32, i32 1
  %t568 = getelementptr i32, ptr %t567, i32 0
  store i32 %t565, ptr %t568
  %t569 = alloca ptr, i32 1
  %t570 = getelementptr ptr, ptr %t569, i32 0
  store ptr %t568, ptr %t570
  %t571 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t564, ptr %t566, ptr %t569, ptr %t571, i32 1, i32 0)
  br label %bb67
bb67:
  %t572 = load i32, ptr %t26
  %t573 = load i32, ptr %t20
  %t574 = getelementptr [41 x i8], ptr @str25, i32 0, i32 0
  %t575 = alloca i32, i32 1
  %t576 = getelementptr i32, ptr %t575, i32 0
  store i32 %t573, ptr %t576
  %t577 = alloca ptr, i32 1
  %t578 = getelementptr ptr, ptr %t577, i32 0
  store ptr %t576, ptr %t578
  %t579 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t572, ptr %t574, ptr %t577, ptr %t579, i32 1, i32 0)
  br label %bb68
bb68:
  %t580 = load i32, ptr %t26
  %t581 = load i32, ptr %t21
  %t582 = getelementptr [52 x i8], ptr @str26, i32 0, i32 0
  %t583 = alloca i32, i32 1
  %t584 = getelementptr i32, ptr %t583, i32 0
  store i32 %t581, ptr %t584
  %t585 = alloca ptr, i32 1
  %t586 = getelementptr ptr, ptr %t585, i32 0
  store ptr %t584, ptr %t586
  %t587 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t580, ptr %t582, ptr %t585, ptr %t587, i32 1, i32 0)
  br label %bb69
bb69:
  %t588 = load i32, ptr %t26
  %t589 = load i32, ptr %t23
  %t590 = load i32, ptr %t23
  %t591 = load i32, ptr %t22
  %t592 = getelementptr [49 x i8], ptr @str27, i32 0, i32 0
  %t593 = alloca i32, i32 2
  %t594 = getelementptr i32, ptr %t593, i32 0
  store i32 %t590, ptr %t594
  %t595 = getelementptr i32, ptr %t593, i32 1
  store i32 %t591, ptr %t595
  %t596 = alloca ptr, i32 2
  %t597 = getelementptr ptr, ptr %t596, i32 0
  store ptr %t594, ptr %t597
  %t598 = getelementptr ptr, ptr %t596, i32 1
  store ptr %t595, ptr %t598
  %t599 = getelementptr [3 x i8], ptr @str28, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t588, ptr %t592, ptr %t596, ptr %t599, i32 2, i32 0)
  br label %bb70
bb70:
  %t600 = load i32, ptr %t26
  %t601 = getelementptr [49 x i8], ptr @str29, i32 0, i32 0
  %t602 = alloca i32, i32 4
  %t603 = getelementptr i32, ptr %t602, i32 0
  store i32 5, ptr %t603
  %t604 = getelementptr i32, ptr %t602, i32 1
  store i32 5, ptr %t604
  %t605 = getelementptr i32, ptr %t602, i32 2
  store i32 5, ptr %t605
  %t606 = getelementptr i32, ptr %t602, i32 3
  store i32 5, ptr %t606
  %t607 = alloca ptr, i32 6
  %t608 = getelementptr ptr, ptr %t607, i32 0
  store ptr %t603, ptr %t608
  %t609 = getelementptr ptr, ptr %t607, i32 1
  store ptr %t604, ptr %t609
  %t610 = getelementptr ptr, ptr %t607, i32 2
  store ptr %t11, ptr %t610
  %t611 = getelementptr ptr, ptr %t607, i32 3
  store ptr %t605, ptr %t611
  %t612 = getelementptr ptr, ptr %t607, i32 4
  store ptr %t606, ptr %t612
  %t613 = getelementptr ptr, ptr %t607, i32 5
  store ptr %t11, ptr %t613
  %t614 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t600, ptr %t601, ptr %t607, ptr %t614, i32 6, i32 0)
  br label %bb71
bb71:
  %t615 = load i32, ptr %t26
  %t616 = getelementptr [44 x i8], ptr @str30, i32 0, i32 0
  %t617 = alloca i32, i32 8
  %t618 = getelementptr i32, ptr %t617, i32 0
  store i32 13, ptr %t618
  %t619 = getelementptr i32, ptr %t617, i32 1
  store i32 13, ptr %t619
  %t620 = getelementptr i32, ptr %t617, i32 2
  store i32 20, ptr %t620
  %t621 = getelementptr i32, ptr %t617, i32 3
  store i32 20, ptr %t621
  %t622 = getelementptr i32, ptr %t617, i32 4
  store i32 10, ptr %t622
  %t623 = getelementptr i32, ptr %t617, i32 5
  store i32 10, ptr %t623
  %t624 = getelementptr i32, ptr %t617, i32 6
  store i32 13, ptr %t624
  %t625 = getelementptr i32, ptr %t617, i32 7
  store i32 13, ptr %t625
  %t626 = alloca ptr, i32 12
  %t627 = getelementptr ptr, ptr %t626, i32 0
  store ptr %t618, ptr %t627
  %t628 = getelementptr ptr, ptr %t626, i32 1
  store ptr %t619, ptr %t628
  %t629 = getelementptr ptr, ptr %t626, i32 2
  store ptr %t15, ptr %t629
  %t630 = getelementptr ptr, ptr %t626, i32 3
  store ptr %t620, ptr %t630
  %t631 = getelementptr ptr, ptr %t626, i32 4
  store ptr %t621, ptr %t631
  %t632 = getelementptr ptr, ptr %t626, i32 5
  store ptr %t13, ptr %t632
  %t633 = getelementptr ptr, ptr %t626, i32 6
  store ptr %t622, ptr %t633
  %t634 = getelementptr ptr, ptr %t626, i32 7
  store ptr %t623, ptr %t634
  %t635 = getelementptr ptr, ptr %t626, i32 8
  store ptr %t14, ptr %t635
  %t636 = getelementptr ptr, ptr %t626, i32 9
  store ptr %t624, ptr %t636
  %t637 = getelementptr ptr, ptr %t626, i32 10
  store ptr %t625, ptr %t637
  %t638 = getelementptr ptr, ptr %t626, i32 11
  store ptr %t17, ptr %t638
  %t639 = getelementptr [13 x i8], ptr @str31, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t615, ptr %t616, ptr %t626, ptr %t639, i32 12, i32 0)
  br label %bb72
bb72:
  %t640 = load i32, ptr %t26
  %t641 = getelementptr [79 x i8], ptr @str32, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t640, ptr %t641, ptr null, ptr null, i32 0, i32 0)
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
  br label %bb105
bb105:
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
@str7 = private unnamed_addr constant [102 x i8] c" \0A INQF1 - (438) INQUIRE BY FILE\0A\0A SEQUENTIAL FORMATTED FILE, CONNECTED BY OPEN\0A\0A ANS REF. - 12.10.3\0A\00", align 1
@str8 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str9 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str10 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str11 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [11 x i8] c"SEQUENTIAL\00", align 1
@str14 = private unnamed_addr constant [10 x i8] c"FORMATTED\00", align 1
@str15 = private unnamed_addr constant [5 x i8] c"NULL\00", align 1
@str16 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str17 = private unnamed_addr constant [76 x i8] c"   %3d     FAIL            ERROR IN EXECUTION OF INQUIRE STATEMENT (ERR=)\0A\0A\00", align 1
@str18 = private unnamed_addr constant [59 x i8] c"   %3d     FAIL            ERROR IN AN INQUIRE SPECIFIER\0A\0A\00", align 1
@str19 = private unnamed_addr constant [202 x i8] c"                 COMPUTED: IOSTAT=%1d, EXIST=%1c ,OPENED=%1c, NUMBER=%4d,\0A                           ACCESS=%*.*s, SEQUENTIAL=%*.*s, FORM=%*.*s,\0A                           FORMATTED=%*.*s, BLANK=%*.*s\0A\00", align 1
@str20 = private unnamed_addr constant [20 x i8] c"iiiiiisiisiisiisiis\00", align 1
@str21 = private unnamed_addr constant [200 x i8] c"                 CORRECT:  IOSTAT=0, EXIST=T, OPENED=T, NUMBER=%4d,\0A                           ACCESS=SEQUENTIAL, SEQUENTIAL=YES, FORM=FORMATTED,\0A                           FORMATTED=YES, BLANK=NULL\0A\00", align 1
@str22 = private unnamed_addr constant [7 x i8] c"DELETE\00", align 1
@str23 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@str24 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@str25 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@str26 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@str27 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
@str28 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str29 = private unnamed_addr constant [49 x i8] c" \0A *%*.*sEND*              END OF TEST - %*.*s\0A\0A\00", align 1
@str30 = private unnamed_addr constant [44 x i8] c" %*.*s             %*.*s   *   %*.*s/%*.*s\0A\00", align 1
@str31 = private unnamed_addr constant [13 x i8] c"iisiisiisiis\00", align 1
@str32 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
define i32 @main() {
entry:
  call void @fm919_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare i32 @col6forge_close_ex(i32, ptr, i32)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare void @col6forge_inquire_file(ptr, i32, ptr, ptr, ptr, ptr, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, ptr, ...)
declare i32 @col6forge_open_ex(i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, i32, i32)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare void @exit(i32)
