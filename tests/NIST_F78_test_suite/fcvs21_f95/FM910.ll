; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM910.f"
@fmt_fm910_41100 = private unnamed_addr constant [111 x i8] c" \0A DIRAF2 - (411) DIRECT ACCESS UNFORMATTED FILE\0A\0A WITH OPTION TO OPEN AS A SEQUENTIAL FILE\0A\0A ANS REF. - 12.5\0A\00", align 1
@fmt_fm910_41102 = private unnamed_addr constant [487 x i8] c"                                                 TESTS 2 THRU 6 ARE EXPECTED TO \0A                                                 EXECUTE                        \0A                                                 TEST 1 IS OPTIONAL AND IS NOT  \0A                                                 EXECUTED IF DIRECT ACCESS      \0A                                                 FILE CANNOT BE REOPENED AS     \0A                                                 A SEQUENTIAL FILE              \0A\00", align 1
@fmt_fm910_70010 = private unnamed_addr constant [28 x i8] c"   %3d     FAIL ON REC %2d\0A\00", align 1
@fmt_fm910_70020 = private unnamed_addr constant [135 x i8] c"                 COMPUTED: %2d %5.2f %4s %1c %10.3E (%6.3f, %6.3f)\0A                 CORRECT:  %2d %5.2f %4s %1c %10.3E (%6.3f, %6.3f)\0A\00", align 1
@fmt_fm910_70030 = private unnamed_addr constant [40 x i8] c"   %3d     FAIL ON RECL AND/OR NEXTREC\0A\00", align 1
@fmt_fm910_70040 = private unnamed_addr constant [103 x i8] c"                 COMPUTED:  RECL=%4d, NEXTREC=%4d\0A                 CORRECT:   RECL=  80, NEXTREC=   1\0A\00", align 1
@fmt_fm910_70050 = private unnamed_addr constant [40 x i8] c"   %3d     FAIL ON RECL AND/OR NEXTREC\0A\00", align 1
@fmt_fm910_70060 = private unnamed_addr constant [103 x i8] c"                 COMPUTED:  RECL=%4d, NEXTREC=%4d\0A                 CORRECT:   RECL=  80, NEXTREC=   6\0A\00", align 1
@fmt_fm910_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm910_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm910_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm910_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm910_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm910_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm910_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm910_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm910_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm910_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm910_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm910_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm910_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm910_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm910_80031 = private unnamed_addr constant [89 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %17.10E\0A                 CORRECT=  %17.10E\0A\00", align 1
@fmt_fm910_80033 = private unnamed_addr constant [50 x i8] c"                 COMPUTED= %17.10E          %31s\0A\00", align 1
@fmt_fm910_80035 = private unnamed_addr constant [50 x i8] c"                 CORRECT=  %17.10E          %31s\0A\00", align 1
@fmt_fm910_80037 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm910_80039 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm910_80041 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm910_80043 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm910_80045 = private unnamed_addr constant [107 x i8] c"   %3d     FAIL  \0A                 COMPUTED= (%12.5f, %12.5f)\0A                 CORRECT=  (%12.5f, %12.5f)\0A\00", align 1
@fmt_fm910_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm910_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm910_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm910_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm910_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm910_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm910_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm910_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm910_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm910_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm910_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm910_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm910_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm910_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm910_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm910_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm910_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm910_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm910_() {
entry:
  %t0 = alloca i32, i32 10
  %t1 = alloca i32, i32 15
  %t2 = alloca float, i32 10
  %t3 = alloca float, i32 15
  %t4 = alloca i8, i32 4
  %t5 = alloca i8, i32 4
  %t6 = alloca i8, i32 4
  %t7 = alloca i8, i32 40
  %t8 = alloca i8, i32 60
  %t9 = alloca i32
  %t10 = alloca i32
  %t11 = alloca i32, i32 10
  %t12 = alloca i32, i32 15
  %t13 = alloca double
  %t14 = alloca double
  %t15 = alloca double, i32 10
  %t16 = alloca double, i32 15
  %t17 = alloca {float, float}
  %t18 = alloca {float, float}
  %t19 = alloca {float, float}, i32 10
  %t20 = alloca {float, float}, i32 15
  %t21 = alloca i8, i32 15
  %t22 = alloca i8, i32 13
  %t23 = alloca i8, i32 17
  %t24 = alloca i8, i32 17
  %t25 = alloca i8, i32 5
  %t26 = alloca i8, i32 20
  %t27 = alloca i8, i32 20
  %t28 = alloca i8, i32 10
  %t29 = alloca i8, i32 13
  %t30 = alloca i8, i32 31
  %t31 = alloca i8, i32 13
  %t32 = alloca i32
  %t33 = alloca i32
  %t34 = alloca i32
  %t35 = alloca i32
  %t36 = alloca i32
  %t37 = alloca i32
  %t38 = alloca i32
  %t39 = alloca i32
  %t40 = alloca i32
  %t41 = alloca i32
  %t42 = alloca i32
  %t43 = alloca i32
  %t44 = alloca i32
  %t45 = alloca i32
  %t46 = alloca i32
  %t47 = alloca i32
  %t48 = alloca float
  %t49 = alloca i32
  %t50 = alloca i32
  %t51 = alloca i32
  %t52 = alloca float
  %t53 = alloca i32
  br label %bb0
bb0:
  %t54 = alloca i8, i32 13
  %t55 = getelementptr i8, ptr %t54, i32 0
  store i8 86, ptr %t55
  %t56 = getelementptr i8, ptr %t54, i32 1
  store i8 69, ptr %t56
  %t57 = getelementptr i8, ptr %t54, i32 2
  store i8 82, ptr %t57
  %t58 = getelementptr i8, ptr %t54, i32 3
  store i8 83, ptr %t58
  %t59 = getelementptr i8, ptr %t54, i32 4
  store i8 73, ptr %t59
  %t60 = getelementptr i8, ptr %t54, i32 5
  store i8 79, ptr %t60
  %t61 = getelementptr i8, ptr %t54, i32 6
  store i8 78, ptr %t61
  %t62 = getelementptr i8, ptr %t54, i32 7
  store i8 32, ptr %t62
  %t63 = getelementptr i8, ptr %t54, i32 8
  store i8 50, ptr %t63
  %t64 = getelementptr i8, ptr %t54, i32 9
  store i8 46, ptr %t64
  %t65 = getelementptr i8, ptr %t54, i32 10
  store i8 49, ptr %t65
  %t66 = getelementptr i8, ptr %t54, i32 11
  store i8 32, ptr %t66
  %t67 = getelementptr i8, ptr %t54, i32 12
  store i8 32, ptr %t67
  %t68 = alloca i32
  store i32 0, ptr %t68
  br label %str_loop_cond0
str_loop_cond0:
  %t69 = load i32, ptr %t68
  %t70 = icmp slt i32 %t69, 13
  br i1 %t70, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t71 = icmp slt i32 %t69, 13
  br i1 %t71, label %str_copy2, label %str_pad3
str_copy2:
  %t72 = getelementptr i8, ptr %t54, i32 %t69
  %t73 = load i8, ptr %t72
  %t74 = getelementptr i8, ptr %t22, i32 %t69
  store i8 %t73, ptr %t74
  br label %str_loop_inc4
str_pad3:
  %t75 = getelementptr i8, ptr %t22, i32 %t69
  store i8 32, ptr %t75
  br label %str_loop_inc4
str_loop_inc4:
  %t76 = add i32 %t69, 1
  store i32 %t76, ptr %t68
  br label %str_loop_cond0
str_loop_end5:
  %t77 = alloca i8, i32 17
  %t78 = getelementptr i8, ptr %t77, i32 0
  store i8 57, ptr %t78
  %t79 = getelementptr i8, ptr %t77, i32 1
  store i8 51, ptr %t79
  %t80 = getelementptr i8, ptr %t77, i32 2
  store i8 47, ptr %t80
  %t81 = getelementptr i8, ptr %t77, i32 3
  store i8 49, ptr %t81
  %t82 = getelementptr i8, ptr %t77, i32 4
  store i8 48, ptr %t82
  %t83 = getelementptr i8, ptr %t77, i32 5
  store i8 47, ptr %t83
  %t84 = getelementptr i8, ptr %t77, i32 6
  store i8 50, ptr %t84
  %t85 = getelementptr i8, ptr %t77, i32 7
  store i8 49, ptr %t85
  %t86 = getelementptr i8, ptr %t77, i32 8
  store i8 42, ptr %t86
  %t87 = getelementptr i8, ptr %t77, i32 9
  store i8 50, ptr %t87
  %t88 = getelementptr i8, ptr %t77, i32 10
  store i8 49, ptr %t88
  %t89 = getelementptr i8, ptr %t77, i32 11
  store i8 46, ptr %t89
  %t90 = getelementptr i8, ptr %t77, i32 12
  store i8 48, ptr %t90
  %t91 = getelementptr i8, ptr %t77, i32 13
  store i8 50, ptr %t91
  %t92 = getelementptr i8, ptr %t77, i32 14
  store i8 46, ptr %t92
  %t93 = getelementptr i8, ptr %t77, i32 15
  store i8 48, ptr %t93
  %t94 = getelementptr i8, ptr %t77, i32 16
  store i8 48, ptr %t94
  %t95 = alloca i32
  store i32 0, ptr %t95
  br label %str_loop_cond6
str_loop_cond6:
  %t96 = load i32, ptr %t95
  %t97 = icmp slt i32 %t96, 17
  br i1 %t97, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t98 = icmp slt i32 %t96, 17
  br i1 %t98, label %str_copy8, label %str_pad9
str_copy8:
  %t99 = getelementptr i8, ptr %t77, i32 %t96
  %t100 = load i8, ptr %t99
  %t101 = getelementptr i8, ptr %t23, i32 %t96
  store i8 %t100, ptr %t101
  br label %str_loop_inc10
str_pad9:
  %t102 = getelementptr i8, ptr %t23, i32 %t96
  store i8 32, ptr %t102
  br label %str_loop_inc10
str_loop_inc10:
  %t103 = add i32 %t96, 1
  store i32 %t103, ptr %t95
  br label %str_loop_cond6
str_loop_end11:
  %t104 = alloca i8, i32 13
  %t105 = getelementptr i8, ptr %t104, i32 0
  store i8 42, ptr %t105
  %t106 = getelementptr i8, ptr %t104, i32 1
  store i8 78, ptr %t106
  %t107 = getelementptr i8, ptr %t104, i32 2
  store i8 79, ptr %t107
  %t108 = getelementptr i8, ptr %t104, i32 3
  store i8 32, ptr %t108
  %t109 = getelementptr i8, ptr %t104, i32 4
  store i8 68, ptr %t109
  %t110 = getelementptr i8, ptr %t104, i32 5
  store i8 65, ptr %t110
  %t111 = getelementptr i8, ptr %t104, i32 6
  store i8 84, ptr %t111
  %t112 = getelementptr i8, ptr %t104, i32 7
  store i8 69, ptr %t112
  %t113 = getelementptr i8, ptr %t104, i32 8
  store i8 42, ptr %t113
  %t114 = getelementptr i8, ptr %t104, i32 9
  store i8 84, ptr %t114
  %t115 = getelementptr i8, ptr %t104, i32 10
  store i8 73, ptr %t115
  %t116 = getelementptr i8, ptr %t104, i32 11
  store i8 77, ptr %t116
  %t117 = getelementptr i8, ptr %t104, i32 12
  store i8 69, ptr %t117
  %t118 = alloca i32
  store i32 0, ptr %t118
  br label %str_loop_cond12
str_loop_cond12:
  %t119 = load i32, ptr %t118
  %t120 = icmp slt i32 %t119, 17
  br i1 %t120, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t121 = icmp slt i32 %t119, 13
  br i1 %t121, label %str_copy14, label %str_pad15
str_copy14:
  %t122 = getelementptr i8, ptr %t104, i32 %t119
  %t123 = load i8, ptr %t122
  %t124 = getelementptr i8, ptr %t24, i32 %t119
  store i8 %t123, ptr %t124
  br label %str_loop_inc16
str_pad15:
  %t125 = getelementptr i8, ptr %t24, i32 %t119
  store i8 32, ptr %t125
  br label %str_loop_inc16
str_loop_inc16:
  %t126 = add i32 %t119, 1
  store i32 %t126, ptr %t118
  br label %str_loop_cond12
str_loop_end17:
  %t127 = alloca i8, i32 16
  %t128 = getelementptr i8, ptr %t127, i32 0
  store i8 42, ptr %t128
  %t129 = getelementptr i8, ptr %t127, i32 1
  store i8 78, ptr %t129
  %t130 = getelementptr i8, ptr %t127, i32 2
  store i8 79, ptr %t130
  %t131 = getelementptr i8, ptr %t127, i32 3
  store i8 78, ptr %t131
  %t132 = getelementptr i8, ptr %t127, i32 4
  store i8 69, ptr %t132
  %t133 = getelementptr i8, ptr %t127, i32 5
  store i8 32, ptr %t133
  %t134 = getelementptr i8, ptr %t127, i32 6
  store i8 83, ptr %t134
  %t135 = getelementptr i8, ptr %t127, i32 7
  store i8 80, ptr %t135
  %t136 = getelementptr i8, ptr %t127, i32 8
  store i8 69, ptr %t136
  %t137 = getelementptr i8, ptr %t127, i32 9
  store i8 67, ptr %t137
  %t138 = getelementptr i8, ptr %t127, i32 10
  store i8 73, ptr %t138
  %t139 = getelementptr i8, ptr %t127, i32 11
  store i8 70, ptr %t139
  %t140 = getelementptr i8, ptr %t127, i32 12
  store i8 73, ptr %t140
  %t141 = getelementptr i8, ptr %t127, i32 13
  store i8 69, ptr %t141
  %t142 = getelementptr i8, ptr %t127, i32 14
  store i8 68, ptr %t142
  %t143 = getelementptr i8, ptr %t127, i32 15
  store i8 42, ptr %t143
  %t144 = alloca i32
  store i32 0, ptr %t144
  br label %str_loop_cond18
str_loop_cond18:
  %t145 = load i32, ptr %t144
  %t146 = icmp slt i32 %t145, 20
  br i1 %t146, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t147 = icmp slt i32 %t145, 16
  br i1 %t147, label %str_copy20, label %str_pad21
str_copy20:
  %t148 = getelementptr i8, ptr %t127, i32 %t145
  %t149 = load i8, ptr %t148
  %t150 = getelementptr i8, ptr %t26, i32 %t145
  store i8 %t149, ptr %t150
  br label %str_loop_inc22
str_pad21:
  %t151 = getelementptr i8, ptr %t26, i32 %t145
  store i8 32, ptr %t151
  br label %str_loop_inc22
str_loop_inc22:
  %t152 = add i32 %t145, 1
  store i32 %t152, ptr %t144
  br label %str_loop_cond18
str_loop_end23:
  %t153 = alloca i8, i32 17
  %t154 = getelementptr i8, ptr %t153, i32 0
  store i8 42, ptr %t154
  %t155 = getelementptr i8, ptr %t153, i32 1
  store i8 78, ptr %t155
  %t156 = getelementptr i8, ptr %t153, i32 2
  store i8 79, ptr %t156
  %t157 = getelementptr i8, ptr %t153, i32 3
  store i8 32, ptr %t157
  %t158 = getelementptr i8, ptr %t153, i32 4
  store i8 67, ptr %t158
  %t159 = getelementptr i8, ptr %t153, i32 5
  store i8 79, ptr %t159
  %t160 = getelementptr i8, ptr %t153, i32 6
  store i8 77, ptr %t160
  %t161 = getelementptr i8, ptr %t153, i32 7
  store i8 80, ptr %t161
  %t162 = getelementptr i8, ptr %t153, i32 8
  store i8 65, ptr %t162
  %t163 = getelementptr i8, ptr %t153, i32 9
  store i8 78, ptr %t163
  %t164 = getelementptr i8, ptr %t153, i32 10
  store i8 89, ptr %t164
  %t165 = getelementptr i8, ptr %t153, i32 11
  store i8 32, ptr %t165
  %t166 = getelementptr i8, ptr %t153, i32 12
  store i8 78, ptr %t166
  %t167 = getelementptr i8, ptr %t153, i32 13
  store i8 65, ptr %t167
  %t168 = getelementptr i8, ptr %t153, i32 14
  store i8 77, ptr %t168
  %t169 = getelementptr i8, ptr %t153, i32 15
  store i8 69, ptr %t169
  %t170 = getelementptr i8, ptr %t153, i32 16
  store i8 42, ptr %t170
  %t171 = alloca i32
  store i32 0, ptr %t171
  br label %str_loop_cond24
str_loop_cond24:
  %t172 = load i32, ptr %t171
  %t173 = icmp slt i32 %t172, 20
  br i1 %t173, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t174 = icmp slt i32 %t172, 17
  br i1 %t174, label %str_copy26, label %str_pad27
str_copy26:
  %t175 = getelementptr i8, ptr %t153, i32 %t172
  %t176 = load i8, ptr %t175
  %t177 = getelementptr i8, ptr %t27, i32 %t172
  store i8 %t176, ptr %t177
  br label %str_loop_inc28
str_pad27:
  %t178 = getelementptr i8, ptr %t27, i32 %t172
  store i8 32, ptr %t178
  br label %str_loop_inc28
str_loop_inc28:
  %t179 = add i32 %t172, 1
  store i32 %t179, ptr %t171
  br label %str_loop_cond24
str_loop_end29:
  %t180 = alloca i8, i32 9
  %t181 = getelementptr i8, ptr %t180, i32 0
  store i8 42, ptr %t181
  %t182 = getelementptr i8, ptr %t180, i32 1
  store i8 78, ptr %t182
  %t183 = getelementptr i8, ptr %t180, i32 2
  store i8 79, ptr %t183
  %t184 = getelementptr i8, ptr %t180, i32 3
  store i8 32, ptr %t184
  %t185 = getelementptr i8, ptr %t180, i32 4
  store i8 84, ptr %t185
  %t186 = getelementptr i8, ptr %t180, i32 5
  store i8 65, ptr %t186
  %t187 = getelementptr i8, ptr %t180, i32 6
  store i8 80, ptr %t187
  %t188 = getelementptr i8, ptr %t180, i32 7
  store i8 69, ptr %t188
  %t189 = getelementptr i8, ptr %t180, i32 8
  store i8 42, ptr %t189
  %t190 = alloca i32
  store i32 0, ptr %t190
  br label %str_loop_cond30
str_loop_cond30:
  %t191 = load i32, ptr %t190
  %t192 = icmp slt i32 %t191, 10
  br i1 %t192, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t193 = icmp slt i32 %t191, 9
  br i1 %t193, label %str_copy32, label %str_pad33
str_copy32:
  %t194 = getelementptr i8, ptr %t180, i32 %t191
  %t195 = load i8, ptr %t194
  %t196 = getelementptr i8, ptr %t28, i32 %t191
  store i8 %t195, ptr %t196
  br label %str_loop_inc34
str_pad33:
  %t197 = getelementptr i8, ptr %t28, i32 %t191
  store i8 32, ptr %t197
  br label %str_loop_inc34
str_loop_inc34:
  %t198 = add i32 %t191, 1
  store i32 %t198, ptr %t190
  br label %str_loop_cond30
str_loop_end35:
  %t199 = alloca i8, i32 12
  %t200 = getelementptr i8, ptr %t199, i32 0
  store i8 42, ptr %t200
  %t201 = getelementptr i8, ptr %t199, i32 1
  store i8 78, ptr %t201
  %t202 = getelementptr i8, ptr %t199, i32 2
  store i8 79, ptr %t202
  %t203 = getelementptr i8, ptr %t199, i32 3
  store i8 32, ptr %t203
  %t204 = getelementptr i8, ptr %t199, i32 4
  store i8 80, ptr %t204
  %t205 = getelementptr i8, ptr %t199, i32 5
  store i8 82, ptr %t205
  %t206 = getelementptr i8, ptr %t199, i32 6
  store i8 79, ptr %t206
  %t207 = getelementptr i8, ptr %t199, i32 7
  store i8 74, ptr %t207
  %t208 = getelementptr i8, ptr %t199, i32 8
  store i8 69, ptr %t208
  %t209 = getelementptr i8, ptr %t199, i32 9
  store i8 67, ptr %t209
  %t210 = getelementptr i8, ptr %t199, i32 10
  store i8 84, ptr %t210
  %t211 = getelementptr i8, ptr %t199, i32 11
  store i8 42, ptr %t211
  %t212 = alloca i32
  store i32 0, ptr %t212
  br label %str_loop_cond36
str_loop_cond36:
  %t213 = load i32, ptr %t212
  %t214 = icmp slt i32 %t213, 13
  br i1 %t214, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t215 = icmp slt i32 %t213, 12
  br i1 %t215, label %str_copy38, label %str_pad39
str_copy38:
  %t216 = getelementptr i8, ptr %t199, i32 %t213
  %t217 = load i8, ptr %t216
  %t218 = getelementptr i8, ptr %t29, i32 %t213
  store i8 %t217, ptr %t218
  br label %str_loop_inc40
str_pad39:
  %t219 = getelementptr i8, ptr %t29, i32 %t213
  store i8 32, ptr %t219
  br label %str_loop_inc40
str_loop_inc40:
  %t220 = add i32 %t213, 1
  store i32 %t220, ptr %t212
  br label %str_loop_cond36
str_loop_end41:
  %t221 = alloca i8, i32 13
  %t222 = getelementptr i8, ptr %t221, i32 0
  store i8 42, ptr %t222
  %t223 = getelementptr i8, ptr %t221, i32 1
  store i8 78, ptr %t223
  %t224 = getelementptr i8, ptr %t221, i32 2
  store i8 79, ptr %t224
  %t225 = getelementptr i8, ptr %t221, i32 3
  store i8 32, ptr %t225
  %t226 = getelementptr i8, ptr %t221, i32 4
  store i8 84, ptr %t226
  %t227 = getelementptr i8, ptr %t221, i32 5
  store i8 65, ptr %t227
  %t228 = getelementptr i8, ptr %t221, i32 6
  store i8 80, ptr %t228
  %t229 = getelementptr i8, ptr %t221, i32 7
  store i8 69, ptr %t229
  %t230 = getelementptr i8, ptr %t221, i32 8
  store i8 32, ptr %t230
  %t231 = getelementptr i8, ptr %t221, i32 9
  store i8 68, ptr %t231
  %t232 = getelementptr i8, ptr %t221, i32 10
  store i8 65, ptr %t232
  %t233 = getelementptr i8, ptr %t221, i32 11
  store i8 84, ptr %t233
  %t234 = getelementptr i8, ptr %t221, i32 12
  store i8 69, ptr %t234
  %t235 = alloca i32
  store i32 0, ptr %t235
  br label %str_loop_cond42
str_loop_cond42:
  %t236 = load i32, ptr %t235
  %t237 = icmp slt i32 %t236, 13
  br i1 %t237, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t238 = icmp slt i32 %t236, 13
  br i1 %t238, label %str_copy44, label %str_pad45
str_copy44:
  %t239 = getelementptr i8, ptr %t221, i32 %t236
  %t240 = load i8, ptr %t239
  %t241 = getelementptr i8, ptr %t31, i32 %t236
  store i8 %t240, ptr %t241
  br label %str_loop_inc46
str_pad45:
  %t242 = getelementptr i8, ptr %t31, i32 %t236
  store i8 32, ptr %t242
  br label %str_loop_inc46
str_loop_inc46:
  %t243 = add i32 %t236, 1
  store i32 %t243, ptr %t235
  br label %str_loop_cond42
str_loop_end47:
  %t244 = alloca i8, i32 5
  %t245 = getelementptr i8, ptr %t244, i32 0
  store i8 88, ptr %t245
  %t246 = getelementptr i8, ptr %t244, i32 1
  store i8 88, ptr %t246
  %t247 = getelementptr i8, ptr %t244, i32 2
  store i8 88, ptr %t247
  %t248 = getelementptr i8, ptr %t244, i32 3
  store i8 88, ptr %t248
  %t249 = getelementptr i8, ptr %t244, i32 4
  store i8 88, ptr %t249
  %t250 = alloca i32
  store i32 0, ptr %t250
  br label %str_loop_cond48
str_loop_cond48:
  %t251 = load i32, ptr %t250
  %t252 = icmp slt i32 %t251, 5
  br i1 %t252, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t253 = icmp slt i32 %t251, 5
  br i1 %t253, label %str_copy50, label %str_pad51
str_copy50:
  %t254 = getelementptr i8, ptr %t244, i32 %t251
  %t255 = load i8, ptr %t254
  %t256 = getelementptr i8, ptr %t25, i32 %t251
  store i8 %t255, ptr %t256
  br label %str_loop_inc52
str_pad51:
  %t257 = getelementptr i8, ptr %t25, i32 %t251
  store i8 32, ptr %t257
  br label %str_loop_inc52
str_loop_inc52:
  %t258 = add i32 %t251, 1
  store i32 %t258, ptr %t250
  br label %str_loop_cond48
str_loop_end53:
  %t259 = alloca i8, i32 31
  %t260 = getelementptr i8, ptr %t259, i32 0
  store i8 32, ptr %t260
  %t261 = getelementptr i8, ptr %t259, i32 1
  store i8 32, ptr %t261
  %t262 = getelementptr i8, ptr %t259, i32 2
  store i8 32, ptr %t262
  %t263 = getelementptr i8, ptr %t259, i32 3
  store i8 32, ptr %t263
  %t264 = getelementptr i8, ptr %t259, i32 4
  store i8 32, ptr %t264
  %t265 = getelementptr i8, ptr %t259, i32 5
  store i8 32, ptr %t265
  %t266 = getelementptr i8, ptr %t259, i32 6
  store i8 32, ptr %t266
  %t267 = getelementptr i8, ptr %t259, i32 7
  store i8 32, ptr %t267
  %t268 = getelementptr i8, ptr %t259, i32 8
  store i8 32, ptr %t268
  %t269 = getelementptr i8, ptr %t259, i32 9
  store i8 32, ptr %t269
  %t270 = getelementptr i8, ptr %t259, i32 10
  store i8 32, ptr %t270
  %t271 = getelementptr i8, ptr %t259, i32 11
  store i8 32, ptr %t271
  %t272 = getelementptr i8, ptr %t259, i32 12
  store i8 32, ptr %t272
  %t273 = getelementptr i8, ptr %t259, i32 13
  store i8 32, ptr %t273
  %t274 = getelementptr i8, ptr %t259, i32 14
  store i8 32, ptr %t274
  %t275 = getelementptr i8, ptr %t259, i32 15
  store i8 32, ptr %t275
  %t276 = getelementptr i8, ptr %t259, i32 16
  store i8 32, ptr %t276
  %t277 = getelementptr i8, ptr %t259, i32 17
  store i8 32, ptr %t277
  %t278 = getelementptr i8, ptr %t259, i32 18
  store i8 32, ptr %t278
  %t279 = getelementptr i8, ptr %t259, i32 19
  store i8 32, ptr %t279
  %t280 = getelementptr i8, ptr %t259, i32 20
  store i8 32, ptr %t280
  %t281 = getelementptr i8, ptr %t259, i32 21
  store i8 32, ptr %t281
  %t282 = getelementptr i8, ptr %t259, i32 22
  store i8 32, ptr %t282
  %t283 = getelementptr i8, ptr %t259, i32 23
  store i8 32, ptr %t283
  %t284 = getelementptr i8, ptr %t259, i32 24
  store i8 32, ptr %t284
  %t285 = getelementptr i8, ptr %t259, i32 25
  store i8 32, ptr %t285
  %t286 = getelementptr i8, ptr %t259, i32 26
  store i8 32, ptr %t286
  %t287 = getelementptr i8, ptr %t259, i32 27
  store i8 32, ptr %t287
  %t288 = getelementptr i8, ptr %t259, i32 28
  store i8 32, ptr %t288
  %t289 = getelementptr i8, ptr %t259, i32 29
  store i8 32, ptr %t289
  %t290 = getelementptr i8, ptr %t259, i32 30
  store i8 32, ptr %t290
  %t291 = alloca i32
  store i32 0, ptr %t291
  br label %str_loop_cond54
str_loop_cond54:
  %t292 = load i32, ptr %t291
  %t293 = icmp slt i32 %t292, 31
  br i1 %t293, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t294 = icmp slt i32 %t292, 31
  br i1 %t294, label %str_copy56, label %str_pad57
str_copy56:
  %t295 = getelementptr i8, ptr %t259, i32 %t292
  %t296 = load i8, ptr %t295
  %t297 = getelementptr i8, ptr %t30, i32 %t292
  store i8 %t296, ptr %t297
  br label %str_loop_inc58
str_pad57:
  %t298 = getelementptr i8, ptr %t30, i32 %t292
  store i8 32, ptr %t298
  br label %str_loop_inc58
str_loop_inc58:
  %t299 = add i32 %t292, 1
  store i32 %t299, ptr %t291
  br label %str_loop_cond54
str_loop_end59:
  store i32 0, ptr %t32
  store i32 0, ptr %t33
  store i32 0, ptr %t34
  store i32 0, ptr %t35
  store i32 0, ptr %t36
  store i32 0, ptr %t37
  store i32 0, ptr %t38
  store i32 05, ptr %t39
  store i32 06, ptr %t40
  store i32 24, ptr %t41
  store i32 25, ptr %t42
  %t300 = alloca i8, i32 15
  %t301 = getelementptr i8, ptr %t300, i32 0
  store i8 32, ptr %t301
  %t302 = getelementptr i8, ptr %t300, i32 1
  store i8 32, ptr %t302
  %t303 = getelementptr i8, ptr %t300, i32 2
  store i8 32, ptr %t303
  %t304 = getelementptr i8, ptr %t300, i32 3
  store i8 32, ptr %t304
  %t305 = getelementptr i8, ptr %t300, i32 4
  store i8 32, ptr %t305
  %t306 = getelementptr i8, ptr %t300, i32 5
  store i8 32, ptr %t306
  %t307 = getelementptr i8, ptr %t300, i32 6
  store i8 32, ptr %t307
  %t308 = getelementptr i8, ptr %t300, i32 7
  store i8 32, ptr %t308
  %t309 = getelementptr i8, ptr %t300, i32 8
  store i8 68, ptr %t309
  %t310 = getelementptr i8, ptr %t300, i32 9
  store i8 73, ptr %t310
  %t311 = getelementptr i8, ptr %t300, i32 10
  store i8 82, ptr %t311
  %t312 = getelementptr i8, ptr %t300, i32 11
  store i8 70, ptr %t312
  %t313 = getelementptr i8, ptr %t300, i32 12
  store i8 73, ptr %t313
  %t314 = getelementptr i8, ptr %t300, i32 13
  store i8 76, ptr %t314
  %t315 = getelementptr i8, ptr %t300, i32 14
  store i8 69, ptr %t315
  %t316 = alloca i32
  store i32 0, ptr %t316
  br label %str_loop_cond60
str_loop_cond60:
  %t317 = load i32, ptr %t316
  %t318 = icmp slt i32 %t317, 15
  br i1 %t318, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t319 = icmp slt i32 %t317, 15
  br i1 %t319, label %str_copy62, label %str_pad63
str_copy62:
  %t320 = getelementptr i8, ptr %t300, i32 %t317
  %t321 = load i8, ptr %t320
  %t322 = getelementptr i8, ptr %t21, i32 %t317
  store i8 %t321, ptr %t322
  br label %str_loop_inc64
str_pad63:
  %t323 = getelementptr i8, ptr %t21, i32 %t317
  store i8 32, ptr %t323
  br label %str_loop_inc64
str_loop_inc64:
  %t324 = add i32 %t317, 1
  store i32 %t324, ptr %t316
  br label %str_loop_cond60
str_loop_end65:
  %t325 = load i32, ptr %t40
  store i32 %t325, ptr %t43
  %t326 = load i32, ptr %t41
  store i32 %t326, ptr %t44
  %t327 = load i32, ptr %t42
  store i32 %t327, ptr %t45
  store i32 6, ptr %t36
  %t328 = alloca i8, i32 5
  %t329 = getelementptr i8, ptr %t328, i32 0
  store i8 70, ptr %t329
  %t330 = getelementptr i8, ptr %t328, i32 1
  store i8 77, ptr %t330
  %t331 = getelementptr i8, ptr %t328, i32 2
  store i8 57, ptr %t331
  %t332 = getelementptr i8, ptr %t328, i32 3
  store i8 49, ptr %t332
  %t333 = getelementptr i8, ptr %t328, i32 4
  store i8 48, ptr %t333
  %t334 = alloca i32
  store i32 0, ptr %t334
  br label %str_loop_cond66
str_loop_cond66:
  %t335 = load i32, ptr %t334
  %t336 = icmp slt i32 %t335, 5
  br i1 %t336, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t337 = icmp slt i32 %t335, 5
  br i1 %t337, label %str_copy68, label %str_pad69
str_copy68:
  %t338 = getelementptr i8, ptr %t328, i32 %t335
  %t339 = load i8, ptr %t338
  %t340 = getelementptr i8, ptr %t25, i32 %t335
  store i8 %t339, ptr %t340
  br label %str_loop_inc70
str_pad69:
  %t341 = getelementptr i8, ptr %t25, i32 %t335
  store i8 32, ptr %t341
  br label %str_loop_inc70
str_loop_inc70:
  %t342 = add i32 %t335, 1
  store i32 %t342, ptr %t334
  br label %str_loop_cond66
str_loop_end71:
  %t343 = load i32, ptr %t40
  %t344 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t343, ptr %t344, ptr null, ptr null, i32 0, i32 0)
  br label %bb22
bb22:
  %t345 = load i32, ptr %t40
  %t346 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t345, ptr %t346, ptr null, ptr null, i32 0, i32 0)
  br label %bb23
bb23:
  %t347 = load i32, ptr %t40
  %t348 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t347, ptr %t348, ptr null, ptr null, i32 0, i32 0)
  br label %bb24
bb24:
  %t349 = load i32, ptr %t40
  %t350 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t351 = alloca i32, i32 4
  %t352 = getelementptr i32, ptr %t351, i32 0
  store i32 13, ptr %t352
  %t353 = getelementptr i32, ptr %t351, i32 1
  store i32 13, ptr %t353
  %t354 = getelementptr i32, ptr %t351, i32 2
  store i32 17, ptr %t354
  %t355 = getelementptr i32, ptr %t351, i32 3
  store i32 17, ptr %t355
  %t356 = alloca ptr, i32 6
  %t357 = getelementptr ptr, ptr %t356, i32 0
  store ptr %t352, ptr %t357
  %t358 = getelementptr ptr, ptr %t356, i32 1
  store ptr %t353, ptr %t358
  %t359 = getelementptr ptr, ptr %t356, i32 2
  store ptr %t22, ptr %t359
  %t360 = getelementptr ptr, ptr %t356, i32 3
  store ptr %t354, ptr %t360
  %t361 = getelementptr ptr, ptr %t356, i32 4
  store ptr %t355, ptr %t361
  %t362 = getelementptr ptr, ptr %t356, i32 5
  store ptr %t23, ptr %t362
  %t363 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t349, ptr %t350, ptr %t356, ptr %t363, i32 6, i32 0)
  br label %bb25
bb25:
  %t364 = load i32, ptr %t40
  %t365 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t366 = alloca i32, i32 4
  %t367 = getelementptr i32, ptr %t366, i32 0
  store i32 5, ptr %t367
  %t368 = getelementptr i32, ptr %t366, i32 1
  store i32 5, ptr %t368
  %t369 = getelementptr i32, ptr %t366, i32 2
  store i32 5, ptr %t369
  %t370 = getelementptr i32, ptr %t366, i32 3
  store i32 5, ptr %t370
  %t371 = alloca ptr, i32 6
  %t372 = getelementptr ptr, ptr %t371, i32 0
  store ptr %t367, ptr %t372
  %t373 = getelementptr ptr, ptr %t371, i32 1
  store ptr %t368, ptr %t373
  %t374 = getelementptr ptr, ptr %t371, i32 2
  store ptr %t25, ptr %t374
  %t375 = getelementptr ptr, ptr %t371, i32 3
  store ptr %t369, ptr %t375
  %t376 = getelementptr ptr, ptr %t371, i32 4
  store ptr %t370, ptr %t376
  %t377 = getelementptr ptr, ptr %t371, i32 5
  store ptr %t25, ptr %t377
  %t378 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t364, ptr %t365, ptr %t371, ptr %t378, i32 6, i32 0)
  br label %bb26
bb26:
  %t379 = load i32, ptr %t40
  %t380 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t381 = alloca i32, i32 4
  %t382 = getelementptr i32, ptr %t381, i32 0
  store i32 17, ptr %t382
  %t383 = getelementptr i32, ptr %t381, i32 1
  store i32 17, ptr %t383
  %t384 = getelementptr i32, ptr %t381, i32 2
  store i32 20, ptr %t384
  %t385 = getelementptr i32, ptr %t381, i32 3
  store i32 20, ptr %t385
  %t386 = alloca ptr, i32 6
  %t387 = getelementptr ptr, ptr %t386, i32 0
  store ptr %t382, ptr %t387
  %t388 = getelementptr ptr, ptr %t386, i32 1
  store ptr %t383, ptr %t388
  %t389 = getelementptr ptr, ptr %t386, i32 2
  store ptr %t24, ptr %t389
  %t390 = getelementptr ptr, ptr %t386, i32 3
  store ptr %t384, ptr %t390
  %t391 = getelementptr ptr, ptr %t386, i32 4
  store ptr %t385, ptr %t391
  %t392 = getelementptr ptr, ptr %t386, i32 5
  store ptr %t26, ptr %t392
  %t393 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t379, ptr %t380, ptr %t386, ptr %t393, i32 6, i32 0)
  br label %bb27
bb27:
  %t394 = load i32, ptr %t43
  %t395 = getelementptr [111 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t394, ptr %t395, ptr null, ptr null, i32 0, i32 0)
  br label %L41100
L41100:
  br label %bb29
bb29:
  %t396 = load i32, ptr %t40
  %t397 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t396, ptr %t397, ptr null, ptr null, i32 0, i32 0)
  br label %bb30
bb30:
  %t398 = load i32, ptr %t40
  %t399 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t398, ptr %t399, ptr null, ptr null, i32 0, i32 0)
  br label %bb31
bb31:
  %t400 = load i32, ptr %t40
  %t401 = getelementptr [58 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t400, ptr %t401, ptr null, ptr null, i32 0, i32 0)
  br label %bb32
bb32:
  %t402 = load i32, ptr %t40
  %t403 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t402, ptr %t403, ptr null, ptr null, i32 0, i32 0)
  br label %bb33
bb33:
  %t404 = load i32, ptr %t40
  %t405 = load i32, ptr %t36
  %t406 = getelementptr [78 x i8], ptr @str11, i32 0, i32 0
  %t407 = alloca i32, i32 1
  %t408 = getelementptr i32, ptr %t407, i32 0
  store i32 %t405, ptr %t408
  %t409 = alloca ptr, i32 1
  %t410 = getelementptr ptr, ptr %t409, i32 0
  store ptr %t408, ptr %t410
  %t411 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t404, ptr %t406, ptr %t409, ptr %t411, i32 1, i32 0)
  br label %bb34
bb34:
  %t412 = sext i32 10 to i64
  %t413 = sext i32 10 to i64
  %t414 = mul i64 1, %t413
  %t415 = sext i32 15 to i64
  %t416 = sext i32 15 to i64
  %t417 = mul i64 1, %t416
  %t418 = sext i32 10 to i64
  %t419 = sext i32 10 to i64
  %t420 = mul i64 1, %t419
  %t421 = sext i32 15 to i64
  %t422 = sext i32 15 to i64
  %t423 = mul i64 1, %t422
  %t424 = sext i32 10 to i64
  %t425 = sext i32 10 to i64
  %t426 = mul i64 1, %t425
  %t427 = sext i32 15 to i64
  %t428 = sext i32 15 to i64
  %t429 = mul i64 1, %t428
  %t430 = sext i32 10 to i64
  %t431 = sext i32 10 to i64
  %t432 = mul i64 1, %t431
  %t433 = sext i32 15 to i64
  %t434 = sext i32 15 to i64
  %t435 = mul i64 1, %t434
  %t436 = sext i32 10 to i64
  %t437 = sext i32 10 to i64
  %t438 = mul i64 1, %t437
  %t439 = sext i32 15 to i64
  %t440 = sext i32 15 to i64
  %t441 = mul i64 1, %t440
  %t442 = sext i32 10 to i64
  %t443 = sext i32 10 to i64
  %t444 = mul i64 1, %t443
  %t445 = sext i32 15 to i64
  %t446 = sext i32 15 to i64
  %t447 = mul i64 1, %t446
  %t448 = sext i32 4 to i64
  %t449 = sext i32 4 to i64
  call void @sn911_(ptr %t0, ptr %t1, ptr %t2, ptr %t3, ptr %t11, ptr %t12, ptr %t15, ptr %t16, ptr %t19, ptr %t20, ptr %t7, ptr %t8, i64 %t448, i64 %t449)
  br label %bb35
bb35:
  store i32 0, ptr %t46
  %t450 = load i32, ptr %t44
  %t451 = getelementptr [7 x i8], ptr @str13, i32 0, i32 0
  %t452 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  %t453 = call i32 @col6forge_open_ex(i32 %t450, ptr %t21, i32 15, ptr %t451, i32 6, ptr null, i32 0, ptr null, i32 0, ptr %t452, i32 3, i32 132, i32 1)
  br label %bb37
bb37:
  br label %do_prelude72
do_prelude72:
  store i32 1, ptr %t47
  %t454 = icmp sle i32 1, 10
  %t455 = icmp ne i32 1, 0
  br i1 %t455, label %do_trip_range75, label %do_trip_zero_step76
do_trip_zero_step76:
  %t456 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t456, i32 158, i32 7)
  %t457 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t457)
  call void @llvm.trap()
  unreachable
do_trip_range75:
  br i1 %t454, label %do_trip_calc73, label %do_trip_empty74
do_trip_calc73:
  %t458 = sub i32 10, 1
  %t459 = add i32 %t458, 1
  %t460 = sdiv i32 %t459, 1
  %t461 = sext i32 %t460 to i64
  br label %do_trip_done77
do_trip_empty74:
  br label %do_trip_done77
do_trip_done77:
  %t462 = phi i64 [ %t461, %do_trip_calc73 ], [ 0, %do_trip_empty74 ]
  br label %do_test78
do_test78:
  %t463 = phi i64 [ 0, %do_trip_done77 ], [ %t464, %do_inc79 ]
  %t465 = icmp slt i64 %t463, %t462
  br i1 %t465, label %bb38, label %bb45
bb38:
  %t466 = load i32, ptr %t47
  %t467 = sext i32 %t466 to i64
  %t468 = sub i64 %t467, 1
  %t469 = mul i64 %t468, 1
  %t470 = add i64 0, %t469
  %t471 = getelementptr float, ptr %t2, i64 %t470
  %t472 = load float, ptr %t471
  store float %t472, ptr %t48
  %t473 = load i32, ptr %t47
  %t474 = sext i32 %t473 to i64
  %t475 = sub i64 %t474, 1
  %t476 = mul i64 %t475, 1
  %t477 = add i64 0, %t476
  %t478 = mul i64 %t477, 4
  %t479 = getelementptr i8, ptr %t7, i64 %t478
  %t480 = alloca i32
  store i32 0, ptr %t480
  br label %str_loop_cond80
str_loop_cond80:
  %t481 = load i32, ptr %t480
  %t482 = icmp slt i32 %t481, 4
  br i1 %t482, label %str_loop_body81, label %str_loop_end85
str_loop_body81:
  %t483 = icmp slt i32 %t481, 4
  br i1 %t483, label %str_copy82, label %str_pad83
str_copy82:
  %t484 = getelementptr i8, ptr %t479, i32 %t481
  %t485 = load i8, ptr %t484
  %t486 = getelementptr i8, ptr %t4, i32 %t481
  store i8 %t485, ptr %t486
  br label %str_loop_inc84
str_pad83:
  %t487 = getelementptr i8, ptr %t4, i32 %t481
  store i8 32, ptr %t487
  br label %str_loop_inc84
str_loop_inc84:
  %t488 = add i32 %t481, 1
  store i32 %t488, ptr %t480
  br label %str_loop_cond80
str_loop_end85:
  %t489 = load i32, ptr %t47
  %t490 = sext i32 %t489 to i64
  %t491 = sub i64 %t490, 1
  %t492 = mul i64 %t491, 1
  %t493 = add i64 0, %t492
  %t494 = getelementptr i32, ptr %t11, i64 %t493
  %t495 = load i32, ptr %t494
  %t496 = trunc i32 %t495 to i1
  %t497 = zext i1 %t496 to i32
  store i32 %t497, ptr %t9
  %t498 = load i32, ptr %t47
  %t499 = sext i32 %t498 to i64
  %t500 = sub i64 %t499, 1
  %t501 = mul i64 %t500, 1
  %t502 = add i64 0, %t501
  %t503 = getelementptr double, ptr %t15, i64 %t502
  %t504 = load double, ptr %t503
  store double %t504, ptr %t13
  %t505 = load i32, ptr %t47
  %t506 = sext i32 %t505 to i64
  %t507 = sub i64 %t506, 1
  %t508 = mul i64 %t507, 1
  %t509 = add i64 0, %t508
  %t510 = getelementptr {float, float}, ptr %t19, i64 %t509
  %t511 = load {float, float}, ptr %t510
  store {float, float} %t511, ptr %t17
  %t512 = load i32, ptr %t44
  %t513 = load i32, ptr %t47
  %t514 = load i32, ptr %t47
  %t515 = load float, ptr %t48
  %t516 = load i32, ptr %t9
  %t517 = trunc i32 %t516 to i1
  %t518 = load double, ptr %t13
  %t519 = load {float, float}, ptr %t17
  %t520 = alloca ptr, i32 6
  %t521 = getelementptr ptr, ptr %t520, i32 0
  store ptr %t47, ptr %t521
  %t522 = getelementptr ptr, ptr %t520, i32 1
  store ptr %t48, ptr %t522
  %t523 = getelementptr ptr, ptr %t520, i32 2
  store ptr %t4, ptr %t523
  %t524 = getelementptr ptr, ptr %t520, i32 3
  store ptr %t9, ptr %t524
  %t525 = getelementptr ptr, ptr %t520, i32 4
  store ptr %t13, ptr %t525
  %t526 = getelementptr ptr, ptr %t520, i32 5
  store ptr %t17, ptr %t526
  %t527 = getelementptr [7 x i8], ptr @str17, i32 0, i32 0
  %t528 = alloca i32, i32 6
  %t529 = getelementptr i32, ptr %t528, i32 0
  store i32 0, ptr %t529
  %t530 = getelementptr i32, ptr %t528, i32 1
  store i32 0, ptr %t530
  %t531 = getelementptr i32, ptr %t528, i32 2
  store i32 4, ptr %t531
  %t532 = getelementptr i32, ptr %t528, i32 3
  store i32 0, ptr %t532
  %t533 = getelementptr i32, ptr %t528, i32 4
  store i32 0, ptr %t533
  %t534 = getelementptr i32, ptr %t528, i32 5
  store i32 0, ptr %t534
  call void @col6forge_write_direct_typed(i32 %t512, i32 %t513, ptr %t520, ptr %t527, ptr %t528, i32 6)
  br label %L41101
L41101:
  br label %do_inc79
do_inc79:
  %t535 = load i32, ptr %t47
  %t536 = add i32 %t535, 1
  store i32 %t536, ptr %t47
  %t464 = add i64 %t463, 1
  br label %do_test78
bb45:
  %t537 = load i32, ptr %t44
  call void @col6forge_inquire_unit(i32 %t537, ptr null, ptr null, ptr null, ptr null, ptr null, i32 0, ptr %t6, i32 4, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, ptr null, ptr null)
  br label %bb46
bb46:
  %t538 = load i32, ptr %t44
  %t539 = call i32 @col6forge_close_ex(i32 %t538, ptr null, i32 0)
  br label %bb47
bb47:
  %t540 = alloca i8, i32 4
  %t541 = getelementptr i8, ptr %t540, i32 0
  store i8 89, ptr %t541
  %t542 = getelementptr i8, ptr %t540, i32 1
  store i8 69, ptr %t542
  %t543 = getelementptr i8, ptr %t540, i32 2
  store i8 83, ptr %t543
  %t544 = getelementptr i8, ptr %t540, i32 3
  store i8 32, ptr %t544
  %t545 = call i32 @col6forge_char_compare(ptr %t6, i32 4, ptr %t540, i32 4)
  %t546 = icmp eq i32 %t545, 0
  br i1 %t546, label %if_then86, label %bb48
if_then86:
  br label %L41103
bb48:
  %t547 = load i32, ptr %t43
  %t548 = getelementptr [487 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t547, ptr %t548, ptr null, ptr null, i32 0, i32 0)
  br label %L41102
L41102:
  br label %bb50
bb50:
  br label %L41119
L41103:
  store i32 1, ptr %t49
  br label %bb52
bb52:
  store i32 0, ptr %t50
  %t549 = load i32, ptr %t44
  %t550 = getelementptr [11 x i8], ptr @str19, i32 0, i32 0
  %t551 = getelementptr [12 x i8], ptr @str20, i32 0, i32 0
  %t552 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  %t553 = call i32 @col6forge_open_ex(i32 %t549, ptr %t21, i32 15, ptr %t550, i32 10, ptr %t551, i32 11, ptr null, i32 0, ptr %t552, i32 3, i32 0, i32 0)
  br label %bb54
bb54:
  %t554 = load i32, ptr %t44
  %t555 = call i32 @col6forge_rewind(i32 %t554)
  br label %bb55
bb55:
  br label %do_prelude87
do_prelude87:
  store i32 1, ptr %t47
  %t556 = icmp sle i32 1, 10
  %t557 = icmp ne i32 1, 0
  br i1 %t557, label %do_trip_range90, label %do_trip_zero_step91
do_trip_zero_step91:
  %t558 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t558, i32 184, i32 7)
  %t559 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t559)
  call void @llvm.trap()
  unreachable
do_trip_range90:
  br i1 %t556, label %do_trip_calc88, label %do_trip_empty89
do_trip_calc88:
  %t560 = sub i32 10, 1
  %t561 = add i32 %t560, 1
  %t562 = sdiv i32 %t561, 1
  %t563 = sext i32 %t562 to i64
  br label %do_trip_done92
do_trip_empty89:
  br label %do_trip_done92
do_trip_done92:
  %t564 = phi i64 [ %t563, %do_trip_calc88 ], [ 0, %do_trip_empty89 ]
  br label %do_test93
do_test93:
  %t565 = phi i64 [ 0, %do_trip_done92 ], [ %t566, %do_inc94 ]
  %t567 = icmp slt i64 %t565, %t564
  br i1 %t567, label %bb56, label %bb71
bb56:
  %t568 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t568, i32 185, i32 7)
  %t569 = load i32, ptr %t44
  %t570 = add i32 4, 4
  %t571 = add i32 %t570, 4
  %t572 = add i32 %t571, 4
  %t573 = add i32 %t572, 8
  %t574 = add i32 %t573, 8
  %t575 = call ptr @col6forge_unformatted_read_stream_begin(i32 %t569, i32 %t574)
  %t576 = alloca ptr, i32 6
  %t577 = getelementptr ptr, ptr %t576, i32 0
  store ptr %t51, ptr %t577
  %t578 = getelementptr ptr, ptr %t576, i32 1
  store ptr %t52, ptr %t578
  %t579 = getelementptr ptr, ptr %t576, i32 2
  store ptr %t5, ptr %t579
  %t580 = getelementptr ptr, ptr %t576, i32 3
  store ptr %t10, ptr %t580
  %t581 = getelementptr ptr, ptr %t576, i32 4
  store ptr %t14, ptr %t581
  %t582 = getelementptr ptr, ptr %t576, i32 5
  store ptr %t18, ptr %t582
  %t583 = getelementptr [7 x i8], ptr @str17, i32 0, i32 0
  %t584 = alloca i32, i32 6
  %t585 = getelementptr i32, ptr %t584, i32 0
  store i32 0, ptr %t585
  %t586 = getelementptr i32, ptr %t584, i32 1
  store i32 0, ptr %t586
  %t587 = getelementptr i32, ptr %t584, i32 2
  store i32 4, ptr %t587
  %t588 = getelementptr i32, ptr %t584, i32 3
  store i32 0, ptr %t588
  %t589 = getelementptr i32, ptr %t584, i32 4
  store i32 0, ptr %t589
  %t590 = getelementptr i32, ptr %t584, i32 5
  store i32 0, ptr %t590
  call i32 @col6forge_unformatted_read_stream_typed(ptr %t575, ptr %t576, ptr %t583, ptr %t584, i32 6)
  %t591 = call i32 @col6forge_unformatted_read_stream_finish(ptr %t575)
  call void @col6forge_clear_runtime_source_context()
  br label %bb57
bb57:
  %t592 = load i32, ptr %t47
  %t593 = load i32, ptr %t51
  %t594 = icmp ne i32 %t592, %t593
  br i1 %t594, label %if_then95, label %bb58
if_then95:
  br label %L20010
bb58:
  %t595 = load float, ptr %t52
  %t596 = load i32, ptr %t47
  %t597 = sext i32 %t596 to i64
  %t598 = sub i64 %t597, 1
  %t599 = mul i64 %t598, 1
  %t600 = add i64 0, %t599
  %t601 = getelementptr float, ptr %t2, i64 %t600
  %t602 = load float, ptr %t601
  %t603 = fcmp olt float %t595, %t602
  %t604 = load float, ptr %t52
  %t605 = load i32, ptr %t47
  %t606 = sext i32 %t605 to i64
  %t607 = sub i64 %t606, 1
  %t608 = mul i64 %t607, 1
  %t609 = add i64 0, %t608
  %t610 = getelementptr float, ptr %t2, i64 %t609
  %t611 = load float, ptr %t610
  %t612 = fcmp ogt float %t604, %t611
  %t613 = or i1 %t603, %t612
  br i1 %t613, label %if_then96, label %bb59
if_then96:
  br label %L20010
bb59:
  %t614 = load i32, ptr %t47
  %t615 = sext i32 %t614 to i64
  %t616 = sub i64 %t615, 1
  %t617 = mul i64 %t616, 1
  %t618 = add i64 0, %t617
  %t619 = mul i64 %t618, 4
  %t620 = getelementptr i8, ptr %t7, i64 %t619
  %t621 = call i32 @col6forge_char_compare(ptr %t5, i32 4, ptr %t620, i32 4)
  %t622 = icmp ne i32 %t621, 0
  br i1 %t622, label %if_then97, label %bb60
if_then97:
  br label %L20010
bb60:
  %t623 = load i32, ptr %t10
  %t624 = trunc i32 %t623 to i1
  %t625 = load i32, ptr %t47
  %t626 = sext i32 %t625 to i64
  %t627 = sub i64 %t626, 1
  %t628 = mul i64 %t627, 1
  %t629 = add i64 0, %t628
  %t630 = getelementptr i32, ptr %t11, i64 %t629
  %t631 = load i32, ptr %t630
  %t632 = trunc i32 %t631 to i1
  %t633 = xor i1 %t632, true
  %t634 = and i1 %t624, %t633
  %t635 = load i32, ptr %t10
  %t636 = trunc i32 %t635 to i1
  %t637 = xor i1 %t636, true
  %t638 = load i32, ptr %t47
  %t639 = sext i32 %t638 to i64
  %t640 = sub i64 %t639, 1
  %t641 = mul i64 %t640, 1
  %t642 = add i64 0, %t641
  %t643 = getelementptr i32, ptr %t11, i64 %t642
  %t644 = load i32, ptr %t643
  %t645 = trunc i32 %t644 to i1
  %t646 = and i1 %t637, %t645
  %t647 = or i1 %t634, %t646
  br i1 %t647, label %if_then98, label %bb61
if_then98:
  br label %L20010
bb61:
  %t648 = load double, ptr %t14
  %t649 = load i32, ptr %t47
  %t650 = sext i32 %t649 to i64
  %t651 = sub i64 %t650, 1
  %t652 = mul i64 %t651, 1
  %t653 = add i64 0, %t652
  %t654 = getelementptr double, ptr %t15, i64 %t653
  %t655 = load double, ptr %t654
  %t656 = fcmp olt double %t648, %t655
  %t657 = load double, ptr %t14
  %t658 = load i32, ptr %t47
  %t659 = sext i32 %t658 to i64
  %t660 = sub i64 %t659, 1
  %t661 = mul i64 %t660, 1
  %t662 = add i64 0, %t661
  %t663 = getelementptr double, ptr %t15, i64 %t662
  %t664 = load double, ptr %t663
  %t665 = fcmp ogt double %t657, %t664
  %t666 = or i1 %t656, %t665
  br i1 %t666, label %if_then99, label %bb62
if_then99:
  br label %L20010
bb62:
  %t667 = load {float, float}, ptr %t18
  %t668 = extractvalue {float, float} %t667, 0
  %t669 = load i32, ptr %t47
  %t670 = sext i32 %t669 to i64
  %t671 = sub i64 %t670, 1
  %t672 = mul i64 %t671, 1
  %t673 = add i64 0, %t672
  %t674 = getelementptr {float, float}, ptr %t19, i64 %t673
  %t675 = load {float, float}, ptr %t674
  %t676 = extractvalue {float, float} %t675, 0
  %t677 = fcmp olt float %t668, %t676
  %t678 = load {float, float}, ptr %t18
  %t679 = extractvalue {float, float} %t678, 0
  %t680 = load i32, ptr %t47
  %t681 = sext i32 %t680 to i64
  %t682 = sub i64 %t681, 1
  %t683 = mul i64 %t682, 1
  %t684 = add i64 0, %t683
  %t685 = getelementptr {float, float}, ptr %t19, i64 %t684
  %t686 = load {float, float}, ptr %t685
  %t687 = extractvalue {float, float} %t686, 0
  %t688 = fcmp ogt float %t679, %t687
  %t689 = or i1 %t677, %t688
  %t690 = load {float, float}, ptr %t18
  %t691 = extractvalue {float, float} %t690, 1
  %t692 = load i32, ptr %t47
  %t693 = sext i32 %t692 to i64
  %t694 = sub i64 %t693, 1
  %t695 = mul i64 %t694, 1
  %t696 = add i64 0, %t695
  %t697 = getelementptr {float, float}, ptr %t19, i64 %t696
  %t698 = load {float, float}, ptr %t697
  %t699 = extractvalue {float, float} %t698, 1
  %t700 = fcmp olt float %t691, %t699
  %t701 = or i1 %t689, %t700
  %t702 = load {float, float}, ptr %t18
  %t703 = extractvalue {float, float} %t702, 1
  %t704 = load i32, ptr %t47
  %t705 = sext i32 %t704 to i64
  %t706 = sub i64 %t705, 1
  %t707 = mul i64 %t706, 1
  %t708 = add i64 0, %t707
  %t709 = getelementptr {float, float}, ptr %t19, i64 %t708
  %t710 = load {float, float}, ptr %t709
  %t711 = extractvalue {float, float} %t710, 1
  %t712 = fcmp ogt float %t703, %t711
  %t713 = or i1 %t701, %t712
  br i1 %t713, label %if_then100, label %bb63
if_then100:
  br label %L20010
bb63:
  br label %L41104
L20010:
  %t714 = load i32, ptr %t50
  %t715 = add i32 %t714, 1
  store i32 %t715, ptr %t50
  br label %bb65
bb65:
  %t716 = load i32, ptr %t50
  %t717 = icmp sle i32 %t716, 1
  br i1 %t717, label %if_then101, label %bb66
if_then101:
  %t718 = load i32, ptr %t33
  %t719 = add i32 %t718, 1
  store i32 %t719, ptr %t33
  br label %bb66
bb66:
  %t720 = load i32, ptr %t43
  %t721 = load i32, ptr %t49
  %t722 = load i32, ptr %t49
  %t723 = load i32, ptr %t47
  %t724 = getelementptr [28 x i8], ptr @str22, i32 0, i32 0
  %t725 = alloca i32, i32 2
  %t726 = getelementptr i32, ptr %t725, i32 0
  store i32 %t722, ptr %t726
  %t727 = getelementptr i32, ptr %t725, i32 1
  store i32 %t723, ptr %t727
  %t728 = alloca ptr, i32 2
  %t729 = getelementptr ptr, ptr %t728, i32 0
  store ptr %t726, ptr %t729
  %t730 = getelementptr ptr, ptr %t728, i32 1
  store ptr %t727, ptr %t730
  %t731 = getelementptr [3 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t720, ptr %t724, ptr %t728, ptr %t731, i32 2, i32 0)
  br label %bb67
bb67:
  %t732 = load i32, ptr %t43
  %t733 = load i32, ptr %t51
  %t734 = load float, ptr %t52
  %t735 = load i32, ptr %t10
  %t736 = trunc i32 %t735 to i1
  %t737 = load double, ptr %t14
  %t738 = load {float, float}, ptr %t18
  %t739 = extractvalue {float, float} %t738, 0
  %t740 = extractvalue {float, float} %t738, 1
  %t741 = load i32, ptr %t47
  %t742 = load i32, ptr %t47
  %t743 = sext i32 %t742 to i64
  %t744 = sub i64 %t743, 1
  %t745 = mul i64 %t744, 1
  %t746 = add i64 0, %t745
  %t747 = getelementptr float, ptr %t2, i64 %t746
  %t748 = load i32, ptr %t47
  %t749 = sext i32 %t748 to i64
  %t750 = sub i64 %t749, 1
  %t751 = mul i64 %t750, 1
  %t752 = add i64 0, %t751
  %t753 = getelementptr float, ptr %t2, i64 %t752
  %t754 = load float, ptr %t753
  %t755 = load i32, ptr %t47
  %t756 = sext i32 %t755 to i64
  %t757 = sub i64 %t756, 1
  %t758 = mul i64 %t757, 1
  %t759 = add i64 0, %t758
  %t760 = mul i64 %t759, 4
  %t761 = getelementptr i8, ptr %t7, i64 %t760
  %t762 = load i32, ptr %t47
  %t763 = sext i32 %t762 to i64
  %t764 = sub i64 %t763, 1
  %t765 = mul i64 %t764, 1
  %t766 = add i64 0, %t765
  %t767 = mul i64 %t766, 4
  %t768 = getelementptr i8, ptr %t7, i64 %t767
  %t769 = load i32, ptr %t47
  %t770 = sext i32 %t769 to i64
  %t771 = sub i64 %t770, 1
  %t772 = mul i64 %t771, 1
  %t773 = add i64 0, %t772
  %t774 = getelementptr i32, ptr %t11, i64 %t773
  %t775 = load i32, ptr %t47
  %t776 = sext i32 %t775 to i64
  %t777 = sub i64 %t776, 1
  %t778 = mul i64 %t777, 1
  %t779 = add i64 0, %t778
  %t780 = getelementptr i32, ptr %t11, i64 %t779
  %t781 = load i32, ptr %t780
  %t782 = trunc i32 %t781 to i1
  %t783 = load i32, ptr %t47
  %t784 = sext i32 %t783 to i64
  %t785 = sub i64 %t784, 1
  %t786 = mul i64 %t785, 1
  %t787 = add i64 0, %t786
  %t788 = getelementptr double, ptr %t15, i64 %t787
  %t789 = load i32, ptr %t47
  %t790 = sext i32 %t789 to i64
  %t791 = sub i64 %t790, 1
  %t792 = mul i64 %t791, 1
  %t793 = add i64 0, %t792
  %t794 = getelementptr double, ptr %t15, i64 %t793
  %t795 = load double, ptr %t794
  %t796 = load i32, ptr %t47
  %t797 = sext i32 %t796 to i64
  %t798 = sub i64 %t797, 1
  %t799 = mul i64 %t798, 1
  %t800 = add i64 0, %t799
  %t801 = getelementptr {float, float}, ptr %t19, i64 %t800
  %t802 = load i32, ptr %t47
  %t803 = sext i32 %t802 to i64
  %t804 = sub i64 %t803, 1
  %t805 = mul i64 %t804, 1
  %t806 = add i64 0, %t805
  %t807 = getelementptr {float, float}, ptr %t19, i64 %t806
  %t808 = load {float, float}, ptr %t807
  %t809 = extractvalue {float, float} %t808, 0
  %t810 = extractvalue {float, float} %t808, 1
  %t811 = fpext float %t734 to double
  %t812 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t811)
  %t813 = select i1 %t736, i32 84, i32 70
  %t814 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t737)
  %t815 = fpext float %t739 to double
  %t816 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t815)
  %t817 = fpext float %t740 to double
  %t818 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t817)
  %t819 = fpext float %t754 to double
  %t820 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t819)
  %t821 = select i1 %t782, i32 84, i32 70
  %t822 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t795)
  %t823 = fpext float %t809 to double
  %t824 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t823)
  %t825 = fpext float %t810 to double
  %t826 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t825)
  %t827 = getelementptr [113 x i8], ptr @str24, i32 0, i32 0
  %t828 = alloca i32, i32 8
  %t829 = getelementptr i32, ptr %t828, i32 0
  store i32 %t733, ptr %t829
  %t830 = getelementptr i32, ptr %t828, i32 1
  store i32 4, ptr %t830
  %t831 = getelementptr i32, ptr %t828, i32 2
  store i32 4, ptr %t831
  %t832 = getelementptr i32, ptr %t828, i32 3
  store i32 %t813, ptr %t832
  %t833 = getelementptr i32, ptr %t828, i32 4
  store i32 %t741, ptr %t833
  %t834 = getelementptr i32, ptr %t828, i32 5
  store i32 4, ptr %t834
  %t835 = getelementptr i32, ptr %t828, i32 6
  store i32 4, ptr %t835
  %t836 = getelementptr i32, ptr %t828, i32 7
  store i32 %t821, ptr %t836
  %t837 = alloca ptr, i32 18
  %t838 = getelementptr ptr, ptr %t837, i32 0
  store ptr %t829, ptr %t838
  %t839 = getelementptr ptr, ptr %t837, i32 1
  store ptr %t812, ptr %t839
  %t840 = getelementptr ptr, ptr %t837, i32 2
  store ptr %t830, ptr %t840
  %t841 = getelementptr ptr, ptr %t837, i32 3
  store ptr %t831, ptr %t841
  %t842 = getelementptr ptr, ptr %t837, i32 4
  store ptr %t5, ptr %t842
  %t843 = getelementptr ptr, ptr %t837, i32 5
  store ptr %t832, ptr %t843
  %t844 = getelementptr ptr, ptr %t837, i32 6
  store ptr %t814, ptr %t844
  %t845 = getelementptr ptr, ptr %t837, i32 7
  store ptr %t816, ptr %t845
  %t846 = getelementptr ptr, ptr %t837, i32 8
  store ptr %t818, ptr %t846
  %t847 = getelementptr ptr, ptr %t837, i32 9
  store ptr %t833, ptr %t847
  %t848 = getelementptr ptr, ptr %t837, i32 10
  store ptr %t820, ptr %t848
  %t849 = getelementptr ptr, ptr %t837, i32 11
  store ptr %t834, ptr %t849
  %t850 = getelementptr ptr, ptr %t837, i32 12
  store ptr %t835, ptr %t850
  %t851 = getelementptr ptr, ptr %t837, i32 13
  store ptr %t768, ptr %t851
  %t852 = getelementptr ptr, ptr %t837, i32 14
  store ptr %t836, ptr %t852
  %t853 = getelementptr ptr, ptr %t837, i32 15
  store ptr %t822, ptr %t853
  %t854 = getelementptr ptr, ptr %t837, i32 16
  store ptr %t824, ptr %t854
  %t855 = getelementptr ptr, ptr %t837, i32 17
  store ptr %t826, ptr %t855
  %t856 = getelementptr [19 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t732, ptr %t827, ptr %t837, ptr %t856, i32 18, i32 0)
  br label %L70010
L70010:
  br label %L70020
L70020:
  br label %L41104
L41104:
  br label %do_inc94
do_inc94:
  %t857 = load i32, ptr %t47
  %t858 = add i32 %t857, 1
  store i32 %t858, ptr %t47
  %t566 = add i64 %t565, 1
  br label %do_test93
bb71:
  %t859 = load i32, ptr %t50
  %t860 = sub i32 %t859, 0
  %t861 = icmp slt i32 %t860, 0
  br i1 %t861, label %L11, label %arith_if_zero102
arith_if_zero102:
  %t862 = icmp eq i32 %t860, 0
  br i1 %t862, label %L10010, label %L11
L10010:
  %t863 = load i32, ptr %t32
  %t864 = add i32 %t863, 1
  store i32 %t864, ptr %t32
  br label %bb73
bb73:
  %t865 = load i32, ptr %t43
  %t866 = load i32, ptr %t49
  %t867 = getelementptr [19 x i8], ptr @str26, i32 0, i32 0
  %t868 = alloca i32, i32 1
  %t869 = getelementptr i32, ptr %t868, i32 0
  store i32 %t866, ptr %t869
  %t870 = alloca ptr, i32 1
  %t871 = getelementptr ptr, ptr %t870, i32 0
  store ptr %t869, ptr %t871
  %t872 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t865, ptr %t867, ptr %t870, ptr %t872, i32 1, i32 0)
  br label %L11
L11:
  br label %L41118
L41118:
  %t873 = load i32, ptr %t44
  %t874 = call i32 @col6forge_close_ex(i32 %t873, ptr null, i32 0)
  br label %L41119
L41119:
  store i32 2, ptr %t49
  br label %bb77
bb77:
  store i32 0, ptr %t50
  %t875 = load i32, ptr %t44
  %t876 = getelementptr [7 x i8], ptr @str13, i32 0, i32 0
  %t877 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  %t878 = call i32 @col6forge_open_ex(i32 %t875, ptr %t21, i32 15, ptr %t876, i32 6, ptr null, i32 0, ptr null, i32 0, ptr %t877, i32 3, i32 132, i32 1)
  br label %bb79
bb79:
  br label %do_prelude103
do_prelude103:
  store i32 1, ptr %t47
  %t879 = icmp sle i32 1, 10
  %t880 = icmp ne i32 1, 0
  br i1 %t880, label %do_trip_range106, label %do_trip_zero_step107
do_trip_zero_step107:
  %t881 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t881, i32 221, i32 7)
  %t882 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t882)
  call void @llvm.trap()
  unreachable
do_trip_range106:
  br i1 %t879, label %do_trip_calc104, label %do_trip_empty105
do_trip_calc104:
  %t883 = sub i32 10, 1
  %t884 = add i32 %t883, 1
  %t885 = sdiv i32 %t884, 1
  %t886 = sext i32 %t885 to i64
  br label %do_trip_done108
do_trip_empty105:
  br label %do_trip_done108
do_trip_done108:
  %t887 = phi i64 [ %t886, %do_trip_calc104 ], [ 0, %do_trip_empty105 ]
  br label %do_test109
do_test109:
  %t888 = phi i64 [ 0, %do_trip_done108 ], [ %t889, %do_inc110 ]
  %t890 = icmp slt i64 %t888, %t887
  br i1 %t890, label %bb80, label %bb93
bb80:
  %t891 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t891, i32 222, i32 7)
  %t892 = load i32, ptr %t44
  %t893 = load i32, ptr %t47
  %t894 = alloca ptr, i32 6
  %t895 = getelementptr ptr, ptr %t894, i32 0
  store ptr %t51, ptr %t895
  %t896 = getelementptr ptr, ptr %t894, i32 1
  store ptr %t52, ptr %t896
  %t897 = getelementptr ptr, ptr %t894, i32 2
  store ptr %t5, ptr %t897
  %t898 = getelementptr ptr, ptr %t894, i32 3
  store ptr %t10, ptr %t898
  %t899 = getelementptr ptr, ptr %t894, i32 4
  store ptr %t14, ptr %t899
  %t900 = getelementptr ptr, ptr %t894, i32 5
  store ptr %t18, ptr %t900
  %t901 = getelementptr [7 x i8], ptr @str17, i32 0, i32 0
  %t902 = alloca i32, i32 6
  %t903 = getelementptr i32, ptr %t902, i32 0
  store i32 0, ptr %t903
  %t904 = getelementptr i32, ptr %t902, i32 1
  store i32 0, ptr %t904
  %t905 = getelementptr i32, ptr %t902, i32 2
  store i32 4, ptr %t905
  %t906 = getelementptr i32, ptr %t902, i32 3
  store i32 0, ptr %t906
  %t907 = getelementptr i32, ptr %t902, i32 4
  store i32 0, ptr %t907
  %t908 = getelementptr i32, ptr %t902, i32 5
  store i32 0, ptr %t908
  call i32 @col6forge_read_direct_typed(i32 %t892, i32 %t893, ptr %t894, ptr %t901, ptr %t902, i32 6)
  call void @col6forge_clear_runtime_source_context()
  br label %bb81
bb81:
  %t909 = load i32, ptr %t47
  %t910 = load i32, ptr %t51
  %t911 = icmp ne i32 %t909, %t910
  br i1 %t911, label %if_then111, label %bb82
if_then111:
  br label %L20020
bb82:
  %t912 = load float, ptr %t52
  %t913 = load i32, ptr %t47
  %t914 = sext i32 %t913 to i64
  %t915 = sub i64 %t914, 1
  %t916 = mul i64 %t915, 1
  %t917 = add i64 0, %t916
  %t918 = getelementptr float, ptr %t2, i64 %t917
  %t919 = load float, ptr %t918
  %t920 = fcmp olt float %t912, %t919
  %t921 = load float, ptr %t52
  %t922 = load i32, ptr %t47
  %t923 = sext i32 %t922 to i64
  %t924 = sub i64 %t923, 1
  %t925 = mul i64 %t924, 1
  %t926 = add i64 0, %t925
  %t927 = getelementptr float, ptr %t2, i64 %t926
  %t928 = load float, ptr %t927
  %t929 = fcmp ogt float %t921, %t928
  %t930 = or i1 %t920, %t929
  br i1 %t930, label %if_then112, label %bb83
if_then112:
  br label %L20020
bb83:
  %t931 = load i32, ptr %t47
  %t932 = sext i32 %t931 to i64
  %t933 = sub i64 %t932, 1
  %t934 = mul i64 %t933, 1
  %t935 = add i64 0, %t934
  %t936 = mul i64 %t935, 4
  %t937 = getelementptr i8, ptr %t7, i64 %t936
  %t938 = call i32 @col6forge_char_compare(ptr %t5, i32 4, ptr %t937, i32 4)
  %t939 = icmp ne i32 %t938, 0
  br i1 %t939, label %if_then113, label %bb84
if_then113:
  br label %L20020
bb84:
  %t940 = load i32, ptr %t10
  %t941 = trunc i32 %t940 to i1
  %t942 = load i32, ptr %t47
  %t943 = sext i32 %t942 to i64
  %t944 = sub i64 %t943, 1
  %t945 = mul i64 %t944, 1
  %t946 = add i64 0, %t945
  %t947 = getelementptr i32, ptr %t11, i64 %t946
  %t948 = load i32, ptr %t947
  %t949 = trunc i32 %t948 to i1
  %t950 = xor i1 %t949, true
  %t951 = and i1 %t941, %t950
  %t952 = load i32, ptr %t10
  %t953 = trunc i32 %t952 to i1
  %t954 = xor i1 %t953, true
  %t955 = load i32, ptr %t47
  %t956 = sext i32 %t955 to i64
  %t957 = sub i64 %t956, 1
  %t958 = mul i64 %t957, 1
  %t959 = add i64 0, %t958
  %t960 = getelementptr i32, ptr %t11, i64 %t959
  %t961 = load i32, ptr %t960
  %t962 = trunc i32 %t961 to i1
  %t963 = and i1 %t954, %t962
  %t964 = or i1 %t951, %t963
  br i1 %t964, label %if_then114, label %bb85
if_then114:
  br label %L20020
bb85:
  %t965 = load double, ptr %t14
  %t966 = load i32, ptr %t47
  %t967 = sext i32 %t966 to i64
  %t968 = sub i64 %t967, 1
  %t969 = mul i64 %t968, 1
  %t970 = add i64 0, %t969
  %t971 = getelementptr double, ptr %t15, i64 %t970
  %t972 = load double, ptr %t971
  %t973 = fcmp olt double %t965, %t972
  %t974 = load double, ptr %t14
  %t975 = load i32, ptr %t47
  %t976 = sext i32 %t975 to i64
  %t977 = sub i64 %t976, 1
  %t978 = mul i64 %t977, 1
  %t979 = add i64 0, %t978
  %t980 = getelementptr double, ptr %t15, i64 %t979
  %t981 = load double, ptr %t980
  %t982 = fcmp ogt double %t974, %t981
  %t983 = or i1 %t973, %t982
  br i1 %t983, label %if_then115, label %bb86
if_then115:
  br label %L20020
bb86:
  %t984 = load {float, float}, ptr %t18
  %t985 = extractvalue {float, float} %t984, 0
  %t986 = load i32, ptr %t47
  %t987 = sext i32 %t986 to i64
  %t988 = sub i64 %t987, 1
  %t989 = mul i64 %t988, 1
  %t990 = add i64 0, %t989
  %t991 = getelementptr {float, float}, ptr %t19, i64 %t990
  %t992 = load {float, float}, ptr %t991
  %t993 = extractvalue {float, float} %t992, 0
  %t994 = fcmp olt float %t985, %t993
  %t995 = load {float, float}, ptr %t18
  %t996 = extractvalue {float, float} %t995, 0
  %t997 = load i32, ptr %t47
  %t998 = sext i32 %t997 to i64
  %t999 = sub i64 %t998, 1
  %t1000 = mul i64 %t999, 1
  %t1001 = add i64 0, %t1000
  %t1002 = getelementptr {float, float}, ptr %t19, i64 %t1001
  %t1003 = load {float, float}, ptr %t1002
  %t1004 = extractvalue {float, float} %t1003, 0
  %t1005 = fcmp ogt float %t996, %t1004
  %t1006 = or i1 %t994, %t1005
  %t1007 = load {float, float}, ptr %t18
  %t1008 = extractvalue {float, float} %t1007, 1
  %t1009 = load i32, ptr %t47
  %t1010 = sext i32 %t1009 to i64
  %t1011 = sub i64 %t1010, 1
  %t1012 = mul i64 %t1011, 1
  %t1013 = add i64 0, %t1012
  %t1014 = getelementptr {float, float}, ptr %t19, i64 %t1013
  %t1015 = load {float, float}, ptr %t1014
  %t1016 = extractvalue {float, float} %t1015, 1
  %t1017 = fcmp olt float %t1008, %t1016
  %t1018 = or i1 %t1006, %t1017
  %t1019 = load {float, float}, ptr %t18
  %t1020 = extractvalue {float, float} %t1019, 1
  %t1021 = load i32, ptr %t47
  %t1022 = sext i32 %t1021 to i64
  %t1023 = sub i64 %t1022, 1
  %t1024 = mul i64 %t1023, 1
  %t1025 = add i64 0, %t1024
  %t1026 = getelementptr {float, float}, ptr %t19, i64 %t1025
  %t1027 = load {float, float}, ptr %t1026
  %t1028 = extractvalue {float, float} %t1027, 1
  %t1029 = fcmp ogt float %t1020, %t1028
  %t1030 = or i1 %t1018, %t1029
  br i1 %t1030, label %if_then116, label %bb87
if_then116:
  br label %L20020
bb87:
  br label %L41120
L20020:
  %t1031 = load i32, ptr %t50
  %t1032 = add i32 %t1031, 1
  store i32 %t1032, ptr %t50
  br label %bb89
bb89:
  %t1033 = load i32, ptr %t50
  %t1034 = icmp sle i32 %t1033, 1
  br i1 %t1034, label %if_then117, label %bb90
if_then117:
  %t1035 = load i32, ptr %t33
  %t1036 = add i32 %t1035, 1
  store i32 %t1036, ptr %t33
  br label %bb90
bb90:
  %t1037 = load i32, ptr %t43
  %t1038 = load i32, ptr %t49
  %t1039 = load i32, ptr %t49
  %t1040 = load i32, ptr %t47
  %t1041 = getelementptr [28 x i8], ptr @str22, i32 0, i32 0
  %t1042 = alloca i32, i32 2
  %t1043 = getelementptr i32, ptr %t1042, i32 0
  store i32 %t1039, ptr %t1043
  %t1044 = getelementptr i32, ptr %t1042, i32 1
  store i32 %t1040, ptr %t1044
  %t1045 = alloca ptr, i32 2
  %t1046 = getelementptr ptr, ptr %t1045, i32 0
  store ptr %t1043, ptr %t1046
  %t1047 = getelementptr ptr, ptr %t1045, i32 1
  store ptr %t1044, ptr %t1047
  %t1048 = getelementptr [3 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1037, ptr %t1041, ptr %t1045, ptr %t1048, i32 2, i32 0)
  br label %bb91
bb91:
  %t1049 = load i32, ptr %t43
  %t1050 = load i32, ptr %t51
  %t1051 = load float, ptr %t52
  %t1052 = load i32, ptr %t10
  %t1053 = trunc i32 %t1052 to i1
  %t1054 = load double, ptr %t14
  %t1055 = load {float, float}, ptr %t18
  %t1056 = extractvalue {float, float} %t1055, 0
  %t1057 = extractvalue {float, float} %t1055, 1
  %t1058 = load i32, ptr %t47
  %t1059 = load i32, ptr %t47
  %t1060 = sext i32 %t1059 to i64
  %t1061 = sub i64 %t1060, 1
  %t1062 = mul i64 %t1061, 1
  %t1063 = add i64 0, %t1062
  %t1064 = getelementptr float, ptr %t2, i64 %t1063
  %t1065 = load i32, ptr %t47
  %t1066 = sext i32 %t1065 to i64
  %t1067 = sub i64 %t1066, 1
  %t1068 = mul i64 %t1067, 1
  %t1069 = add i64 0, %t1068
  %t1070 = getelementptr float, ptr %t2, i64 %t1069
  %t1071 = load float, ptr %t1070
  %t1072 = load i32, ptr %t47
  %t1073 = sext i32 %t1072 to i64
  %t1074 = sub i64 %t1073, 1
  %t1075 = mul i64 %t1074, 1
  %t1076 = add i64 0, %t1075
  %t1077 = mul i64 %t1076, 4
  %t1078 = getelementptr i8, ptr %t7, i64 %t1077
  %t1079 = load i32, ptr %t47
  %t1080 = sext i32 %t1079 to i64
  %t1081 = sub i64 %t1080, 1
  %t1082 = mul i64 %t1081, 1
  %t1083 = add i64 0, %t1082
  %t1084 = mul i64 %t1083, 4
  %t1085 = getelementptr i8, ptr %t7, i64 %t1084
  %t1086 = load i32, ptr %t47
  %t1087 = sext i32 %t1086 to i64
  %t1088 = sub i64 %t1087, 1
  %t1089 = mul i64 %t1088, 1
  %t1090 = add i64 0, %t1089
  %t1091 = getelementptr i32, ptr %t11, i64 %t1090
  %t1092 = load i32, ptr %t47
  %t1093 = sext i32 %t1092 to i64
  %t1094 = sub i64 %t1093, 1
  %t1095 = mul i64 %t1094, 1
  %t1096 = add i64 0, %t1095
  %t1097 = getelementptr i32, ptr %t11, i64 %t1096
  %t1098 = load i32, ptr %t1097
  %t1099 = trunc i32 %t1098 to i1
  %t1100 = load i32, ptr %t47
  %t1101 = sext i32 %t1100 to i64
  %t1102 = sub i64 %t1101, 1
  %t1103 = mul i64 %t1102, 1
  %t1104 = add i64 0, %t1103
  %t1105 = getelementptr double, ptr %t15, i64 %t1104
  %t1106 = load i32, ptr %t47
  %t1107 = sext i32 %t1106 to i64
  %t1108 = sub i64 %t1107, 1
  %t1109 = mul i64 %t1108, 1
  %t1110 = add i64 0, %t1109
  %t1111 = getelementptr double, ptr %t15, i64 %t1110
  %t1112 = load double, ptr %t1111
  %t1113 = load i32, ptr %t47
  %t1114 = sext i32 %t1113 to i64
  %t1115 = sub i64 %t1114, 1
  %t1116 = mul i64 %t1115, 1
  %t1117 = add i64 0, %t1116
  %t1118 = getelementptr {float, float}, ptr %t19, i64 %t1117
  %t1119 = load i32, ptr %t47
  %t1120 = sext i32 %t1119 to i64
  %t1121 = sub i64 %t1120, 1
  %t1122 = mul i64 %t1121, 1
  %t1123 = add i64 0, %t1122
  %t1124 = getelementptr {float, float}, ptr %t19, i64 %t1123
  %t1125 = load {float, float}, ptr %t1124
  %t1126 = extractvalue {float, float} %t1125, 0
  %t1127 = extractvalue {float, float} %t1125, 1
  %t1128 = fpext float %t1051 to double
  %t1129 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1128)
  %t1130 = select i1 %t1053, i32 84, i32 70
  %t1131 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t1054)
  %t1132 = fpext float %t1056 to double
  %t1133 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1132)
  %t1134 = fpext float %t1057 to double
  %t1135 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1134)
  %t1136 = fpext float %t1071 to double
  %t1137 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1136)
  %t1138 = select i1 %t1099, i32 84, i32 70
  %t1139 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t1112)
  %t1140 = fpext float %t1126 to double
  %t1141 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1140)
  %t1142 = fpext float %t1127 to double
  %t1143 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1142)
  %t1144 = getelementptr [113 x i8], ptr @str24, i32 0, i32 0
  %t1145 = alloca i32, i32 8
  %t1146 = getelementptr i32, ptr %t1145, i32 0
  store i32 %t1050, ptr %t1146
  %t1147 = getelementptr i32, ptr %t1145, i32 1
  store i32 4, ptr %t1147
  %t1148 = getelementptr i32, ptr %t1145, i32 2
  store i32 4, ptr %t1148
  %t1149 = getelementptr i32, ptr %t1145, i32 3
  store i32 %t1130, ptr %t1149
  %t1150 = getelementptr i32, ptr %t1145, i32 4
  store i32 %t1058, ptr %t1150
  %t1151 = getelementptr i32, ptr %t1145, i32 5
  store i32 4, ptr %t1151
  %t1152 = getelementptr i32, ptr %t1145, i32 6
  store i32 4, ptr %t1152
  %t1153 = getelementptr i32, ptr %t1145, i32 7
  store i32 %t1138, ptr %t1153
  %t1154 = alloca ptr, i32 18
  %t1155 = getelementptr ptr, ptr %t1154, i32 0
  store ptr %t1146, ptr %t1155
  %t1156 = getelementptr ptr, ptr %t1154, i32 1
  store ptr %t1129, ptr %t1156
  %t1157 = getelementptr ptr, ptr %t1154, i32 2
  store ptr %t1147, ptr %t1157
  %t1158 = getelementptr ptr, ptr %t1154, i32 3
  store ptr %t1148, ptr %t1158
  %t1159 = getelementptr ptr, ptr %t1154, i32 4
  store ptr %t5, ptr %t1159
  %t1160 = getelementptr ptr, ptr %t1154, i32 5
  store ptr %t1149, ptr %t1160
  %t1161 = getelementptr ptr, ptr %t1154, i32 6
  store ptr %t1131, ptr %t1161
  %t1162 = getelementptr ptr, ptr %t1154, i32 7
  store ptr %t1133, ptr %t1162
  %t1163 = getelementptr ptr, ptr %t1154, i32 8
  store ptr %t1135, ptr %t1163
  %t1164 = getelementptr ptr, ptr %t1154, i32 9
  store ptr %t1150, ptr %t1164
  %t1165 = getelementptr ptr, ptr %t1154, i32 10
  store ptr %t1137, ptr %t1165
  %t1166 = getelementptr ptr, ptr %t1154, i32 11
  store ptr %t1151, ptr %t1166
  %t1167 = getelementptr ptr, ptr %t1154, i32 12
  store ptr %t1152, ptr %t1167
  %t1168 = getelementptr ptr, ptr %t1154, i32 13
  store ptr %t1085, ptr %t1168
  %t1169 = getelementptr ptr, ptr %t1154, i32 14
  store ptr %t1153, ptr %t1169
  %t1170 = getelementptr ptr, ptr %t1154, i32 15
  store ptr %t1139, ptr %t1170
  %t1171 = getelementptr ptr, ptr %t1154, i32 16
  store ptr %t1141, ptr %t1171
  %t1172 = getelementptr ptr, ptr %t1154, i32 17
  store ptr %t1143, ptr %t1172
  %t1173 = getelementptr [19 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1049, ptr %t1144, ptr %t1154, ptr %t1173, i32 18, i32 0)
  br label %L41120
L41120:
  br label %do_inc110
do_inc110:
  %t1174 = load i32, ptr %t47
  %t1175 = add i32 %t1174, 1
  store i32 %t1175, ptr %t47
  %t889 = add i64 %t888, 1
  br label %do_test109
bb93:
  %t1176 = load i32, ptr %t50
  %t1177 = sub i32 %t1176, 0
  %t1178 = icmp slt i32 %t1177, 0
  br i1 %t1178, label %L21, label %arith_if_zero118
arith_if_zero118:
  %t1179 = icmp eq i32 %t1177, 0
  br i1 %t1179, label %L10020, label %L21
L10020:
  %t1180 = load i32, ptr %t32
  %t1181 = add i32 %t1180, 1
  store i32 %t1181, ptr %t32
  br label %bb95
bb95:
  %t1182 = load i32, ptr %t43
  %t1183 = load i32, ptr %t49
  %t1184 = getelementptr [19 x i8], ptr @str26, i32 0, i32 0
  %t1185 = alloca i32, i32 1
  %t1186 = getelementptr i32, ptr %t1185, i32 0
  store i32 %t1183, ptr %t1186
  %t1187 = alloca ptr, i32 1
  %t1188 = getelementptr ptr, ptr %t1187, i32 0
  store ptr %t1186, ptr %t1188
  %t1189 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1182, ptr %t1184, ptr %t1187, ptr %t1189, i32 1, i32 0)
  br label %L21
L21:
  br label %L41121
L41121:
  %t1190 = load i32, ptr %t44
  %t1191 = call i32 @col6forge_close_ex(i32 %t1190, ptr null, i32 0)
  br label %bb98
bb98:
  store i32 3, ptr %t49
  store i32 0, ptr %t50
  %t1192 = load i32, ptr %t44
  %t1193 = getelementptr [7 x i8], ptr @str13, i32 0, i32 0
  %t1194 = getelementptr [4 x i8], ptr @str21, i32 0, i32 0
  %t1195 = call i32 @col6forge_open_ex(i32 %t1192, ptr %t21, i32 15, ptr %t1193, i32 6, ptr null, i32 0, ptr null, i32 0, ptr %t1194, i32 3, i32 132, i32 1)
  br label %bb101
bb101:
  br label %do_prelude119
do_prelude119:
  store i32 1, ptr %t47
  %t1196 = icmp sle i32 1, 10
  %t1197 = icmp ne i32 1, 0
  br i1 %t1197, label %do_trip_range122, label %do_trip_zero_step123
do_trip_zero_step123:
  %t1198 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1198, i32 253, i32 7)
  %t1199 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1199)
  call void @llvm.trap()
  unreachable
do_trip_range122:
  br i1 %t1196, label %do_trip_calc120, label %do_trip_empty121
do_trip_calc120:
  %t1200 = sub i32 10, 1
  %t1201 = add i32 %t1200, 1
  %t1202 = sdiv i32 %t1201, 1
  %t1203 = sext i32 %t1202 to i64
  br label %do_trip_done124
do_trip_empty121:
  br label %do_trip_done124
do_trip_done124:
  %t1204 = phi i64 [ %t1203, %do_trip_calc120 ], [ 0, %do_trip_empty121 ]
  br label %do_test125
do_test125:
  %t1205 = phi i64 [ 0, %do_trip_done124 ], [ %t1206, %do_inc126 ]
  %t1207 = icmp slt i64 %t1205, %t1204
  br i1 %t1207, label %bb102, label %bb116
bb102:
  %t1208 = load i32, ptr %t47
  %t1209 = sext i32 %t1208 to i64
  %t1210 = sub i64 %t1209, 1
  %t1211 = mul i64 %t1210, 1
  %t1212 = add i64 0, %t1211
  %t1213 = getelementptr i32, ptr %t0, i64 %t1212
  %t1214 = load i32, ptr %t1213
  store i32 %t1214, ptr %t53
  %t1215 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1215, i32 255, i32 7)
  %t1216 = load i32, ptr %t44
  %t1217 = load i32, ptr %t53
  %t1218 = alloca ptr, i32 6
  %t1219 = getelementptr ptr, ptr %t1218, i32 0
  store ptr %t51, ptr %t1219
  %t1220 = getelementptr ptr, ptr %t1218, i32 1
  store ptr %t52, ptr %t1220
  %t1221 = getelementptr ptr, ptr %t1218, i32 2
  store ptr %t5, ptr %t1221
  %t1222 = getelementptr ptr, ptr %t1218, i32 3
  store ptr %t10, ptr %t1222
  %t1223 = getelementptr ptr, ptr %t1218, i32 4
  store ptr %t14, ptr %t1223
  %t1224 = getelementptr ptr, ptr %t1218, i32 5
  store ptr %t18, ptr %t1224
  %t1225 = getelementptr [7 x i8], ptr @str17, i32 0, i32 0
  %t1226 = alloca i32, i32 6
  %t1227 = getelementptr i32, ptr %t1226, i32 0
  store i32 0, ptr %t1227
  %t1228 = getelementptr i32, ptr %t1226, i32 1
  store i32 0, ptr %t1228
  %t1229 = getelementptr i32, ptr %t1226, i32 2
  store i32 4, ptr %t1229
  %t1230 = getelementptr i32, ptr %t1226, i32 3
  store i32 0, ptr %t1230
  %t1231 = getelementptr i32, ptr %t1226, i32 4
  store i32 0, ptr %t1231
  %t1232 = getelementptr i32, ptr %t1226, i32 5
  store i32 0, ptr %t1232
  call i32 @col6forge_read_direct_typed(i32 %t1216, i32 %t1217, ptr %t1218, ptr %t1225, ptr %t1226, i32 6)
  call void @col6forge_clear_runtime_source_context()
  br label %bb104
bb104:
  %t1233 = load i32, ptr %t51
  %t1234 = load i32, ptr %t53
  %t1235 = icmp ne i32 %t1233, %t1234
  br i1 %t1235, label %if_then127, label %bb105
if_then127:
  br label %L20030
bb105:
  %t1236 = load float, ptr %t52
  %t1237 = load i32, ptr %t53
  %t1238 = sext i32 %t1237 to i64
  %t1239 = sub i64 %t1238, 1
  %t1240 = mul i64 %t1239, 1
  %t1241 = add i64 0, %t1240
  %t1242 = getelementptr float, ptr %t2, i64 %t1241
  %t1243 = load float, ptr %t1242
  %t1244 = fcmp olt float %t1236, %t1243
  %t1245 = load float, ptr %t52
  %t1246 = load i32, ptr %t53
  %t1247 = sext i32 %t1246 to i64
  %t1248 = sub i64 %t1247, 1
  %t1249 = mul i64 %t1248, 1
  %t1250 = add i64 0, %t1249
  %t1251 = getelementptr float, ptr %t2, i64 %t1250
  %t1252 = load float, ptr %t1251
  %t1253 = fcmp ogt float %t1245, %t1252
  %t1254 = or i1 %t1244, %t1253
  br i1 %t1254, label %if_then128, label %bb106
if_then128:
  br label %L20030
bb106:
  %t1255 = load i32, ptr %t53
  %t1256 = sext i32 %t1255 to i64
  %t1257 = sub i64 %t1256, 1
  %t1258 = mul i64 %t1257, 1
  %t1259 = add i64 0, %t1258
  %t1260 = mul i64 %t1259, 4
  %t1261 = getelementptr i8, ptr %t7, i64 %t1260
  %t1262 = call i32 @col6forge_char_compare(ptr %t5, i32 4, ptr %t1261, i32 4)
  %t1263 = icmp ne i32 %t1262, 0
  br i1 %t1263, label %if_then129, label %bb107
if_then129:
  br label %L20030
bb107:
  %t1264 = load i32, ptr %t10
  %t1265 = trunc i32 %t1264 to i1
  %t1266 = load i32, ptr %t53
  %t1267 = sext i32 %t1266 to i64
  %t1268 = sub i64 %t1267, 1
  %t1269 = mul i64 %t1268, 1
  %t1270 = add i64 0, %t1269
  %t1271 = getelementptr i32, ptr %t11, i64 %t1270
  %t1272 = load i32, ptr %t1271
  %t1273 = trunc i32 %t1272 to i1
  %t1274 = xor i1 %t1273, true
  %t1275 = and i1 %t1265, %t1274
  %t1276 = load i32, ptr %t10
  %t1277 = trunc i32 %t1276 to i1
  %t1278 = xor i1 %t1277, true
  %t1279 = load i32, ptr %t53
  %t1280 = sext i32 %t1279 to i64
  %t1281 = sub i64 %t1280, 1
  %t1282 = mul i64 %t1281, 1
  %t1283 = add i64 0, %t1282
  %t1284 = getelementptr i32, ptr %t11, i64 %t1283
  %t1285 = load i32, ptr %t1284
  %t1286 = trunc i32 %t1285 to i1
  %t1287 = and i1 %t1278, %t1286
  %t1288 = or i1 %t1275, %t1287
  br i1 %t1288, label %if_then130, label %bb108
if_then130:
  br label %L20030
bb108:
  %t1289 = load double, ptr %t14
  %t1290 = load i32, ptr %t53
  %t1291 = sext i32 %t1290 to i64
  %t1292 = sub i64 %t1291, 1
  %t1293 = mul i64 %t1292, 1
  %t1294 = add i64 0, %t1293
  %t1295 = getelementptr double, ptr %t15, i64 %t1294
  %t1296 = load double, ptr %t1295
  %t1297 = fcmp olt double %t1289, %t1296
  %t1298 = load double, ptr %t14
  %t1299 = load i32, ptr %t53
  %t1300 = sext i32 %t1299 to i64
  %t1301 = sub i64 %t1300, 1
  %t1302 = mul i64 %t1301, 1
  %t1303 = add i64 0, %t1302
  %t1304 = getelementptr double, ptr %t15, i64 %t1303
  %t1305 = load double, ptr %t1304
  %t1306 = fcmp ogt double %t1298, %t1305
  %t1307 = or i1 %t1297, %t1306
  br i1 %t1307, label %if_then131, label %bb109
if_then131:
  br label %L20030
bb109:
  %t1308 = load {float, float}, ptr %t18
  %t1309 = extractvalue {float, float} %t1308, 0
  %t1310 = load i32, ptr %t53
  %t1311 = sext i32 %t1310 to i64
  %t1312 = sub i64 %t1311, 1
  %t1313 = mul i64 %t1312, 1
  %t1314 = add i64 0, %t1313
  %t1315 = getelementptr {float, float}, ptr %t19, i64 %t1314
  %t1316 = load {float, float}, ptr %t1315
  %t1317 = extractvalue {float, float} %t1316, 0
  %t1318 = fcmp olt float %t1309, %t1317
  %t1319 = load {float, float}, ptr %t18
  %t1320 = extractvalue {float, float} %t1319, 0
  %t1321 = load i32, ptr %t53
  %t1322 = sext i32 %t1321 to i64
  %t1323 = sub i64 %t1322, 1
  %t1324 = mul i64 %t1323, 1
  %t1325 = add i64 0, %t1324
  %t1326 = getelementptr {float, float}, ptr %t19, i64 %t1325
  %t1327 = load {float, float}, ptr %t1326
  %t1328 = extractvalue {float, float} %t1327, 0
  %t1329 = fcmp ogt float %t1320, %t1328
  %t1330 = or i1 %t1318, %t1329
  %t1331 = load {float, float}, ptr %t18
  %t1332 = extractvalue {float, float} %t1331, 1
  %t1333 = load i32, ptr %t53
  %t1334 = sext i32 %t1333 to i64
  %t1335 = sub i64 %t1334, 1
  %t1336 = mul i64 %t1335, 1
  %t1337 = add i64 0, %t1336
  %t1338 = getelementptr {float, float}, ptr %t19, i64 %t1337
  %t1339 = load {float, float}, ptr %t1338
  %t1340 = extractvalue {float, float} %t1339, 1
  %t1341 = fcmp olt float %t1332, %t1340
  %t1342 = or i1 %t1330, %t1341
  %t1343 = load {float, float}, ptr %t18
  %t1344 = extractvalue {float, float} %t1343, 1
  %t1345 = load i32, ptr %t53
  %t1346 = sext i32 %t1345 to i64
  %t1347 = sub i64 %t1346, 1
  %t1348 = mul i64 %t1347, 1
  %t1349 = add i64 0, %t1348
  %t1350 = getelementptr {float, float}, ptr %t19, i64 %t1349
  %t1351 = load {float, float}, ptr %t1350
  %t1352 = extractvalue {float, float} %t1351, 1
  %t1353 = fcmp ogt float %t1344, %t1352
  %t1354 = or i1 %t1342, %t1353
  br i1 %t1354, label %if_then132, label %bb110
if_then132:
  br label %L20030
bb110:
  br label %L41122
L20030:
  %t1355 = load i32, ptr %t50
  %t1356 = add i32 %t1355, 1
  store i32 %t1356, ptr %t50
  br label %bb112
bb112:
  %t1357 = load i32, ptr %t50
  %t1358 = icmp sle i32 %t1357, 1
  br i1 %t1358, label %if_then133, label %bb113
if_then133:
  %t1359 = load i32, ptr %t33
  %t1360 = add i32 %t1359, 1
  store i32 %t1360, ptr %t33
  br label %bb113
bb113:
  %t1361 = load i32, ptr %t43
  %t1362 = load i32, ptr %t49
  %t1363 = load i32, ptr %t49
  %t1364 = load i32, ptr %t53
  %t1365 = getelementptr [28 x i8], ptr @str22, i32 0, i32 0
  %t1366 = alloca i32, i32 2
  %t1367 = getelementptr i32, ptr %t1366, i32 0
  store i32 %t1363, ptr %t1367
  %t1368 = getelementptr i32, ptr %t1366, i32 1
  store i32 %t1364, ptr %t1368
  %t1369 = alloca ptr, i32 2
  %t1370 = getelementptr ptr, ptr %t1369, i32 0
  store ptr %t1367, ptr %t1370
  %t1371 = getelementptr ptr, ptr %t1369, i32 1
  store ptr %t1368, ptr %t1371
  %t1372 = getelementptr [3 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1361, ptr %t1365, ptr %t1369, ptr %t1372, i32 2, i32 0)
  br label %bb114
bb114:
  %t1373 = load i32, ptr %t43
  %t1374 = load i32, ptr %t51
  %t1375 = load float, ptr %t52
  %t1376 = load i32, ptr %t10
  %t1377 = trunc i32 %t1376 to i1
  %t1378 = load double, ptr %t14
  %t1379 = load {float, float}, ptr %t18
  %t1380 = extractvalue {float, float} %t1379, 0
  %t1381 = extractvalue {float, float} %t1379, 1
  %t1382 = load i32, ptr %t53
  %t1383 = load i32, ptr %t53
  %t1384 = sext i32 %t1383 to i64
  %t1385 = sub i64 %t1384, 1
  %t1386 = mul i64 %t1385, 1
  %t1387 = add i64 0, %t1386
  %t1388 = getelementptr float, ptr %t2, i64 %t1387
  %t1389 = load i32, ptr %t53
  %t1390 = sext i32 %t1389 to i64
  %t1391 = sub i64 %t1390, 1
  %t1392 = mul i64 %t1391, 1
  %t1393 = add i64 0, %t1392
  %t1394 = getelementptr float, ptr %t2, i64 %t1393
  %t1395 = load float, ptr %t1394
  %t1396 = load i32, ptr %t53
  %t1397 = sext i32 %t1396 to i64
  %t1398 = sub i64 %t1397, 1
  %t1399 = mul i64 %t1398, 1
  %t1400 = add i64 0, %t1399
  %t1401 = mul i64 %t1400, 4
  %t1402 = getelementptr i8, ptr %t7, i64 %t1401
  %t1403 = load i32, ptr %t53
  %t1404 = sext i32 %t1403 to i64
  %t1405 = sub i64 %t1404, 1
  %t1406 = mul i64 %t1405, 1
  %t1407 = add i64 0, %t1406
  %t1408 = mul i64 %t1407, 4
  %t1409 = getelementptr i8, ptr %t7, i64 %t1408
  %t1410 = load i32, ptr %t53
  %t1411 = sext i32 %t1410 to i64
  %t1412 = sub i64 %t1411, 1
  %t1413 = mul i64 %t1412, 1
  %t1414 = add i64 0, %t1413
  %t1415 = getelementptr i32, ptr %t11, i64 %t1414
  %t1416 = load i32, ptr %t53
  %t1417 = sext i32 %t1416 to i64
  %t1418 = sub i64 %t1417, 1
  %t1419 = mul i64 %t1418, 1
  %t1420 = add i64 0, %t1419
  %t1421 = getelementptr i32, ptr %t11, i64 %t1420
  %t1422 = load i32, ptr %t1421
  %t1423 = trunc i32 %t1422 to i1
  %t1424 = load i32, ptr %t53
  %t1425 = sext i32 %t1424 to i64
  %t1426 = sub i64 %t1425, 1
  %t1427 = mul i64 %t1426, 1
  %t1428 = add i64 0, %t1427
  %t1429 = getelementptr double, ptr %t15, i64 %t1428
  %t1430 = load i32, ptr %t53
  %t1431 = sext i32 %t1430 to i64
  %t1432 = sub i64 %t1431, 1
  %t1433 = mul i64 %t1432, 1
  %t1434 = add i64 0, %t1433
  %t1435 = getelementptr double, ptr %t15, i64 %t1434
  %t1436 = load double, ptr %t1435
  %t1437 = load i32, ptr %t53
  %t1438 = sext i32 %t1437 to i64
  %t1439 = sub i64 %t1438, 1
  %t1440 = mul i64 %t1439, 1
  %t1441 = add i64 0, %t1440
  %t1442 = getelementptr {float, float}, ptr %t19, i64 %t1441
  %t1443 = load i32, ptr %t53
  %t1444 = sext i32 %t1443 to i64
  %t1445 = sub i64 %t1444, 1
  %t1446 = mul i64 %t1445, 1
  %t1447 = add i64 0, %t1446
  %t1448 = getelementptr {float, float}, ptr %t19, i64 %t1447
  %t1449 = load {float, float}, ptr %t1448
  %t1450 = extractvalue {float, float} %t1449, 0
  %t1451 = extractvalue {float, float} %t1449, 1
  %t1452 = fpext float %t1375 to double
  %t1453 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1452)
  %t1454 = select i1 %t1377, i32 84, i32 70
  %t1455 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t1378)
  %t1456 = fpext float %t1380 to double
  %t1457 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1456)
  %t1458 = fpext float %t1381 to double
  %t1459 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1458)
  %t1460 = fpext float %t1395 to double
  %t1461 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1460)
  %t1462 = select i1 %t1423, i32 84, i32 70
  %t1463 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t1436)
  %t1464 = fpext float %t1450 to double
  %t1465 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1464)
  %t1466 = fpext float %t1451 to double
  %t1467 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1466)
  %t1468 = getelementptr [113 x i8], ptr @str24, i32 0, i32 0
  %t1469 = alloca i32, i32 8
  %t1470 = getelementptr i32, ptr %t1469, i32 0
  store i32 %t1374, ptr %t1470
  %t1471 = getelementptr i32, ptr %t1469, i32 1
  store i32 4, ptr %t1471
  %t1472 = getelementptr i32, ptr %t1469, i32 2
  store i32 4, ptr %t1472
  %t1473 = getelementptr i32, ptr %t1469, i32 3
  store i32 %t1454, ptr %t1473
  %t1474 = getelementptr i32, ptr %t1469, i32 4
  store i32 %t1382, ptr %t1474
  %t1475 = getelementptr i32, ptr %t1469, i32 5
  store i32 4, ptr %t1475
  %t1476 = getelementptr i32, ptr %t1469, i32 6
  store i32 4, ptr %t1476
  %t1477 = getelementptr i32, ptr %t1469, i32 7
  store i32 %t1462, ptr %t1477
  %t1478 = alloca ptr, i32 18
  %t1479 = getelementptr ptr, ptr %t1478, i32 0
  store ptr %t1470, ptr %t1479
  %t1480 = getelementptr ptr, ptr %t1478, i32 1
  store ptr %t1453, ptr %t1480
  %t1481 = getelementptr ptr, ptr %t1478, i32 2
  store ptr %t1471, ptr %t1481
  %t1482 = getelementptr ptr, ptr %t1478, i32 3
  store ptr %t1472, ptr %t1482
  %t1483 = getelementptr ptr, ptr %t1478, i32 4
  store ptr %t5, ptr %t1483
  %t1484 = getelementptr ptr, ptr %t1478, i32 5
  store ptr %t1473, ptr %t1484
  %t1485 = getelementptr ptr, ptr %t1478, i32 6
  store ptr %t1455, ptr %t1485
  %t1486 = getelementptr ptr, ptr %t1478, i32 7
  store ptr %t1457, ptr %t1486
  %t1487 = getelementptr ptr, ptr %t1478, i32 8
  store ptr %t1459, ptr %t1487
  %t1488 = getelementptr ptr, ptr %t1478, i32 9
  store ptr %t1474, ptr %t1488
  %t1489 = getelementptr ptr, ptr %t1478, i32 10
  store ptr %t1461, ptr %t1489
  %t1490 = getelementptr ptr, ptr %t1478, i32 11
  store ptr %t1475, ptr %t1490
  %t1491 = getelementptr ptr, ptr %t1478, i32 12
  store ptr %t1476, ptr %t1491
  %t1492 = getelementptr ptr, ptr %t1478, i32 13
  store ptr %t1409, ptr %t1492
  %t1493 = getelementptr ptr, ptr %t1478, i32 14
  store ptr %t1477, ptr %t1493
  %t1494 = getelementptr ptr, ptr %t1478, i32 15
  store ptr %t1463, ptr %t1494
  %t1495 = getelementptr ptr, ptr %t1478, i32 16
  store ptr %t1465, ptr %t1495
  %t1496 = getelementptr ptr, ptr %t1478, i32 17
  store ptr %t1467, ptr %t1496
  %t1497 = getelementptr [19 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1373, ptr %t1468, ptr %t1478, ptr %t1497, i32 18, i32 0)
  br label %L41122
L41122:
  br label %do_inc126
do_inc126:
  %t1498 = load i32, ptr %t47
  %t1499 = add i32 %t1498, 1
  store i32 %t1499, ptr %t47
  %t1206 = add i64 %t1205, 1
  br label %do_test125
bb116:
  %t1500 = load i32, ptr %t50
  %t1501 = sub i32 %t1500, 0
  %t1502 = icmp slt i32 %t1501, 0
  br i1 %t1502, label %L31, label %arith_if_zero134
arith_if_zero134:
  %t1503 = icmp eq i32 %t1501, 0
  br i1 %t1503, label %L10030, label %L31
L10030:
  %t1504 = load i32, ptr %t32
  %t1505 = add i32 %t1504, 1
  store i32 %t1505, ptr %t32
  br label %bb118
bb118:
  %t1506 = load i32, ptr %t43
  %t1507 = load i32, ptr %t49
  %t1508 = getelementptr [19 x i8], ptr @str26, i32 0, i32 0
  %t1509 = alloca i32, i32 1
  %t1510 = getelementptr i32, ptr %t1509, i32 0
  store i32 %t1507, ptr %t1510
  %t1511 = alloca ptr, i32 1
  %t1512 = getelementptr ptr, ptr %t1511, i32 0
  store ptr %t1510, ptr %t1512
  %t1513 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1506, ptr %t1508, ptr %t1511, ptr %t1513, i32 1, i32 0)
  br label %L31
L31:
  br label %L41123
L41123:
  %t1514 = load i32, ptr %t45
  %t1515 = getelementptr [7 x i8], ptr @str13, i32 0, i32 0
  %t1516 = getelementptr [8 x i8], ptr @str27, i32 0, i32 0
  %t1517 = call i32 @col6forge_open_ex(i32 %t1514, ptr null, i32 0, ptr %t1515, i32 6, ptr null, i32 0, ptr null, i32 0, ptr %t1516, i32 7, i32 80, i32 1)
  br label %bb121
bb121:
  store i32 4, ptr %t49
  %t1518 = load i32, ptr %t45
  call void @col6forge_inquire_unit(i32 %t1518, ptr null, ptr null, ptr null, ptr null, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr %t47, ptr %t51, ptr null)
  br label %bb123
bb123:
  %t1519 = load i32, ptr %t47
  %t1520 = icmp ne i32 %t1519, 80
  br i1 %t1520, label %if_then135, label %bb124
if_then135:
  br label %L20040
bb124:
  %t1521 = load i32, ptr %t51
  %t1522 = icmp ne i32 %t1521, 1
  br i1 %t1522, label %if_then136, label %L10040
if_then136:
  br label %L20040
L10040:
  %t1523 = load i32, ptr %t32
  %t1524 = add i32 %t1523, 1
  store i32 %t1524, ptr %t32
  br label %bb126
bb126:
  %t1525 = load i32, ptr %t43
  %t1526 = load i32, ptr %t49
  %t1527 = getelementptr [19 x i8], ptr @str26, i32 0, i32 0
  %t1528 = alloca i32, i32 1
  %t1529 = getelementptr i32, ptr %t1528, i32 0
  store i32 %t1526, ptr %t1529
  %t1530 = alloca ptr, i32 1
  %t1531 = getelementptr ptr, ptr %t1530, i32 0
  store ptr %t1529, ptr %t1531
  %t1532 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1525, ptr %t1527, ptr %t1530, ptr %t1532, i32 1, i32 0)
  br label %bb127
bb127:
  br label %L41
L20040:
  %t1533 = load i32, ptr %t33
  %t1534 = add i32 %t1533, 1
  store i32 %t1534, ptr %t33
  br label %bb129
bb129:
  %t1535 = load i32, ptr %t43
  %t1536 = load i32, ptr %t49
  %t1537 = getelementptr [40 x i8], ptr @str28, i32 0, i32 0
  %t1538 = alloca i32, i32 1
  %t1539 = getelementptr i32, ptr %t1538, i32 0
  store i32 %t1536, ptr %t1539
  %t1540 = alloca ptr, i32 1
  %t1541 = getelementptr ptr, ptr %t1540, i32 0
  store ptr %t1539, ptr %t1541
  %t1542 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1535, ptr %t1537, ptr %t1540, ptr %t1542, i32 1, i32 0)
  br label %bb130
bb130:
  %t1543 = load i32, ptr %t43
  %t1544 = load i32, ptr %t47
  %t1545 = load i32, ptr %t47
  %t1546 = load i32, ptr %t51
  %t1547 = getelementptr [103 x i8], ptr @str29, i32 0, i32 0
  %t1548 = alloca i32, i32 2
  %t1549 = getelementptr i32, ptr %t1548, i32 0
  store i32 %t1545, ptr %t1549
  %t1550 = getelementptr i32, ptr %t1548, i32 1
  store i32 %t1546, ptr %t1550
  %t1551 = alloca ptr, i32 2
  %t1552 = getelementptr ptr, ptr %t1551, i32 0
  store ptr %t1549, ptr %t1552
  %t1553 = getelementptr ptr, ptr %t1551, i32 1
  store ptr %t1550, ptr %t1553
  %t1554 = getelementptr [3 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1543, ptr %t1547, ptr %t1551, ptr %t1554, i32 2, i32 0)
  br label %L70030
L70030:
  br label %L70040
L70040:
  br label %L41
L41:
  br label %bb134
bb134:
  br label %do_prelude137
do_prelude137:
  store i32 1, ptr %t47
  %t1555 = icmp sle i32 1, 15
  %t1556 = icmp ne i32 1, 0
  br i1 %t1556, label %do_trip_range140, label %do_trip_zero_step141
do_trip_zero_step141:
  %t1557 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1557, i32 298, i32 7)
  %t1558 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1558)
  call void @llvm.trap()
  unreachable
do_trip_range140:
  br i1 %t1555, label %do_trip_calc138, label %do_trip_empty139
do_trip_calc138:
  %t1559 = sub i32 15, 1
  %t1560 = add i32 %t1559, 1
  %t1561 = sdiv i32 %t1560, 1
  %t1562 = sext i32 %t1561 to i64
  br label %do_trip_done142
do_trip_empty139:
  br label %do_trip_done142
do_trip_done142:
  %t1563 = phi i64 [ %t1562, %do_trip_calc138 ], [ 0, %do_trip_empty139 ]
  br label %do_test143
do_test143:
  %t1564 = phi i64 [ 0, %do_trip_done142 ], [ %t1565, %do_inc144 ]
  %t1566 = icmp slt i64 %t1564, %t1563
  br i1 %t1566, label %bb135, label %bb143
bb135:
  %t1567 = load i32, ptr %t47
  %t1568 = sext i32 %t1567 to i64
  %t1569 = sub i64 %t1568, 1
  %t1570 = mul i64 %t1569, 1
  %t1571 = add i64 0, %t1570
  %t1572 = getelementptr i32, ptr %t1, i64 %t1571
  %t1573 = load i32, ptr %t1572
  store i32 %t1573, ptr %t53
  %t1574 = load i32, ptr %t53
  %t1575 = sext i32 %t1574 to i64
  %t1576 = sub i64 %t1575, 1
  %t1577 = mul i64 %t1576, 1
  %t1578 = add i64 0, %t1577
  %t1579 = getelementptr float, ptr %t3, i64 %t1578
  %t1580 = load float, ptr %t1579
  store float %t1580, ptr %t48
  %t1581 = load i32, ptr %t53
  %t1582 = sext i32 %t1581 to i64
  %t1583 = sub i64 %t1582, 1
  %t1584 = mul i64 %t1583, 1
  %t1585 = add i64 0, %t1584
  %t1586 = mul i64 %t1585, 4
  %t1587 = getelementptr i8, ptr %t8, i64 %t1586
  %t1588 = alloca i32
  store i32 0, ptr %t1588
  br label %str_loop_cond145
str_loop_cond145:
  %t1589 = load i32, ptr %t1588
  %t1590 = icmp slt i32 %t1589, 4
  br i1 %t1590, label %str_loop_body146, label %str_loop_end150
str_loop_body146:
  %t1591 = icmp slt i32 %t1589, 4
  br i1 %t1591, label %str_copy147, label %str_pad148
str_copy147:
  %t1592 = getelementptr i8, ptr %t1587, i32 %t1589
  %t1593 = load i8, ptr %t1592
  %t1594 = getelementptr i8, ptr %t4, i32 %t1589
  store i8 %t1593, ptr %t1594
  br label %str_loop_inc149
str_pad148:
  %t1595 = getelementptr i8, ptr %t4, i32 %t1589
  store i8 32, ptr %t1595
  br label %str_loop_inc149
str_loop_inc149:
  %t1596 = add i32 %t1589, 1
  store i32 %t1596, ptr %t1588
  br label %str_loop_cond145
str_loop_end150:
  %t1597 = load i32, ptr %t53
  %t1598 = sext i32 %t1597 to i64
  %t1599 = sub i64 %t1598, 1
  %t1600 = mul i64 %t1599, 1
  %t1601 = add i64 0, %t1600
  %t1602 = getelementptr i32, ptr %t12, i64 %t1601
  %t1603 = load i32, ptr %t1602
  %t1604 = trunc i32 %t1603 to i1
  %t1605 = zext i1 %t1604 to i32
  store i32 %t1605, ptr %t9
  %t1606 = load i32, ptr %t53
  %t1607 = sext i32 %t1606 to i64
  %t1608 = sub i64 %t1607, 1
  %t1609 = mul i64 %t1608, 1
  %t1610 = add i64 0, %t1609
  %t1611 = getelementptr {float, float}, ptr %t20, i64 %t1610
  %t1612 = load {float, float}, ptr %t1611
  store {float, float} %t1612, ptr %t17
  %t1613 = load i32, ptr %t53
  %t1614 = sext i32 %t1613 to i64
  %t1615 = sub i64 %t1614, 1
  %t1616 = mul i64 %t1615, 1
  %t1617 = add i64 0, %t1616
  %t1618 = getelementptr double, ptr %t16, i64 %t1617
  %t1619 = load double, ptr %t1618
  store double %t1619, ptr %t13
  %t1620 = load i32, ptr %t45
  %t1621 = load i32, ptr %t53
  %t1622 = load i32, ptr %t9
  %t1623 = trunc i32 %t1622 to i1
  %t1624 = load {float, float}, ptr %t17
  %t1625 = load i32, ptr %t53
  %t1626 = load double, ptr %t13
  %t1627 = load float, ptr %t48
  %t1628 = alloca ptr, i32 6
  %t1629 = getelementptr ptr, ptr %t1628, i32 0
  store ptr %t9, ptr %t1629
  %t1630 = getelementptr ptr, ptr %t1628, i32 1
  store ptr %t17, ptr %t1630
  %t1631 = getelementptr ptr, ptr %t1628, i32 2
  store ptr %t4, ptr %t1631
  %t1632 = getelementptr ptr, ptr %t1628, i32 3
  store ptr %t53, ptr %t1632
  %t1633 = getelementptr ptr, ptr %t1628, i32 4
  store ptr %t13, ptr %t1633
  %t1634 = getelementptr ptr, ptr %t1628, i32 5
  store ptr %t48, ptr %t1634
  %t1635 = getelementptr [7 x i8], ptr @str30, i32 0, i32 0
  %t1636 = alloca i32, i32 6
  %t1637 = getelementptr i32, ptr %t1636, i32 0
  store i32 0, ptr %t1637
  %t1638 = getelementptr i32, ptr %t1636, i32 1
  store i32 0, ptr %t1638
  %t1639 = getelementptr i32, ptr %t1636, i32 2
  store i32 4, ptr %t1639
  %t1640 = getelementptr i32, ptr %t1636, i32 3
  store i32 0, ptr %t1640
  %t1641 = getelementptr i32, ptr %t1636, i32 4
  store i32 0, ptr %t1641
  %t1642 = getelementptr i32, ptr %t1636, i32 5
  store i32 0, ptr %t1642
  call void @col6forge_write_direct_typed(i32 %t1620, i32 %t1621, ptr %t1628, ptr %t1635, ptr %t1636, i32 6)
  br label %L41126
L41126:
  br label %do_inc144
do_inc144:
  %t1643 = load i32, ptr %t47
  %t1644 = add i32 %t1643, 1
  store i32 %t1644, ptr %t47
  %t1565 = add i64 %t1564, 1
  br label %do_test143
bb143:
  store i32 5, ptr %t49
  store i32 0, ptr %t50
  %t1645 = sub i32 0, 1
  store i32 %t1645, ptr %t46
  br label %do_prelude151
do_prelude151:
  store i32 15, ptr %t47
  %t1646 = sub i32 0, 1
  %t1647 = icmp sge i32 15, 1
  %t1648 = sub i32 0, %t1646
  %t1649 = icmp ne i32 %t1648, 0
  br i1 %t1649, label %do_trip_range154, label %do_trip_zero_step155
do_trip_zero_step155:
  %t1650 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1650, i32 312, i32 7)
  %t1651 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1651)
  call void @llvm.trap()
  unreachable
do_trip_range154:
  br i1 %t1647, label %do_trip_calc152, label %do_trip_empty153
do_trip_calc152:
  %t1652 = sub i32 15, 1
  %t1653 = add i32 %t1652, %t1648
  %t1654 = sdiv i32 %t1653, %t1648
  %t1655 = sext i32 %t1654 to i64
  br label %do_trip_done156
do_trip_empty153:
  br label %do_trip_done156
do_trip_done156:
  %t1656 = phi i64 [ %t1655, %do_trip_calc152 ], [ 0, %do_trip_empty153 ]
  br label %do_test157
do_test157:
  %t1657 = phi i64 [ 0, %do_trip_done156 ], [ %t1658, %do_inc158 ]
  %t1659 = icmp slt i64 %t1657, %t1656
  br i1 %t1659, label %bb147, label %bb161
bb147:
  %t1660 = load i32, ptr %t47
  %t1661 = sext i32 %t1660 to i64
  %t1662 = sub i64 %t1661, 1
  %t1663 = mul i64 %t1662, 1
  %t1664 = add i64 0, %t1663
  %t1665 = getelementptr i32, ptr %t1, i64 %t1664
  %t1666 = load i32, ptr %t1665
  store i32 %t1666, ptr %t53
  %t1667 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1667, i32 314, i32 7)
  %t1668 = load i32, ptr %t45
  %t1669 = load i32, ptr %t53
  %t1670 = alloca ptr, i32 6
  %t1671 = getelementptr ptr, ptr %t1670, i32 0
  store ptr %t10, ptr %t1671
  %t1672 = getelementptr ptr, ptr %t1670, i32 1
  store ptr %t18, ptr %t1672
  %t1673 = getelementptr ptr, ptr %t1670, i32 2
  store ptr %t5, ptr %t1673
  %t1674 = getelementptr ptr, ptr %t1670, i32 3
  store ptr %t51, ptr %t1674
  %t1675 = getelementptr ptr, ptr %t1670, i32 4
  store ptr %t14, ptr %t1675
  %t1676 = getelementptr ptr, ptr %t1670, i32 5
  store ptr %t52, ptr %t1676
  %t1677 = getelementptr [7 x i8], ptr @str30, i32 0, i32 0
  %t1678 = alloca i32, i32 6
  %t1679 = getelementptr i32, ptr %t1678, i32 0
  store i32 0, ptr %t1679
  %t1680 = getelementptr i32, ptr %t1678, i32 1
  store i32 0, ptr %t1680
  %t1681 = getelementptr i32, ptr %t1678, i32 2
  store i32 4, ptr %t1681
  %t1682 = getelementptr i32, ptr %t1678, i32 3
  store i32 0, ptr %t1682
  %t1683 = getelementptr i32, ptr %t1678, i32 4
  store i32 0, ptr %t1683
  %t1684 = getelementptr i32, ptr %t1678, i32 5
  store i32 0, ptr %t1684
  call i32 @col6forge_read_direct_typed(i32 %t1668, i32 %t1669, ptr %t1670, ptr %t1677, ptr %t1678, i32 6)
  call void @col6forge_clear_runtime_source_context()
  br label %bb149
bb149:
  %t1685 = load i32, ptr %t51
  %t1686 = load i32, ptr %t53
  %t1687 = icmp ne i32 %t1685, %t1686
  br i1 %t1687, label %if_then159, label %bb150
if_then159:
  br label %L20050
bb150:
  %t1688 = load float, ptr %t52
  %t1689 = load i32, ptr %t53
  %t1690 = sext i32 %t1689 to i64
  %t1691 = sub i64 %t1690, 1
  %t1692 = mul i64 %t1691, 1
  %t1693 = add i64 0, %t1692
  %t1694 = getelementptr float, ptr %t3, i64 %t1693
  %t1695 = load float, ptr %t1694
  %t1696 = fcmp olt float %t1688, %t1695
  %t1697 = load float, ptr %t52
  %t1698 = load i32, ptr %t53
  %t1699 = sext i32 %t1698 to i64
  %t1700 = sub i64 %t1699, 1
  %t1701 = mul i64 %t1700, 1
  %t1702 = add i64 0, %t1701
  %t1703 = getelementptr float, ptr %t3, i64 %t1702
  %t1704 = load float, ptr %t1703
  %t1705 = fcmp ogt float %t1697, %t1704
  %t1706 = or i1 %t1696, %t1705
  br i1 %t1706, label %if_then160, label %bb151
if_then160:
  br label %L20050
bb151:
  %t1707 = load i32, ptr %t53
  %t1708 = sext i32 %t1707 to i64
  %t1709 = sub i64 %t1708, 1
  %t1710 = mul i64 %t1709, 1
  %t1711 = add i64 0, %t1710
  %t1712 = mul i64 %t1711, 4
  %t1713 = getelementptr i8, ptr %t8, i64 %t1712
  %t1714 = call i32 @col6forge_char_compare(ptr %t5, i32 4, ptr %t1713, i32 4)
  %t1715 = icmp ne i32 %t1714, 0
  br i1 %t1715, label %if_then161, label %bb152
if_then161:
  br label %L20050
bb152:
  %t1716 = load i32, ptr %t10
  %t1717 = trunc i32 %t1716 to i1
  %t1718 = load i32, ptr %t53
  %t1719 = sext i32 %t1718 to i64
  %t1720 = sub i64 %t1719, 1
  %t1721 = mul i64 %t1720, 1
  %t1722 = add i64 0, %t1721
  %t1723 = getelementptr i32, ptr %t12, i64 %t1722
  %t1724 = load i32, ptr %t1723
  %t1725 = trunc i32 %t1724 to i1
  %t1726 = xor i1 %t1725, true
  %t1727 = and i1 %t1717, %t1726
  %t1728 = load i32, ptr %t10
  %t1729 = trunc i32 %t1728 to i1
  %t1730 = xor i1 %t1729, true
  %t1731 = load i32, ptr %t53
  %t1732 = sext i32 %t1731 to i64
  %t1733 = sub i64 %t1732, 1
  %t1734 = mul i64 %t1733, 1
  %t1735 = add i64 0, %t1734
  %t1736 = getelementptr i32, ptr %t12, i64 %t1735
  %t1737 = load i32, ptr %t1736
  %t1738 = trunc i32 %t1737 to i1
  %t1739 = and i1 %t1730, %t1738
  %t1740 = or i1 %t1727, %t1739
  br i1 %t1740, label %if_then162, label %bb153
if_then162:
  br label %L20050
bb153:
  %t1741 = load double, ptr %t14
  %t1742 = load i32, ptr %t53
  %t1743 = sext i32 %t1742 to i64
  %t1744 = sub i64 %t1743, 1
  %t1745 = mul i64 %t1744, 1
  %t1746 = add i64 0, %t1745
  %t1747 = getelementptr double, ptr %t16, i64 %t1746
  %t1748 = load double, ptr %t1747
  %t1749 = fcmp olt double %t1741, %t1748
  %t1750 = load double, ptr %t14
  %t1751 = load i32, ptr %t53
  %t1752 = sext i32 %t1751 to i64
  %t1753 = sub i64 %t1752, 1
  %t1754 = mul i64 %t1753, 1
  %t1755 = add i64 0, %t1754
  %t1756 = getelementptr double, ptr %t16, i64 %t1755
  %t1757 = load double, ptr %t1756
  %t1758 = fcmp ogt double %t1750, %t1757
  %t1759 = or i1 %t1749, %t1758
  br i1 %t1759, label %if_then163, label %bb154
if_then163:
  br label %L20050
bb154:
  %t1760 = load {float, float}, ptr %t18
  %t1761 = extractvalue {float, float} %t1760, 0
  %t1762 = load i32, ptr %t53
  %t1763 = sext i32 %t1762 to i64
  %t1764 = sub i64 %t1763, 1
  %t1765 = mul i64 %t1764, 1
  %t1766 = add i64 0, %t1765
  %t1767 = getelementptr {float, float}, ptr %t20, i64 %t1766
  %t1768 = load {float, float}, ptr %t1767
  %t1769 = extractvalue {float, float} %t1768, 0
  %t1770 = fcmp olt float %t1761, %t1769
  %t1771 = load {float, float}, ptr %t18
  %t1772 = extractvalue {float, float} %t1771, 0
  %t1773 = load i32, ptr %t53
  %t1774 = sext i32 %t1773 to i64
  %t1775 = sub i64 %t1774, 1
  %t1776 = mul i64 %t1775, 1
  %t1777 = add i64 0, %t1776
  %t1778 = getelementptr {float, float}, ptr %t20, i64 %t1777
  %t1779 = load {float, float}, ptr %t1778
  %t1780 = extractvalue {float, float} %t1779, 0
  %t1781 = fcmp ogt float %t1772, %t1780
  %t1782 = or i1 %t1770, %t1781
  %t1783 = load {float, float}, ptr %t18
  %t1784 = extractvalue {float, float} %t1783, 1
  %t1785 = load i32, ptr %t53
  %t1786 = sext i32 %t1785 to i64
  %t1787 = sub i64 %t1786, 1
  %t1788 = mul i64 %t1787, 1
  %t1789 = add i64 0, %t1788
  %t1790 = getelementptr {float, float}, ptr %t20, i64 %t1789
  %t1791 = load {float, float}, ptr %t1790
  %t1792 = extractvalue {float, float} %t1791, 1
  %t1793 = fcmp olt float %t1784, %t1792
  %t1794 = or i1 %t1782, %t1793
  %t1795 = load {float, float}, ptr %t18
  %t1796 = extractvalue {float, float} %t1795, 1
  %t1797 = load i32, ptr %t53
  %t1798 = sext i32 %t1797 to i64
  %t1799 = sub i64 %t1798, 1
  %t1800 = mul i64 %t1799, 1
  %t1801 = add i64 0, %t1800
  %t1802 = getelementptr {float, float}, ptr %t20, i64 %t1801
  %t1803 = load {float, float}, ptr %t1802
  %t1804 = extractvalue {float, float} %t1803, 1
  %t1805 = fcmp ogt float %t1796, %t1804
  %t1806 = or i1 %t1794, %t1805
  br i1 %t1806, label %if_then164, label %bb155
if_then164:
  br label %L20050
bb155:
  br label %L41127
L20050:
  %t1807 = load i32, ptr %t50
  %t1808 = add i32 %t1807, 1
  store i32 %t1808, ptr %t50
  br label %bb157
bb157:
  %t1809 = load i32, ptr %t50
  %t1810 = icmp sle i32 %t1809, 1
  br i1 %t1810, label %if_then165, label %bb158
if_then165:
  %t1811 = load i32, ptr %t33
  %t1812 = add i32 %t1811, 1
  store i32 %t1812, ptr %t33
  br label %bb158
bb158:
  %t1813 = load i32, ptr %t43
  %t1814 = load i32, ptr %t49
  %t1815 = load i32, ptr %t49
  %t1816 = load i32, ptr %t53
  %t1817 = getelementptr [28 x i8], ptr @str22, i32 0, i32 0
  %t1818 = alloca i32, i32 2
  %t1819 = getelementptr i32, ptr %t1818, i32 0
  store i32 %t1815, ptr %t1819
  %t1820 = getelementptr i32, ptr %t1818, i32 1
  store i32 %t1816, ptr %t1820
  %t1821 = alloca ptr, i32 2
  %t1822 = getelementptr ptr, ptr %t1821, i32 0
  store ptr %t1819, ptr %t1822
  %t1823 = getelementptr ptr, ptr %t1821, i32 1
  store ptr %t1820, ptr %t1823
  %t1824 = getelementptr [3 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1813, ptr %t1817, ptr %t1821, ptr %t1824, i32 2, i32 0)
  br label %bb159
bb159:
  %t1825 = load i32, ptr %t43
  %t1826 = load i32, ptr %t51
  %t1827 = load float, ptr %t52
  %t1828 = load i32, ptr %t10
  %t1829 = trunc i32 %t1828 to i1
  %t1830 = load double, ptr %t14
  %t1831 = load {float, float}, ptr %t18
  %t1832 = extractvalue {float, float} %t1831, 0
  %t1833 = extractvalue {float, float} %t1831, 1
  %t1834 = load i32, ptr %t53
  %t1835 = load i32, ptr %t53
  %t1836 = sext i32 %t1835 to i64
  %t1837 = sub i64 %t1836, 1
  %t1838 = mul i64 %t1837, 1
  %t1839 = add i64 0, %t1838
  %t1840 = getelementptr float, ptr %t3, i64 %t1839
  %t1841 = load i32, ptr %t53
  %t1842 = sext i32 %t1841 to i64
  %t1843 = sub i64 %t1842, 1
  %t1844 = mul i64 %t1843, 1
  %t1845 = add i64 0, %t1844
  %t1846 = getelementptr float, ptr %t3, i64 %t1845
  %t1847 = load float, ptr %t1846
  %t1848 = load i32, ptr %t53
  %t1849 = sext i32 %t1848 to i64
  %t1850 = sub i64 %t1849, 1
  %t1851 = mul i64 %t1850, 1
  %t1852 = add i64 0, %t1851
  %t1853 = mul i64 %t1852, 4
  %t1854 = getelementptr i8, ptr %t8, i64 %t1853
  %t1855 = load i32, ptr %t53
  %t1856 = sext i32 %t1855 to i64
  %t1857 = sub i64 %t1856, 1
  %t1858 = mul i64 %t1857, 1
  %t1859 = add i64 0, %t1858
  %t1860 = mul i64 %t1859, 4
  %t1861 = getelementptr i8, ptr %t8, i64 %t1860
  %t1862 = load i32, ptr %t53
  %t1863 = sext i32 %t1862 to i64
  %t1864 = sub i64 %t1863, 1
  %t1865 = mul i64 %t1864, 1
  %t1866 = add i64 0, %t1865
  %t1867 = getelementptr i32, ptr %t12, i64 %t1866
  %t1868 = load i32, ptr %t53
  %t1869 = sext i32 %t1868 to i64
  %t1870 = sub i64 %t1869, 1
  %t1871 = mul i64 %t1870, 1
  %t1872 = add i64 0, %t1871
  %t1873 = getelementptr i32, ptr %t12, i64 %t1872
  %t1874 = load i32, ptr %t1873
  %t1875 = trunc i32 %t1874 to i1
  %t1876 = load i32, ptr %t53
  %t1877 = sext i32 %t1876 to i64
  %t1878 = sub i64 %t1877, 1
  %t1879 = mul i64 %t1878, 1
  %t1880 = add i64 0, %t1879
  %t1881 = getelementptr double, ptr %t16, i64 %t1880
  %t1882 = load i32, ptr %t53
  %t1883 = sext i32 %t1882 to i64
  %t1884 = sub i64 %t1883, 1
  %t1885 = mul i64 %t1884, 1
  %t1886 = add i64 0, %t1885
  %t1887 = getelementptr double, ptr %t16, i64 %t1886
  %t1888 = load double, ptr %t1887
  %t1889 = load i32, ptr %t53
  %t1890 = sext i32 %t1889 to i64
  %t1891 = sub i64 %t1890, 1
  %t1892 = mul i64 %t1891, 1
  %t1893 = add i64 0, %t1892
  %t1894 = getelementptr {float, float}, ptr %t20, i64 %t1893
  %t1895 = load i32, ptr %t53
  %t1896 = sext i32 %t1895 to i64
  %t1897 = sub i64 %t1896, 1
  %t1898 = mul i64 %t1897, 1
  %t1899 = add i64 0, %t1898
  %t1900 = getelementptr {float, float}, ptr %t20, i64 %t1899
  %t1901 = load {float, float}, ptr %t1900
  %t1902 = extractvalue {float, float} %t1901, 0
  %t1903 = extractvalue {float, float} %t1901, 1
  %t1904 = fpext float %t1827 to double
  %t1905 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1904)
  %t1906 = select i1 %t1829, i32 84, i32 70
  %t1907 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t1830)
  %t1908 = fpext float %t1832 to double
  %t1909 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1908)
  %t1910 = fpext float %t1833 to double
  %t1911 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1910)
  %t1912 = fpext float %t1847 to double
  %t1913 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1912)
  %t1914 = select i1 %t1875, i32 84, i32 70
  %t1915 = call ptr @col6forge_fmt_d(i32 10, i32 3, i32 0, i32 0, i32 0, double %t1888)
  %t1916 = fpext float %t1902 to double
  %t1917 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1916)
  %t1918 = fpext float %t1903 to double
  %t1919 = call ptr @col6forge_fmt_f(i32 6, i32 3, i32 0, double %t1918)
  %t1920 = getelementptr [113 x i8], ptr @str24, i32 0, i32 0
  %t1921 = alloca i32, i32 8
  %t1922 = getelementptr i32, ptr %t1921, i32 0
  store i32 %t1826, ptr %t1922
  %t1923 = getelementptr i32, ptr %t1921, i32 1
  store i32 4, ptr %t1923
  %t1924 = getelementptr i32, ptr %t1921, i32 2
  store i32 4, ptr %t1924
  %t1925 = getelementptr i32, ptr %t1921, i32 3
  store i32 %t1906, ptr %t1925
  %t1926 = getelementptr i32, ptr %t1921, i32 4
  store i32 %t1834, ptr %t1926
  %t1927 = getelementptr i32, ptr %t1921, i32 5
  store i32 4, ptr %t1927
  %t1928 = getelementptr i32, ptr %t1921, i32 6
  store i32 4, ptr %t1928
  %t1929 = getelementptr i32, ptr %t1921, i32 7
  store i32 %t1914, ptr %t1929
  %t1930 = alloca ptr, i32 18
  %t1931 = getelementptr ptr, ptr %t1930, i32 0
  store ptr %t1922, ptr %t1931
  %t1932 = getelementptr ptr, ptr %t1930, i32 1
  store ptr %t1905, ptr %t1932
  %t1933 = getelementptr ptr, ptr %t1930, i32 2
  store ptr %t1923, ptr %t1933
  %t1934 = getelementptr ptr, ptr %t1930, i32 3
  store ptr %t1924, ptr %t1934
  %t1935 = getelementptr ptr, ptr %t1930, i32 4
  store ptr %t5, ptr %t1935
  %t1936 = getelementptr ptr, ptr %t1930, i32 5
  store ptr %t1925, ptr %t1936
  %t1937 = getelementptr ptr, ptr %t1930, i32 6
  store ptr %t1907, ptr %t1937
  %t1938 = getelementptr ptr, ptr %t1930, i32 7
  store ptr %t1909, ptr %t1938
  %t1939 = getelementptr ptr, ptr %t1930, i32 8
  store ptr %t1911, ptr %t1939
  %t1940 = getelementptr ptr, ptr %t1930, i32 9
  store ptr %t1926, ptr %t1940
  %t1941 = getelementptr ptr, ptr %t1930, i32 10
  store ptr %t1913, ptr %t1941
  %t1942 = getelementptr ptr, ptr %t1930, i32 11
  store ptr %t1927, ptr %t1942
  %t1943 = getelementptr ptr, ptr %t1930, i32 12
  store ptr %t1928, ptr %t1943
  %t1944 = getelementptr ptr, ptr %t1930, i32 13
  store ptr %t1861, ptr %t1944
  %t1945 = getelementptr ptr, ptr %t1930, i32 14
  store ptr %t1929, ptr %t1945
  %t1946 = getelementptr ptr, ptr %t1930, i32 15
  store ptr %t1915, ptr %t1946
  %t1947 = getelementptr ptr, ptr %t1930, i32 16
  store ptr %t1917, ptr %t1947
  %t1948 = getelementptr ptr, ptr %t1930, i32 17
  store ptr %t1919, ptr %t1948
  %t1949 = getelementptr [19 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1825, ptr %t1920, ptr %t1930, ptr %t1949, i32 18, i32 0)
  br label %L41127
L41127:
  br label %do_inc158
do_inc158:
  %t1950 = load i32, ptr %t47
  %t1951 = add i32 %t1950, %t1646
  store i32 %t1951, ptr %t47
  %t1658 = add i64 %t1657, 1
  br label %do_test157
bb161:
  %t1952 = load i32, ptr %t50
  %t1953 = sub i32 %t1952, 0
  %t1954 = icmp slt i32 %t1953, 0
  br i1 %t1954, label %L51, label %arith_if_zero166
arith_if_zero166:
  %t1955 = icmp eq i32 %t1953, 0
  br i1 %t1955, label %L10050, label %L51
L10050:
  %t1956 = load i32, ptr %t32
  %t1957 = add i32 %t1956, 1
  store i32 %t1957, ptr %t32
  br label %bb163
bb163:
  %t1958 = load i32, ptr %t43
  %t1959 = load i32, ptr %t49
  %t1960 = getelementptr [19 x i8], ptr @str26, i32 0, i32 0
  %t1961 = alloca i32, i32 1
  %t1962 = getelementptr i32, ptr %t1961, i32 0
  store i32 %t1959, ptr %t1962
  %t1963 = alloca ptr, i32 1
  %t1964 = getelementptr ptr, ptr %t1963, i32 0
  store ptr %t1962, ptr %t1964
  %t1965 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1958, ptr %t1960, ptr %t1963, ptr %t1965, i32 1, i32 0)
  br label %L51
L51:
  br label %bb165
bb165:
  store i32 6, ptr %t49
  %t1966 = load i32, ptr %t45
  call void @col6forge_inquire_unit(i32 %t1966, ptr null, ptr null, ptr null, ptr null, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr %t47, ptr %t51, ptr null)
  br label %bb167
bb167:
  %t1967 = load i32, ptr %t47
  %t1968 = icmp ne i32 %t1967, 80
  br i1 %t1968, label %if_then167, label %bb168
if_then167:
  br label %L20060
bb168:
  %t1969 = load i32, ptr %t51
  %t1970 = icmp ne i32 %t1969, 6
  br i1 %t1970, label %if_then168, label %L10060
if_then168:
  br label %L20060
L10060:
  %t1971 = load i32, ptr %t32
  %t1972 = add i32 %t1971, 1
  store i32 %t1972, ptr %t32
  br label %bb170
bb170:
  %t1973 = load i32, ptr %t43
  %t1974 = load i32, ptr %t49
  %t1975 = getelementptr [19 x i8], ptr @str26, i32 0, i32 0
  %t1976 = alloca i32, i32 1
  %t1977 = getelementptr i32, ptr %t1976, i32 0
  store i32 %t1974, ptr %t1977
  %t1978 = alloca ptr, i32 1
  %t1979 = getelementptr ptr, ptr %t1978, i32 0
  store ptr %t1977, ptr %t1979
  %t1980 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1973, ptr %t1975, ptr %t1978, ptr %t1980, i32 1, i32 0)
  br label %bb171
bb171:
  br label %L61
L20060:
  %t1981 = load i32, ptr %t33
  %t1982 = add i32 %t1981, 1
  store i32 %t1982, ptr %t33
  br label %bb173
bb173:
  %t1983 = load i32, ptr %t43
  %t1984 = load i32, ptr %t49
  %t1985 = getelementptr [40 x i8], ptr @str28, i32 0, i32 0
  %t1986 = alloca i32, i32 1
  %t1987 = getelementptr i32, ptr %t1986, i32 0
  store i32 %t1984, ptr %t1987
  %t1988 = alloca ptr, i32 1
  %t1989 = getelementptr ptr, ptr %t1988, i32 0
  store ptr %t1987, ptr %t1989
  %t1990 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1983, ptr %t1985, ptr %t1988, ptr %t1990, i32 1, i32 0)
  br label %bb174
bb174:
  %t1991 = load i32, ptr %t43
  %t1992 = load i32, ptr %t47
  %t1993 = load i32, ptr %t47
  %t1994 = load i32, ptr %t51
  %t1995 = getelementptr [103 x i8], ptr @str31, i32 0, i32 0
  %t1996 = alloca i32, i32 2
  %t1997 = getelementptr i32, ptr %t1996, i32 0
  store i32 %t1993, ptr %t1997
  %t1998 = getelementptr i32, ptr %t1996, i32 1
  store i32 %t1994, ptr %t1998
  %t1999 = alloca ptr, i32 2
  %t2000 = getelementptr ptr, ptr %t1999, i32 0
  store ptr %t1997, ptr %t2000
  %t2001 = getelementptr ptr, ptr %t1999, i32 1
  store ptr %t1998, ptr %t2001
  %t2002 = getelementptr [3 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1991, ptr %t1995, ptr %t1999, ptr %t2002, i32 2, i32 0)
  br label %L70050
L70050:
  br label %L70060
L70060:
  br label %L61
L61:
  br label %bb178
bb178:
  %t2003 = load i32, ptr %t44
  %t2004 = getelementptr [7 x i8], ptr @str32, i32 0, i32 0
  %t2005 = call i32 @col6forge_close_ex(i32 %t2003, ptr %t2004, i32 6)
  br label %bb179
bb179:
  %t2006 = load i32, ptr %t32
  %t2007 = load i32, ptr %t33
  %t2008 = add i32 %t2006, %t2007
  %t2009 = load i32, ptr %t34
  %t2010 = add i32 %t2008, %t2009
  %t2011 = load i32, ptr %t35
  %t2012 = add i32 %t2010, %t2011
  store i32 %t2012, ptr %t37
  %t2013 = load i32, ptr %t40
  %t2014 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2013, ptr %t2014, ptr null, ptr null, i32 0, i32 0)
  br label %bb181
bb181:
  %t2015 = load i32, ptr %t40
  %t2016 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2015, ptr %t2016, ptr null, ptr null, i32 0, i32 0)
  br label %bb182
bb182:
  %t2017 = load i32, ptr %t40
  %t2018 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2017, ptr %t2018, ptr null, ptr null, i32 0, i32 0)
  br label %bb183
bb183:
  %t2019 = load i32, ptr %t40
  %t2020 = load i32, ptr %t32
  %t2021 = getelementptr [40 x i8], ptr @str33, i32 0, i32 0
  %t2022 = alloca i32, i32 1
  %t2023 = getelementptr i32, ptr %t2022, i32 0
  store i32 %t2020, ptr %t2023
  %t2024 = alloca ptr, i32 1
  %t2025 = getelementptr ptr, ptr %t2024, i32 0
  store ptr %t2023, ptr %t2025
  %t2026 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2019, ptr %t2021, ptr %t2024, ptr %t2026, i32 1, i32 0)
  br label %bb184
bb184:
  %t2027 = load i32, ptr %t40
  %t2028 = load i32, ptr %t33
  %t2029 = getelementptr [40 x i8], ptr @str34, i32 0, i32 0
  %t2030 = alloca i32, i32 1
  %t2031 = getelementptr i32, ptr %t2030, i32 0
  store i32 %t2028, ptr %t2031
  %t2032 = alloca ptr, i32 1
  %t2033 = getelementptr ptr, ptr %t2032, i32 0
  store ptr %t2031, ptr %t2033
  %t2034 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2027, ptr %t2029, ptr %t2032, ptr %t2034, i32 1, i32 0)
  br label %bb185
bb185:
  %t2035 = load i32, ptr %t40
  %t2036 = load i32, ptr %t34
  %t2037 = getelementptr [41 x i8], ptr @str35, i32 0, i32 0
  %t2038 = alloca i32, i32 1
  %t2039 = getelementptr i32, ptr %t2038, i32 0
  store i32 %t2036, ptr %t2039
  %t2040 = alloca ptr, i32 1
  %t2041 = getelementptr ptr, ptr %t2040, i32 0
  store ptr %t2039, ptr %t2041
  %t2042 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2035, ptr %t2037, ptr %t2040, ptr %t2042, i32 1, i32 0)
  br label %bb186
bb186:
  %t2043 = load i32, ptr %t40
  %t2044 = load i32, ptr %t35
  %t2045 = getelementptr [52 x i8], ptr @str36, i32 0, i32 0
  %t2046 = alloca i32, i32 1
  %t2047 = getelementptr i32, ptr %t2046, i32 0
  store i32 %t2044, ptr %t2047
  %t2048 = alloca ptr, i32 1
  %t2049 = getelementptr ptr, ptr %t2048, i32 0
  store ptr %t2047, ptr %t2049
  %t2050 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2043, ptr %t2045, ptr %t2048, ptr %t2050, i32 1, i32 0)
  br label %bb187
bb187:
  %t2051 = load i32, ptr %t40
  %t2052 = load i32, ptr %t37
  %t2053 = load i32, ptr %t37
  %t2054 = load i32, ptr %t36
  %t2055 = getelementptr [49 x i8], ptr @str37, i32 0, i32 0
  %t2056 = alloca i32, i32 2
  %t2057 = getelementptr i32, ptr %t2056, i32 0
  store i32 %t2053, ptr %t2057
  %t2058 = getelementptr i32, ptr %t2056, i32 1
  store i32 %t2054, ptr %t2058
  %t2059 = alloca ptr, i32 2
  %t2060 = getelementptr ptr, ptr %t2059, i32 0
  store ptr %t2057, ptr %t2060
  %t2061 = getelementptr ptr, ptr %t2059, i32 1
  store ptr %t2058, ptr %t2061
  %t2062 = getelementptr [3 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2051, ptr %t2055, ptr %t2059, ptr %t2062, i32 2, i32 0)
  br label %bb188
bb188:
  %t2063 = load i32, ptr %t40
  %t2064 = getelementptr [49 x i8], ptr @str38, i32 0, i32 0
  %t2065 = alloca i32, i32 4
  %t2066 = getelementptr i32, ptr %t2065, i32 0
  store i32 5, ptr %t2066
  %t2067 = getelementptr i32, ptr %t2065, i32 1
  store i32 5, ptr %t2067
  %t2068 = getelementptr i32, ptr %t2065, i32 2
  store i32 5, ptr %t2068
  %t2069 = getelementptr i32, ptr %t2065, i32 3
  store i32 5, ptr %t2069
  %t2070 = alloca ptr, i32 6
  %t2071 = getelementptr ptr, ptr %t2070, i32 0
  store ptr %t2066, ptr %t2071
  %t2072 = getelementptr ptr, ptr %t2070, i32 1
  store ptr %t2067, ptr %t2072
  %t2073 = getelementptr ptr, ptr %t2070, i32 2
  store ptr %t25, ptr %t2073
  %t2074 = getelementptr ptr, ptr %t2070, i32 3
  store ptr %t2068, ptr %t2074
  %t2075 = getelementptr ptr, ptr %t2070, i32 4
  store ptr %t2069, ptr %t2075
  %t2076 = getelementptr ptr, ptr %t2070, i32 5
  store ptr %t25, ptr %t2076
  %t2077 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2063, ptr %t2064, ptr %t2070, ptr %t2077, i32 6, i32 0)
  br label %bb189
bb189:
  %t2078 = load i32, ptr %t40
  %t2079 = getelementptr [44 x i8], ptr @str39, i32 0, i32 0
  %t2080 = alloca i32, i32 8
  %t2081 = getelementptr i32, ptr %t2080, i32 0
  store i32 13, ptr %t2081
  %t2082 = getelementptr i32, ptr %t2080, i32 1
  store i32 13, ptr %t2082
  %t2083 = getelementptr i32, ptr %t2080, i32 2
  store i32 20, ptr %t2083
  %t2084 = getelementptr i32, ptr %t2080, i32 3
  store i32 20, ptr %t2084
  %t2085 = getelementptr i32, ptr %t2080, i32 4
  store i32 10, ptr %t2085
  %t2086 = getelementptr i32, ptr %t2080, i32 5
  store i32 10, ptr %t2086
  %t2087 = getelementptr i32, ptr %t2080, i32 6
  store i32 13, ptr %t2087
  %t2088 = getelementptr i32, ptr %t2080, i32 7
  store i32 13, ptr %t2088
  %t2089 = alloca ptr, i32 12
  %t2090 = getelementptr ptr, ptr %t2089, i32 0
  store ptr %t2081, ptr %t2090
  %t2091 = getelementptr ptr, ptr %t2089, i32 1
  store ptr %t2082, ptr %t2091
  %t2092 = getelementptr ptr, ptr %t2089, i32 2
  store ptr %t29, ptr %t2092
  %t2093 = getelementptr ptr, ptr %t2089, i32 3
  store ptr %t2083, ptr %t2093
  %t2094 = getelementptr ptr, ptr %t2089, i32 4
  store ptr %t2084, ptr %t2094
  %t2095 = getelementptr ptr, ptr %t2089, i32 5
  store ptr %t27, ptr %t2095
  %t2096 = getelementptr ptr, ptr %t2089, i32 6
  store ptr %t2085, ptr %t2096
  %t2097 = getelementptr ptr, ptr %t2089, i32 7
  store ptr %t2086, ptr %t2097
  %t2098 = getelementptr ptr, ptr %t2089, i32 8
  store ptr %t28, ptr %t2098
  %t2099 = getelementptr ptr, ptr %t2089, i32 9
  store ptr %t2087, ptr %t2099
  %t2100 = getelementptr ptr, ptr %t2089, i32 10
  store ptr %t2088, ptr %t2100
  %t2101 = getelementptr ptr, ptr %t2089, i32 11
  store ptr %t31, ptr %t2101
  %t2102 = getelementptr [13 x i8], ptr @str40, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2078, ptr %t2079, ptr %t2089, ptr %t2102, i32 12, i32 0)
  br label %bb190
bb190:
  %t2103 = load i32, ptr %t40
  %t2104 = getelementptr [79 x i8], ptr @str41, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2103, ptr %t2104, ptr null, ptr null, i32 0, i32 0)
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
  br label %bb231
bb231:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
exit:
  ret void
}
define void @sn911_(ptr %arg0, ptr %arg1, ptr %arg2, ptr %arg3, ptr %arg4, ptr %arg5, ptr %arg6, ptr %arg7, ptr %arg8, ptr %arg9, ptr %arg10, ptr %arg11, i64 %arg12, i64 %arg13) {
entry:
  %t0 = trunc i64 %arg12 to i32
  %t1 = trunc i64 %arg13 to i32
  %t2 = alloca i32, i32 10
  %t3 = alloca i32, i32 15
  %t4 = alloca float, i32 10
  %t5 = alloca float, i32 15
  %t6 = alloca i32, i32 10
  %t7 = alloca i32, i32 15
  %t8 = alloca double, i32 10
  %t9 = alloca double, i32 15
  %t10 = alloca {float, float}, i32 10
  %t11 = alloca {float, float}, i32 15
  %t12 = alloca i8, i32 40
  %t13 = alloca i8, i32 60
  %t14 = alloca i32
  br label %bb0
bb0:
  %t15 = sext i32 1 to i64
  %t16 = sub i64 %t15, 1
  %t17 = mul i64 %t16, 1
  %t18 = add i64 0, %t17
  %t19 = getelementptr i32, ptr %t2, i64 %t18
  store i32 2, ptr %t19
  %t20 = sext i32 2 to i64
  %t21 = sub i64 %t20, 1
  %t22 = mul i64 %t21, 1
  %t23 = add i64 0, %t22
  %t24 = getelementptr i32, ptr %t2, i64 %t23
  store i32 3, ptr %t24
  %t25 = sext i32 3 to i64
  %t26 = sub i64 %t25, 1
  %t27 = mul i64 %t26, 1
  %t28 = add i64 0, %t27
  %t29 = getelementptr i32, ptr %t2, i64 %t28
  store i32 1, ptr %t29
  %t30 = sext i32 4 to i64
  %t31 = sub i64 %t30, 1
  %t32 = mul i64 %t31, 1
  %t33 = add i64 0, %t32
  %t34 = getelementptr i32, ptr %t2, i64 %t33
  store i32 3, ptr %t34
  %t35 = sext i32 5 to i64
  %t36 = sub i64 %t35, 1
  %t37 = mul i64 %t36, 1
  %t38 = add i64 0, %t37
  %t39 = getelementptr i32, ptr %t2, i64 %t38
  store i32 10, ptr %t39
  %t40 = sext i32 6 to i64
  %t41 = sub i64 %t40, 1
  %t42 = mul i64 %t41, 1
  %t43 = add i64 0, %t42
  %t44 = getelementptr i32, ptr %t2, i64 %t43
  store i32 8, ptr %t44
  %t45 = sext i32 7 to i64
  %t46 = sub i64 %t45, 1
  %t47 = mul i64 %t46, 1
  %t48 = add i64 0, %t47
  %t49 = getelementptr i32, ptr %t2, i64 %t48
  store i32 9, ptr %t49
  %t50 = sext i32 8 to i64
  %t51 = sub i64 %t50, 1
  %t52 = mul i64 %t51, 1
  %t53 = add i64 0, %t52
  %t54 = getelementptr i32, ptr %t2, i64 %t53
  store i32 6, ptr %t54
  %t55 = sext i32 9 to i64
  %t56 = sub i64 %t55, 1
  %t57 = mul i64 %t56, 1
  %t58 = add i64 0, %t57
  %t59 = getelementptr i32, ptr %t2, i64 %t58
  store i32 7, ptr %t59
  %t60 = sext i32 10 to i64
  %t61 = sub i64 %t60, 1
  %t62 = mul i64 %t61, 1
  %t63 = add i64 0, %t62
  %t64 = getelementptr i32, ptr %t2, i64 %t63
  store i32 5, ptr %t64
  %t65 = sext i32 1 to i64
  %t66 = sub i64 %t65, 1
  %t67 = mul i64 %t66, 1
  %t68 = add i64 0, %t67
  %t69 = getelementptr i32, ptr %t3, i64 %t68
  store i32 5, ptr %t69
  %t70 = sext i32 2 to i64
  %t71 = sub i64 %t70, 1
  %t72 = mul i64 %t71, 1
  %t73 = add i64 0, %t72
  %t74 = getelementptr i32, ptr %t3, i64 %t73
  store i32 7, ptr %t74
  %t75 = sext i32 3 to i64
  %t76 = sub i64 %t75, 1
  %t77 = mul i64 %t76, 1
  %t78 = add i64 0, %t77
  %t79 = getelementptr i32, ptr %t3, i64 %t78
  store i32 3, ptr %t79
  %t80 = sext i32 4 to i64
  %t81 = sub i64 %t80, 1
  %t82 = mul i64 %t81, 1
  %t83 = add i64 0, %t82
  %t84 = getelementptr i32, ptr %t3, i64 %t83
  store i32 9, ptr %t84
  %t85 = sext i32 5 to i64
  %t86 = sub i64 %t85, 1
  %t87 = mul i64 %t86, 1
  %t88 = add i64 0, %t87
  %t89 = getelementptr i32, ptr %t3, i64 %t88
  store i32 4, ptr %t89
  %t90 = sext i32 6 to i64
  %t91 = sub i64 %t90, 1
  %t92 = mul i64 %t91, 1
  %t93 = add i64 0, %t92
  %t94 = getelementptr i32, ptr %t3, i64 %t93
  store i32 11, ptr %t94
  %t95 = sext i32 7 to i64
  %t96 = sub i64 %t95, 1
  %t97 = mul i64 %t96, 1
  %t98 = add i64 0, %t97
  %t99 = getelementptr i32, ptr %t3, i64 %t98
  store i32 8, ptr %t99
  %t100 = sext i32 8 to i64
  %t101 = sub i64 %t100, 1
  %t102 = mul i64 %t101, 1
  %t103 = add i64 0, %t102
  %t104 = getelementptr i32, ptr %t3, i64 %t103
  store i32 13, ptr %t104
  %t105 = sext i32 9 to i64
  %t106 = sub i64 %t105, 1
  %t107 = mul i64 %t106, 1
  %t108 = add i64 0, %t107
  %t109 = getelementptr i32, ptr %t3, i64 %t108
  store i32 14, ptr %t109
  %t110 = sext i32 10 to i64
  %t111 = sub i64 %t110, 1
  %t112 = mul i64 %t111, 1
  %t113 = add i64 0, %t112
  %t114 = getelementptr i32, ptr %t3, i64 %t113
  store i32 12, ptr %t114
  %t115 = sext i32 11 to i64
  %t116 = sub i64 %t115, 1
  %t117 = mul i64 %t116, 1
  %t118 = add i64 0, %t117
  %t119 = getelementptr i32, ptr %t3, i64 %t118
  store i32 6, ptr %t119
  %t120 = sext i32 12 to i64
  %t121 = sub i64 %t120, 1
  %t122 = mul i64 %t121, 1
  %t123 = add i64 0, %t122
  %t124 = getelementptr i32, ptr %t3, i64 %t123
  store i32 10, ptr %t124
  %t125 = sext i32 13 to i64
  %t126 = sub i64 %t125, 1
  %t127 = mul i64 %t126, 1
  %t128 = add i64 0, %t127
  %t129 = getelementptr i32, ptr %t3, i64 %t128
  store i32 2, ptr %t129
  %t130 = sext i32 14 to i64
  %t131 = sub i64 %t130, 1
  %t132 = mul i64 %t131, 1
  %t133 = add i64 0, %t132
  %t134 = getelementptr i32, ptr %t3, i64 %t133
  store i32 15, ptr %t134
  %t135 = sext i32 15 to i64
  %t136 = sub i64 %t135, 1
  %t137 = mul i64 %t136, 1
  %t138 = add i64 0, %t137
  %t139 = getelementptr i32, ptr %t3, i64 %t138
  store i32 1, ptr %t139
  %t140 = sext i32 1 to i64
  %t141 = sub i64 %t140, 1
  %t142 = mul i64 %t141, 1
  %t143 = add i64 0, %t142
  %t144 = getelementptr float, ptr %t4, i64 %t143
  store float 1.0e0, ptr %t144
  %t145 = sext i32 2 to i64
  %t146 = sub i64 %t145, 1
  %t147 = mul i64 %t146, 1
  %t148 = add i64 0, %t147
  %t149 = getelementptr float, ptr %t4, i64 %t148
  store float 2.0e0, ptr %t149
  %t150 = sext i32 3 to i64
  %t151 = sub i64 %t150, 1
  %t152 = mul i64 %t151, 1
  %t153 = add i64 0, %t152
  %t154 = getelementptr float, ptr %t4, i64 %t153
  store float 3.0e0, ptr %t154
  %t155 = sext i32 4 to i64
  %t156 = sub i64 %t155, 1
  %t157 = mul i64 %t156, 1
  %t158 = add i64 0, %t157
  %t159 = getelementptr float, ptr %t4, i64 %t158
  store float 4.0e0, ptr %t159
  %t160 = sext i32 5 to i64
  %t161 = sub i64 %t160, 1
  %t162 = mul i64 %t161, 1
  %t163 = add i64 0, %t162
  %t164 = getelementptr float, ptr %t4, i64 %t163
  store float 5.0e0, ptr %t164
  %t165 = sext i32 6 to i64
  %t166 = sub i64 %t165, 1
  %t167 = mul i64 %t166, 1
  %t168 = add i64 0, %t167
  %t169 = getelementptr float, ptr %t4, i64 %t168
  store float 6.5e0, ptr %t169
  %t170 = sext i32 7 to i64
  %t171 = sub i64 %t170, 1
  %t172 = mul i64 %t171, 1
  %t173 = add i64 0, %t172
  %t174 = getelementptr float, ptr %t4, i64 %t173
  store float 7.099999904632568e0, ptr %t174
  %t175 = sext i32 8 to i64
  %t176 = sub i64 %t175, 1
  %t177 = mul i64 %t176, 1
  %t178 = add i64 0, %t177
  %t179 = getelementptr float, ptr %t4, i64 %t178
  store float 8.199999809265137e0, ptr %t179
  %t180 = sext i32 9 to i64
  %t181 = sub i64 %t180, 1
  %t182 = mul i64 %t181, 1
  %t183 = add i64 0, %t182
  %t184 = getelementptr float, ptr %t4, i64 %t183
  store float 9.899999618530273e0, ptr %t184
  %t185 = sext i32 10 to i64
  %t186 = sub i64 %t185, 1
  %t187 = mul i64 %t186, 1
  %t188 = add i64 0, %t187
  %t189 = getelementptr float, ptr %t4, i64 %t188
  store float 1.0e1, ptr %t189
  %t190 = sext i32 1 to i64
  %t191 = sub i64 %t190, 1
  %t192 = mul i64 %t191, 1
  %t193 = add i64 0, %t192
  %t194 = getelementptr float, ptr %t5, i64 %t193
  store float 2.3399999141693115e0, ptr %t194
  %t195 = sext i32 2 to i64
  %t196 = sub i64 %t195, 1
  %t197 = mul i64 %t196, 1
  %t198 = add i64 0, %t197
  %t199 = getelementptr float, ptr %t5, i64 %t198
  store float 2.299999952316284e0, ptr %t199
  %t200 = sext i32 3 to i64
  %t201 = sub i64 %t200, 1
  %t202 = mul i64 %t201, 1
  %t203 = add i64 0, %t202
  %t204 = getelementptr float, ptr %t5, i64 %t203
  store float 1.899999976158142e0, ptr %t204
  %t205 = sext i32 4 to i64
  %t206 = sub i64 %t205, 1
  %t207 = mul i64 %t206, 1
  %t208 = add i64 0, %t207
  %t209 = getelementptr float, ptr %t5, i64 %t208
  store float 2.299999952316284e0, ptr %t209
  %t210 = sext i32 5 to i64
  %t211 = sub i64 %t210, 1
  %t212 = mul i64 %t211, 1
  %t213 = add i64 0, %t212
  %t214 = getelementptr float, ptr %t5, i64 %t213
  store float 9.899999618530273e0, ptr %t214
  %t215 = sext i32 6 to i64
  %t216 = sub i64 %t215, 1
  %t217 = mul i64 %t216, 1
  %t218 = add i64 0, %t217
  %t219 = getelementptr float, ptr %t5, i64 %t218
  store float 1.100000023841858e0, ptr %t219
  %t220 = sext i32 7 to i64
  %t221 = sub i64 %t220, 1
  %t222 = mul i64 %t221, 1
  %t223 = add i64 0, %t222
  %t224 = getelementptr float, ptr %t5, i64 %t223
  store float 8.800000190734863e0, ptr %t224
  %t225 = sext i32 8 to i64
  %t226 = sub i64 %t225, 1
  %t227 = mul i64 %t226, 1
  %t228 = add i64 0, %t227
  %t229 = getelementptr float, ptr %t5, i64 %t228
  store float 7.599999904632568e0, ptr %t229
  %t230 = sext i32 9 to i64
  %t231 = sub i64 %t230, 1
  %t232 = mul i64 %t231, 1
  %t233 = add i64 0, %t232
  %t234 = getelementptr float, ptr %t5, i64 %t233
  store float 2.299999952316284e0, ptr %t234
  %t235 = sext i32 10 to i64
  %t236 = sub i64 %t235, 1
  %t237 = mul i64 %t236, 1
  %t238 = add i64 0, %t237
  %t239 = getelementptr float, ptr %t5, i64 %t238
  store float 1.0100000381469727e1, ptr %t239
  %t240 = sext i32 11 to i64
  %t241 = sub i64 %t240, 1
  %t242 = mul i64 %t241, 1
  %t243 = add i64 0, %t242
  %t244 = getelementptr float, ptr %t5, i64 %t243
  store float 3.4000000953674316e0, ptr %t244
  %t245 = sext i32 12 to i64
  %t246 = sub i64 %t245, 1
  %t247 = mul i64 %t246, 1
  %t248 = add i64 0, %t247
  %t249 = getelementptr float, ptr %t5, i64 %t248
  store float 5.599999904632568e0, ptr %t249
  %t250 = sext i32 13 to i64
  %t251 = sub i64 %t250, 1
  %t252 = mul i64 %t251, 1
  %t253 = add i64 0, %t252
  %t254 = getelementptr float, ptr %t5, i64 %t253
  store float 3.4900001525878906e1, ptr %t254
  %t255 = sext i32 14 to i64
  %t256 = sub i64 %t255, 1
  %t257 = mul i64 %t256, 1
  %t258 = add i64 0, %t257
  %t259 = getelementptr float, ptr %t5, i64 %t258
  store float 3.4800000190734863e0, ptr %t259
  %t260 = sext i32 15 to i64
  %t261 = sub i64 %t260, 1
  %t262 = mul i64 %t261, 1
  %t263 = add i64 0, %t262
  %t264 = getelementptr float, ptr %t5, i64 %t263
  store float 2.3799999237060547e1, ptr %t264
  %t265 = sext i32 1 to i64
  %t266 = sub i64 %t265, 1
  %t267 = mul i64 %t266, 1
  %t268 = add i64 0, %t267
  %t269 = mul i64 %t268, 4
  %t270 = getelementptr i8, ptr %t12, i64 %t269
  %t271 = alloca i8, i32 4
  %t272 = getelementptr i8, ptr %t271, i32 0
  store i8 65, ptr %t272
  %t273 = getelementptr i8, ptr %t271, i32 1
  store i8 65, ptr %t273
  %t274 = getelementptr i8, ptr %t271, i32 2
  store i8 65, ptr %t274
  %t275 = getelementptr i8, ptr %t271, i32 3
  store i8 65, ptr %t275
  %t276 = alloca i32
  store i32 0, ptr %t276
  br label %str_loop_cond0
str_loop_cond0:
  %t277 = load i32, ptr %t276
  %t278 = icmp slt i32 %t277, 4
  br i1 %t278, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t279 = icmp slt i32 %t277, 4
  br i1 %t279, label %str_copy2, label %str_pad3
str_copy2:
  %t280 = getelementptr i8, ptr %t271, i32 %t277
  %t281 = load i8, ptr %t280
  %t282 = getelementptr i8, ptr %t270, i32 %t277
  store i8 %t281, ptr %t282
  br label %str_loop_inc4
str_pad3:
  %t283 = getelementptr i8, ptr %t270, i32 %t277
  store i8 32, ptr %t283
  br label %str_loop_inc4
str_loop_inc4:
  %t284 = add i32 %t277, 1
  store i32 %t284, ptr %t276
  br label %str_loop_cond0
str_loop_end5:
  %t285 = sext i32 2 to i64
  %t286 = sub i64 %t285, 1
  %t287 = mul i64 %t286, 1
  %t288 = add i64 0, %t287
  %t289 = mul i64 %t288, 4
  %t290 = getelementptr i8, ptr %t12, i64 %t289
  %t291 = alloca i8, i32 4
  %t292 = getelementptr i8, ptr %t291, i32 0
  store i8 66, ptr %t292
  %t293 = getelementptr i8, ptr %t291, i32 1
  store i8 66, ptr %t293
  %t294 = getelementptr i8, ptr %t291, i32 2
  store i8 66, ptr %t294
  %t295 = getelementptr i8, ptr %t291, i32 3
  store i8 66, ptr %t295
  %t296 = alloca i32
  store i32 0, ptr %t296
  br label %str_loop_cond6
str_loop_cond6:
  %t297 = load i32, ptr %t296
  %t298 = icmp slt i32 %t297, 4
  br i1 %t298, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t299 = icmp slt i32 %t297, 4
  br i1 %t299, label %str_copy8, label %str_pad9
str_copy8:
  %t300 = getelementptr i8, ptr %t291, i32 %t297
  %t301 = load i8, ptr %t300
  %t302 = getelementptr i8, ptr %t290, i32 %t297
  store i8 %t301, ptr %t302
  br label %str_loop_inc10
str_pad9:
  %t303 = getelementptr i8, ptr %t290, i32 %t297
  store i8 32, ptr %t303
  br label %str_loop_inc10
str_loop_inc10:
  %t304 = add i32 %t297, 1
  store i32 %t304, ptr %t296
  br label %str_loop_cond6
str_loop_end11:
  %t305 = sext i32 3 to i64
  %t306 = sub i64 %t305, 1
  %t307 = mul i64 %t306, 1
  %t308 = add i64 0, %t307
  %t309 = mul i64 %t308, 4
  %t310 = getelementptr i8, ptr %t12, i64 %t309
  %t311 = alloca i8, i32 4
  %t312 = getelementptr i8, ptr %t311, i32 0
  store i8 67, ptr %t312
  %t313 = getelementptr i8, ptr %t311, i32 1
  store i8 67, ptr %t313
  %t314 = getelementptr i8, ptr %t311, i32 2
  store i8 67, ptr %t314
  %t315 = getelementptr i8, ptr %t311, i32 3
  store i8 67, ptr %t315
  %t316 = alloca i32
  store i32 0, ptr %t316
  br label %str_loop_cond12
str_loop_cond12:
  %t317 = load i32, ptr %t316
  %t318 = icmp slt i32 %t317, 4
  br i1 %t318, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t319 = icmp slt i32 %t317, 4
  br i1 %t319, label %str_copy14, label %str_pad15
str_copy14:
  %t320 = getelementptr i8, ptr %t311, i32 %t317
  %t321 = load i8, ptr %t320
  %t322 = getelementptr i8, ptr %t310, i32 %t317
  store i8 %t321, ptr %t322
  br label %str_loop_inc16
str_pad15:
  %t323 = getelementptr i8, ptr %t310, i32 %t317
  store i8 32, ptr %t323
  br label %str_loop_inc16
str_loop_inc16:
  %t324 = add i32 %t317, 1
  store i32 %t324, ptr %t316
  br label %str_loop_cond12
str_loop_end17:
  %t325 = sext i32 4 to i64
  %t326 = sub i64 %t325, 1
  %t327 = mul i64 %t326, 1
  %t328 = add i64 0, %t327
  %t329 = mul i64 %t328, 4
  %t330 = getelementptr i8, ptr %t12, i64 %t329
  %t331 = alloca i8, i32 4
  %t332 = getelementptr i8, ptr %t331, i32 0
  store i8 68, ptr %t332
  %t333 = getelementptr i8, ptr %t331, i32 1
  store i8 68, ptr %t333
  %t334 = getelementptr i8, ptr %t331, i32 2
  store i8 68, ptr %t334
  %t335 = getelementptr i8, ptr %t331, i32 3
  store i8 68, ptr %t335
  %t336 = alloca i32
  store i32 0, ptr %t336
  br label %str_loop_cond18
str_loop_cond18:
  %t337 = load i32, ptr %t336
  %t338 = icmp slt i32 %t337, 4
  br i1 %t338, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t339 = icmp slt i32 %t337, 4
  br i1 %t339, label %str_copy20, label %str_pad21
str_copy20:
  %t340 = getelementptr i8, ptr %t331, i32 %t337
  %t341 = load i8, ptr %t340
  %t342 = getelementptr i8, ptr %t330, i32 %t337
  store i8 %t341, ptr %t342
  br label %str_loop_inc22
str_pad21:
  %t343 = getelementptr i8, ptr %t330, i32 %t337
  store i8 32, ptr %t343
  br label %str_loop_inc22
str_loop_inc22:
  %t344 = add i32 %t337, 1
  store i32 %t344, ptr %t336
  br label %str_loop_cond18
str_loop_end23:
  %t345 = sext i32 5 to i64
  %t346 = sub i64 %t345, 1
  %t347 = mul i64 %t346, 1
  %t348 = add i64 0, %t347
  %t349 = mul i64 %t348, 4
  %t350 = getelementptr i8, ptr %t12, i64 %t349
  %t351 = alloca i8, i32 4
  %t352 = getelementptr i8, ptr %t351, i32 0
  store i8 69, ptr %t352
  %t353 = getelementptr i8, ptr %t351, i32 1
  store i8 68, ptr %t353
  %t354 = getelementptr i8, ptr %t351, i32 2
  store i8 70, ptr %t354
  %t355 = getelementptr i8, ptr %t351, i32 3
  store i8 71, ptr %t355
  %t356 = alloca i32
  store i32 0, ptr %t356
  br label %str_loop_cond24
str_loop_cond24:
  %t357 = load i32, ptr %t356
  %t358 = icmp slt i32 %t357, 4
  br i1 %t358, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t359 = icmp slt i32 %t357, 4
  br i1 %t359, label %str_copy26, label %str_pad27
str_copy26:
  %t360 = getelementptr i8, ptr %t351, i32 %t357
  %t361 = load i8, ptr %t360
  %t362 = getelementptr i8, ptr %t350, i32 %t357
  store i8 %t361, ptr %t362
  br label %str_loop_inc28
str_pad27:
  %t363 = getelementptr i8, ptr %t350, i32 %t357
  store i8 32, ptr %t363
  br label %str_loop_inc28
str_loop_inc28:
  %t364 = add i32 %t357, 1
  store i32 %t364, ptr %t356
  br label %str_loop_cond24
str_loop_end29:
  %t365 = sext i32 6 to i64
  %t366 = sub i64 %t365, 1
  %t367 = mul i64 %t366, 1
  %t368 = add i64 0, %t367
  %t369 = mul i64 %t368, 4
  %t370 = getelementptr i8, ptr %t12, i64 %t369
  %t371 = alloca i8, i32 4
  %t372 = getelementptr i8, ptr %t371, i32 0
  store i8 74, ptr %t372
  %t373 = getelementptr i8, ptr %t371, i32 1
  store i8 76, ptr %t373
  %t374 = getelementptr i8, ptr %t371, i32 2
  store i8 75, ptr %t374
  %t375 = getelementptr i8, ptr %t371, i32 3
  store i8 68, ptr %t375
  %t376 = alloca i32
  store i32 0, ptr %t376
  br label %str_loop_cond30
str_loop_cond30:
  %t377 = load i32, ptr %t376
  %t378 = icmp slt i32 %t377, 4
  br i1 %t378, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t379 = icmp slt i32 %t377, 4
  br i1 %t379, label %str_copy32, label %str_pad33
str_copy32:
  %t380 = getelementptr i8, ptr %t371, i32 %t377
  %t381 = load i8, ptr %t380
  %t382 = getelementptr i8, ptr %t370, i32 %t377
  store i8 %t381, ptr %t382
  br label %str_loop_inc34
str_pad33:
  %t383 = getelementptr i8, ptr %t370, i32 %t377
  store i8 32, ptr %t383
  br label %str_loop_inc34
str_loop_inc34:
  %t384 = add i32 %t377, 1
  store i32 %t384, ptr %t376
  br label %str_loop_cond30
str_loop_end35:
  %t385 = sext i32 7 to i64
  %t386 = sub i64 %t385, 1
  %t387 = mul i64 %t386, 1
  %t388 = add i64 0, %t387
  %t389 = mul i64 %t388, 4
  %t390 = getelementptr i8, ptr %t12, i64 %t389
  %t391 = alloca i8, i32 4
  %t392 = getelementptr i8, ptr %t391, i32 0
  store i8 67, ptr %t392
  %t393 = getelementptr i8, ptr %t391, i32 1
  store i8 68, ptr %t393
  %t394 = getelementptr i8, ptr %t391, i32 2
  store i8 70, ptr %t394
  %t395 = getelementptr i8, ptr %t391, i32 3
  store i8 69, ptr %t395
  %t396 = alloca i32
  store i32 0, ptr %t396
  br label %str_loop_cond36
str_loop_cond36:
  %t397 = load i32, ptr %t396
  %t398 = icmp slt i32 %t397, 4
  br i1 %t398, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t399 = icmp slt i32 %t397, 4
  br i1 %t399, label %str_copy38, label %str_pad39
str_copy38:
  %t400 = getelementptr i8, ptr %t391, i32 %t397
  %t401 = load i8, ptr %t400
  %t402 = getelementptr i8, ptr %t390, i32 %t397
  store i8 %t401, ptr %t402
  br label %str_loop_inc40
str_pad39:
  %t403 = getelementptr i8, ptr %t390, i32 %t397
  store i8 32, ptr %t403
  br label %str_loop_inc40
str_loop_inc40:
  %t404 = add i32 %t397, 1
  store i32 %t404, ptr %t396
  br label %str_loop_cond36
str_loop_end41:
  %t405 = sext i32 8 to i64
  %t406 = sub i64 %t405, 1
  %t407 = mul i64 %t406, 1
  %t408 = add i64 0, %t407
  %t409 = mul i64 %t408, 4
  %t410 = getelementptr i8, ptr %t12, i64 %t409
  %t411 = alloca i8, i32 4
  %t412 = getelementptr i8, ptr %t411, i32 0
  store i8 76, ptr %t412
  %t413 = getelementptr i8, ptr %t411, i32 1
  store i8 75, ptr %t413
  %t414 = getelementptr i8, ptr %t411, i32 2
  store i8 74, ptr %t414
  %t415 = getelementptr i8, ptr %t411, i32 3
  store i8 72, ptr %t415
  %t416 = alloca i32
  store i32 0, ptr %t416
  br label %str_loop_cond42
str_loop_cond42:
  %t417 = load i32, ptr %t416
  %t418 = icmp slt i32 %t417, 4
  br i1 %t418, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t419 = icmp slt i32 %t417, 4
  br i1 %t419, label %str_copy44, label %str_pad45
str_copy44:
  %t420 = getelementptr i8, ptr %t411, i32 %t417
  %t421 = load i8, ptr %t420
  %t422 = getelementptr i8, ptr %t410, i32 %t417
  store i8 %t421, ptr %t422
  br label %str_loop_inc46
str_pad45:
  %t423 = getelementptr i8, ptr %t410, i32 %t417
  store i8 32, ptr %t423
  br label %str_loop_inc46
str_loop_inc46:
  %t424 = add i32 %t417, 1
  store i32 %t424, ptr %t416
  br label %str_loop_cond42
str_loop_end47:
  %t425 = sext i32 9 to i64
  %t426 = sub i64 %t425, 1
  %t427 = mul i64 %t426, 1
  %t428 = add i64 0, %t427
  %t429 = mul i64 %t428, 4
  %t430 = getelementptr i8, ptr %t12, i64 %t429
  %t431 = alloca i8, i32 4
  %t432 = getelementptr i8, ptr %t431, i32 0
  store i8 74, ptr %t432
  %t433 = getelementptr i8, ptr %t431, i32 1
  store i8 72, ptr %t433
  %t434 = getelementptr i8, ptr %t431, i32 2
  store i8 71, ptr %t434
  %t435 = getelementptr i8, ptr %t431, i32 3
  store i8 70, ptr %t435
  %t436 = alloca i32
  store i32 0, ptr %t436
  br label %str_loop_cond48
str_loop_cond48:
  %t437 = load i32, ptr %t436
  %t438 = icmp slt i32 %t437, 4
  br i1 %t438, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t439 = icmp slt i32 %t437, 4
  br i1 %t439, label %str_copy50, label %str_pad51
str_copy50:
  %t440 = getelementptr i8, ptr %t431, i32 %t437
  %t441 = load i8, ptr %t440
  %t442 = getelementptr i8, ptr %t430, i32 %t437
  store i8 %t441, ptr %t442
  br label %str_loop_inc52
str_pad51:
  %t443 = getelementptr i8, ptr %t430, i32 %t437
  store i8 32, ptr %t443
  br label %str_loop_inc52
str_loop_inc52:
  %t444 = add i32 %t437, 1
  store i32 %t444, ptr %t436
  br label %str_loop_cond48
str_loop_end53:
  %t445 = sext i32 10 to i64
  %t446 = sub i64 %t445, 1
  %t447 = mul i64 %t446, 1
  %t448 = add i64 0, %t447
  %t449 = mul i64 %t448, 4
  %t450 = getelementptr i8, ptr %t12, i64 %t449
  %t451 = alloca i8, i32 4
  %t452 = getelementptr i8, ptr %t451, i32 0
  store i8 76, ptr %t452
  %t453 = getelementptr i8, ptr %t451, i32 1
  store i8 76, ptr %t453
  %t454 = getelementptr i8, ptr %t451, i32 2
  store i8 76, ptr %t454
  %t455 = getelementptr i8, ptr %t451, i32 3
  store i8 76, ptr %t455
  %t456 = alloca i32
  store i32 0, ptr %t456
  br label %str_loop_cond54
str_loop_cond54:
  %t457 = load i32, ptr %t456
  %t458 = icmp slt i32 %t457, 4
  br i1 %t458, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t459 = icmp slt i32 %t457, 4
  br i1 %t459, label %str_copy56, label %str_pad57
str_copy56:
  %t460 = getelementptr i8, ptr %t451, i32 %t457
  %t461 = load i8, ptr %t460
  %t462 = getelementptr i8, ptr %t450, i32 %t457
  store i8 %t461, ptr %t462
  br label %str_loop_inc58
str_pad57:
  %t463 = getelementptr i8, ptr %t450, i32 %t457
  store i8 32, ptr %t463
  br label %str_loop_inc58
str_loop_inc58:
  %t464 = add i32 %t457, 1
  store i32 %t464, ptr %t456
  br label %str_loop_cond54
str_loop_end59:
  %t465 = sext i32 1 to i64
  %t466 = sub i64 %t465, 1
  %t467 = mul i64 %t466, 1
  %t468 = add i64 0, %t467
  %t469 = mul i64 %t468, 4
  %t470 = getelementptr i8, ptr %t13, i64 %t469
  %t471 = alloca i8, i32 4
  %t472 = getelementptr i8, ptr %t471, i32 0
  store i8 72, ptr %t472
  %t473 = getelementptr i8, ptr %t471, i32 1
  store i8 68, ptr %t473
  %t474 = getelementptr i8, ptr %t471, i32 2
  store i8 70, ptr %t474
  %t475 = getelementptr i8, ptr %t471, i32 3
  store i8 75, ptr %t475
  %t476 = alloca i32
  store i32 0, ptr %t476
  br label %str_loop_cond60
str_loop_cond60:
  %t477 = load i32, ptr %t476
  %t478 = icmp slt i32 %t477, 4
  br i1 %t478, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t479 = icmp slt i32 %t477, 4
  br i1 %t479, label %str_copy62, label %str_pad63
str_copy62:
  %t480 = getelementptr i8, ptr %t471, i32 %t477
  %t481 = load i8, ptr %t480
  %t482 = getelementptr i8, ptr %t470, i32 %t477
  store i8 %t481, ptr %t482
  br label %str_loop_inc64
str_pad63:
  %t483 = getelementptr i8, ptr %t470, i32 %t477
  store i8 32, ptr %t483
  br label %str_loop_inc64
str_loop_inc64:
  %t484 = add i32 %t477, 1
  store i32 %t484, ptr %t476
  br label %str_loop_cond60
str_loop_end65:
  %t485 = sext i32 2 to i64
  %t486 = sub i64 %t485, 1
  %t487 = mul i64 %t486, 1
  %t488 = add i64 0, %t487
  %t489 = mul i64 %t488, 4
  %t490 = getelementptr i8, ptr %t13, i64 %t489
  %t491 = alloca i8, i32 4
  %t492 = getelementptr i8, ptr %t491, i32 0
  store i8 76, ptr %t492
  %t493 = getelementptr i8, ptr %t491, i32 1
  store i8 75, ptr %t493
  %t494 = getelementptr i8, ptr %t491, i32 2
  store i8 74, ptr %t494
  %t495 = getelementptr i8, ptr %t491, i32 3
  store i8 72, ptr %t495
  %t496 = alloca i32
  store i32 0, ptr %t496
  br label %str_loop_cond66
str_loop_cond66:
  %t497 = load i32, ptr %t496
  %t498 = icmp slt i32 %t497, 4
  br i1 %t498, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t499 = icmp slt i32 %t497, 4
  br i1 %t499, label %str_copy68, label %str_pad69
str_copy68:
  %t500 = getelementptr i8, ptr %t491, i32 %t497
  %t501 = load i8, ptr %t500
  %t502 = getelementptr i8, ptr %t490, i32 %t497
  store i8 %t501, ptr %t502
  br label %str_loop_inc70
str_pad69:
  %t503 = getelementptr i8, ptr %t490, i32 %t497
  store i8 32, ptr %t503
  br label %str_loop_inc70
str_loop_inc70:
  %t504 = add i32 %t497, 1
  store i32 %t504, ptr %t496
  br label %str_loop_cond66
str_loop_end71:
  %t505 = sext i32 3 to i64
  %t506 = sub i64 %t505, 1
  %t507 = mul i64 %t506, 1
  %t508 = add i64 0, %t507
  %t509 = mul i64 %t508, 4
  %t510 = getelementptr i8, ptr %t13, i64 %t509
  %t511 = alloca i8, i32 4
  %t512 = getelementptr i8, ptr %t511, i32 0
  store i8 65, ptr %t512
  %t513 = getelementptr i8, ptr %t511, i32 1
  store i8 83, ptr %t513
  %t514 = getelementptr i8, ptr %t511, i32 2
  store i8 68, ptr %t514
  %t515 = getelementptr i8, ptr %t511, i32 3
  store i8 70, ptr %t515
  %t516 = alloca i32
  store i32 0, ptr %t516
  br label %str_loop_cond72
str_loop_cond72:
  %t517 = load i32, ptr %t516
  %t518 = icmp slt i32 %t517, 4
  br i1 %t518, label %str_loop_body73, label %str_loop_end77
str_loop_body73:
  %t519 = icmp slt i32 %t517, 4
  br i1 %t519, label %str_copy74, label %str_pad75
str_copy74:
  %t520 = getelementptr i8, ptr %t511, i32 %t517
  %t521 = load i8, ptr %t520
  %t522 = getelementptr i8, ptr %t510, i32 %t517
  store i8 %t521, ptr %t522
  br label %str_loop_inc76
str_pad75:
  %t523 = getelementptr i8, ptr %t510, i32 %t517
  store i8 32, ptr %t523
  br label %str_loop_inc76
str_loop_inc76:
  %t524 = add i32 %t517, 1
  store i32 %t524, ptr %t516
  br label %str_loop_cond72
str_loop_end77:
  %t525 = sext i32 4 to i64
  %t526 = sub i64 %t525, 1
  %t527 = mul i64 %t526, 1
  %t528 = add i64 0, %t527
  %t529 = mul i64 %t528, 4
  %t530 = getelementptr i8, ptr %t13, i64 %t529
  %t531 = alloca i8, i32 4
  %t532 = getelementptr i8, ptr %t531, i32 0
  store i8 76, ptr %t532
  %t533 = getelementptr i8, ptr %t531, i32 1
  store i8 75, ptr %t533
  %t534 = getelementptr i8, ptr %t531, i32 2
  store i8 74, ptr %t534
  %t535 = getelementptr i8, ptr %t531, i32 3
  store i8 72, ptr %t535
  %t536 = alloca i32
  store i32 0, ptr %t536
  br label %str_loop_cond78
str_loop_cond78:
  %t537 = load i32, ptr %t536
  %t538 = icmp slt i32 %t537, 4
  br i1 %t538, label %str_loop_body79, label %str_loop_end83
str_loop_body79:
  %t539 = icmp slt i32 %t537, 4
  br i1 %t539, label %str_copy80, label %str_pad81
str_copy80:
  %t540 = getelementptr i8, ptr %t531, i32 %t537
  %t541 = load i8, ptr %t540
  %t542 = getelementptr i8, ptr %t530, i32 %t537
  store i8 %t541, ptr %t542
  br label %str_loop_inc82
str_pad81:
  %t543 = getelementptr i8, ptr %t530, i32 %t537
  store i8 32, ptr %t543
  br label %str_loop_inc82
str_loop_inc82:
  %t544 = add i32 %t537, 1
  store i32 %t544, ptr %t536
  br label %str_loop_cond78
str_loop_end83:
  %t545 = sext i32 5 to i64
  %t546 = sub i64 %t545, 1
  %t547 = mul i64 %t546, 1
  %t548 = add i64 0, %t547
  %t549 = mul i64 %t548, 4
  %t550 = getelementptr i8, ptr %t13, i64 %t549
  %t551 = alloca i8, i32 4
  %t552 = getelementptr i8, ptr %t551, i32 0
  store i8 88, ptr %t552
  %t553 = getelementptr i8, ptr %t551, i32 1
  store i8 77, ptr %t553
  %t554 = getelementptr i8, ptr %t551, i32 2
  store i8 78, ptr %t554
  %t555 = getelementptr i8, ptr %t551, i32 3
  store i8 67, ptr %t555
  %t556 = alloca i32
  store i32 0, ptr %t556
  br label %str_loop_cond84
str_loop_cond84:
  %t557 = load i32, ptr %t556
  %t558 = icmp slt i32 %t557, 4
  br i1 %t558, label %str_loop_body85, label %str_loop_end89
str_loop_body85:
  %t559 = icmp slt i32 %t557, 4
  br i1 %t559, label %str_copy86, label %str_pad87
str_copy86:
  %t560 = getelementptr i8, ptr %t551, i32 %t557
  %t561 = load i8, ptr %t560
  %t562 = getelementptr i8, ptr %t550, i32 %t557
  store i8 %t561, ptr %t562
  br label %str_loop_inc88
str_pad87:
  %t563 = getelementptr i8, ptr %t550, i32 %t557
  store i8 32, ptr %t563
  br label %str_loop_inc88
str_loop_inc88:
  %t564 = add i32 %t557, 1
  store i32 %t564, ptr %t556
  br label %str_loop_cond84
str_loop_end89:
  %t565 = sext i32 6 to i64
  %t566 = sub i64 %t565, 1
  %t567 = mul i64 %t566, 1
  %t568 = add i64 0, %t567
  %t569 = mul i64 %t568, 4
  %t570 = getelementptr i8, ptr %t13, i64 %t569
  %t571 = alloca i8, i32 4
  %t572 = getelementptr i8, ptr %t571, i32 0
  store i8 65, ptr %t572
  %t573 = getelementptr i8, ptr %t571, i32 1
  store i8 76, ptr %t573
  %t574 = getelementptr i8, ptr %t571, i32 2
  store i8 88, ptr %t574
  %t575 = getelementptr i8, ptr %t571, i32 3
  store i8 77, ptr %t575
  %t576 = alloca i32
  store i32 0, ptr %t576
  br label %str_loop_cond90
str_loop_cond90:
  %t577 = load i32, ptr %t576
  %t578 = icmp slt i32 %t577, 4
  br i1 %t578, label %str_loop_body91, label %str_loop_end95
str_loop_body91:
  %t579 = icmp slt i32 %t577, 4
  br i1 %t579, label %str_copy92, label %str_pad93
str_copy92:
  %t580 = getelementptr i8, ptr %t571, i32 %t577
  %t581 = load i8, ptr %t580
  %t582 = getelementptr i8, ptr %t570, i32 %t577
  store i8 %t581, ptr %t582
  br label %str_loop_inc94
str_pad93:
  %t583 = getelementptr i8, ptr %t570, i32 %t577
  store i8 32, ptr %t583
  br label %str_loop_inc94
str_loop_inc94:
  %t584 = add i32 %t577, 1
  store i32 %t584, ptr %t576
  br label %str_loop_cond90
str_loop_end95:
  %t585 = sext i32 7 to i64
  %t586 = sub i64 %t585, 1
  %t587 = mul i64 %t586, 1
  %t588 = add i64 0, %t587
  %t589 = mul i64 %t588, 4
  %t590 = getelementptr i8, ptr %t13, i64 %t589
  %t591 = alloca i8, i32 4
  %t592 = getelementptr i8, ptr %t591, i32 0
  store i8 73, ptr %t592
  %t593 = getelementptr i8, ptr %t591, i32 1
  store i8 69, ptr %t593
  %t594 = getelementptr i8, ptr %t591, i32 2
  store i8 79, ptr %t594
  %t595 = getelementptr i8, ptr %t591, i32 3
  store i8 87, ptr %t595
  %t596 = alloca i32
  store i32 0, ptr %t596
  br label %str_loop_cond96
str_loop_cond96:
  %t597 = load i32, ptr %t596
  %t598 = icmp slt i32 %t597, 4
  br i1 %t598, label %str_loop_body97, label %str_loop_end101
str_loop_body97:
  %t599 = icmp slt i32 %t597, 4
  br i1 %t599, label %str_copy98, label %str_pad99
str_copy98:
  %t600 = getelementptr i8, ptr %t591, i32 %t597
  %t601 = load i8, ptr %t600
  %t602 = getelementptr i8, ptr %t590, i32 %t597
  store i8 %t601, ptr %t602
  br label %str_loop_inc100
str_pad99:
  %t603 = getelementptr i8, ptr %t590, i32 %t597
  store i8 32, ptr %t603
  br label %str_loop_inc100
str_loop_inc100:
  %t604 = add i32 %t597, 1
  store i32 %t604, ptr %t596
  br label %str_loop_cond96
str_loop_end101:
  %t605 = sext i32 8 to i64
  %t606 = sub i64 %t605, 1
  %t607 = mul i64 %t606, 1
  %t608 = add i64 0, %t607
  %t609 = mul i64 %t608, 4
  %t610 = getelementptr i8, ptr %t13, i64 %t609
  %t611 = alloca i8, i32 4
  %t612 = getelementptr i8, ptr %t611, i32 0
  store i8 73, ptr %t612
  %t613 = getelementptr i8, ptr %t611, i32 1
  store i8 69, ptr %t613
  %t614 = getelementptr i8, ptr %t611, i32 2
  store i8 82, ptr %t614
  %t615 = getelementptr i8, ptr %t611, i32 3
  store i8 85, ptr %t615
  %t616 = alloca i32
  store i32 0, ptr %t616
  br label %str_loop_cond102
str_loop_cond102:
  %t617 = load i32, ptr %t616
  %t618 = icmp slt i32 %t617, 4
  br i1 %t618, label %str_loop_body103, label %str_loop_end107
str_loop_body103:
  %t619 = icmp slt i32 %t617, 4
  br i1 %t619, label %str_copy104, label %str_pad105
str_copy104:
  %t620 = getelementptr i8, ptr %t611, i32 %t617
  %t621 = load i8, ptr %t620
  %t622 = getelementptr i8, ptr %t610, i32 %t617
  store i8 %t621, ptr %t622
  br label %str_loop_inc106
str_pad105:
  %t623 = getelementptr i8, ptr %t610, i32 %t617
  store i8 32, ptr %t623
  br label %str_loop_inc106
str_loop_inc106:
  %t624 = add i32 %t617, 1
  store i32 %t624, ptr %t616
  br label %str_loop_cond102
str_loop_end107:
  %t625 = sext i32 9 to i64
  %t626 = sub i64 %t625, 1
  %t627 = mul i64 %t626, 1
  %t628 = add i64 0, %t627
  %t629 = mul i64 %t628, 4
  %t630 = getelementptr i8, ptr %t13, i64 %t629
  %t631 = alloca i8, i32 4
  %t632 = getelementptr i8, ptr %t631, i32 0
  store i8 68, ptr %t632
  %t633 = getelementptr i8, ptr %t631, i32 1
  store i8 74, ptr %t633
  %t634 = getelementptr i8, ptr %t631, i32 2
  store i8 78, ptr %t634
  %t635 = getelementptr i8, ptr %t631, i32 3
  store i8 67, ptr %t635
  %t636 = alloca i32
  store i32 0, ptr %t636
  br label %str_loop_cond108
str_loop_cond108:
  %t637 = load i32, ptr %t636
  %t638 = icmp slt i32 %t637, 4
  br i1 %t638, label %str_loop_body109, label %str_loop_end113
str_loop_body109:
  %t639 = icmp slt i32 %t637, 4
  br i1 %t639, label %str_copy110, label %str_pad111
str_copy110:
  %t640 = getelementptr i8, ptr %t631, i32 %t637
  %t641 = load i8, ptr %t640
  %t642 = getelementptr i8, ptr %t630, i32 %t637
  store i8 %t641, ptr %t642
  br label %str_loop_inc112
str_pad111:
  %t643 = getelementptr i8, ptr %t630, i32 %t637
  store i8 32, ptr %t643
  br label %str_loop_inc112
str_loop_inc112:
  %t644 = add i32 %t637, 1
  store i32 %t644, ptr %t636
  br label %str_loop_cond108
str_loop_end113:
  %t645 = sext i32 10 to i64
  %t646 = sub i64 %t645, 1
  %t647 = mul i64 %t646, 1
  %t648 = add i64 0, %t647
  %t649 = mul i64 %t648, 4
  %t650 = getelementptr i8, ptr %t13, i64 %t649
  %t651 = alloca i8, i32 4
  %t652 = getelementptr i8, ptr %t651, i32 0
  store i8 68, ptr %t652
  %t653 = getelementptr i8, ptr %t651, i32 1
  store i8 74, ptr %t653
  %t654 = getelementptr i8, ptr %t651, i32 2
  store i8 65, ptr %t654
  %t655 = getelementptr i8, ptr %t651, i32 3
  store i8 76, ptr %t655
  %t656 = alloca i32
  store i32 0, ptr %t656
  br label %str_loop_cond114
str_loop_cond114:
  %t657 = load i32, ptr %t656
  %t658 = icmp slt i32 %t657, 4
  br i1 %t658, label %str_loop_body115, label %str_loop_end119
str_loop_body115:
  %t659 = icmp slt i32 %t657, 4
  br i1 %t659, label %str_copy116, label %str_pad117
str_copy116:
  %t660 = getelementptr i8, ptr %t651, i32 %t657
  %t661 = load i8, ptr %t660
  %t662 = getelementptr i8, ptr %t650, i32 %t657
  store i8 %t661, ptr %t662
  br label %str_loop_inc118
str_pad117:
  %t663 = getelementptr i8, ptr %t650, i32 %t657
  store i8 32, ptr %t663
  br label %str_loop_inc118
str_loop_inc118:
  %t664 = add i32 %t657, 1
  store i32 %t664, ptr %t656
  br label %str_loop_cond114
str_loop_end119:
  %t665 = sext i32 11 to i64
  %t666 = sub i64 %t665, 1
  %t667 = mul i64 %t666, 1
  %t668 = add i64 0, %t667
  %t669 = mul i64 %t668, 4
  %t670 = getelementptr i8, ptr %t13, i64 %t669
  %t671 = alloca i8, i32 4
  %t672 = getelementptr i8, ptr %t671, i32 0
  store i8 75, ptr %t672
  %t673 = getelementptr i8, ptr %t671, i32 1
  store i8 68, ptr %t673
  %t674 = getelementptr i8, ptr %t671, i32 2
  store i8 70, ptr %t674
  %t675 = getelementptr i8, ptr %t671, i32 3
  store i8 74, ptr %t675
  %t676 = alloca i32
  store i32 0, ptr %t676
  br label %str_loop_cond120
str_loop_cond120:
  %t677 = load i32, ptr %t676
  %t678 = icmp slt i32 %t677, 4
  br i1 %t678, label %str_loop_body121, label %str_loop_end125
str_loop_body121:
  %t679 = icmp slt i32 %t677, 4
  br i1 %t679, label %str_copy122, label %str_pad123
str_copy122:
  %t680 = getelementptr i8, ptr %t671, i32 %t677
  %t681 = load i8, ptr %t680
  %t682 = getelementptr i8, ptr %t670, i32 %t677
  store i8 %t681, ptr %t682
  br label %str_loop_inc124
str_pad123:
  %t683 = getelementptr i8, ptr %t670, i32 %t677
  store i8 32, ptr %t683
  br label %str_loop_inc124
str_loop_inc124:
  %t684 = add i32 %t677, 1
  store i32 %t684, ptr %t676
  br label %str_loop_cond120
str_loop_end125:
  %t685 = sext i32 12 to i64
  %t686 = sub i64 %t685, 1
  %t687 = mul i64 %t686, 1
  %t688 = add i64 0, %t687
  %t689 = mul i64 %t688, 4
  %t690 = getelementptr i8, ptr %t13, i64 %t689
  %t691 = alloca i8, i32 4
  %t692 = getelementptr i8, ptr %t691, i32 0
  store i8 65, ptr %t692
  %t693 = getelementptr i8, ptr %t691, i32 1
  store i8 66, ptr %t693
  %t694 = getelementptr i8, ptr %t691, i32 2
  store i8 67, ptr %t694
  %t695 = getelementptr i8, ptr %t691, i32 3
  store i8 68, ptr %t695
  %t696 = alloca i32
  store i32 0, ptr %t696
  br label %str_loop_cond126
str_loop_cond126:
  %t697 = load i32, ptr %t696
  %t698 = icmp slt i32 %t697, 4
  br i1 %t698, label %str_loop_body127, label %str_loop_end131
str_loop_body127:
  %t699 = icmp slt i32 %t697, 4
  br i1 %t699, label %str_copy128, label %str_pad129
str_copy128:
  %t700 = getelementptr i8, ptr %t691, i32 %t697
  %t701 = load i8, ptr %t700
  %t702 = getelementptr i8, ptr %t690, i32 %t697
  store i8 %t701, ptr %t702
  br label %str_loop_inc130
str_pad129:
  %t703 = getelementptr i8, ptr %t690, i32 %t697
  store i8 32, ptr %t703
  br label %str_loop_inc130
str_loop_inc130:
  %t704 = add i32 %t697, 1
  store i32 %t704, ptr %t696
  br label %str_loop_cond126
str_loop_end131:
  %t705 = sext i32 13 to i64
  %t706 = sub i64 %t705, 1
  %t707 = mul i64 %t706, 1
  %t708 = add i64 0, %t707
  %t709 = mul i64 %t708, 4
  %t710 = getelementptr i8, ptr %t13, i64 %t709
  %t711 = alloca i8, i32 4
  %t712 = getelementptr i8, ptr %t711, i32 0
  store i8 65, ptr %t712
  %t713 = getelementptr i8, ptr %t711, i32 1
  store i8 83, ptr %t713
  %t714 = getelementptr i8, ptr %t711, i32 2
  store i8 68, ptr %t714
  %t715 = getelementptr i8, ptr %t711, i32 3
  store i8 70, ptr %t715
  %t716 = alloca i32
  store i32 0, ptr %t716
  br label %str_loop_cond132
str_loop_cond132:
  %t717 = load i32, ptr %t716
  %t718 = icmp slt i32 %t717, 4
  br i1 %t718, label %str_loop_body133, label %str_loop_end137
str_loop_body133:
  %t719 = icmp slt i32 %t717, 4
  br i1 %t719, label %str_copy134, label %str_pad135
str_copy134:
  %t720 = getelementptr i8, ptr %t711, i32 %t717
  %t721 = load i8, ptr %t720
  %t722 = getelementptr i8, ptr %t710, i32 %t717
  store i8 %t721, ptr %t722
  br label %str_loop_inc136
str_pad135:
  %t723 = getelementptr i8, ptr %t710, i32 %t717
  store i8 32, ptr %t723
  br label %str_loop_inc136
str_loop_inc136:
  %t724 = add i32 %t717, 1
  store i32 %t724, ptr %t716
  br label %str_loop_cond132
str_loop_end137:
  %t725 = sext i32 14 to i64
  %t726 = sub i64 %t725, 1
  %t727 = mul i64 %t726, 1
  %t728 = add i64 0, %t727
  %t729 = mul i64 %t728, 4
  %t730 = getelementptr i8, ptr %t13, i64 %t729
  %t731 = alloca i8, i32 4
  %t732 = getelementptr i8, ptr %t731, i32 0
  store i8 71, ptr %t732
  %t733 = getelementptr i8, ptr %t731, i32 1
  store i8 72, ptr %t733
  %t734 = getelementptr i8, ptr %t731, i32 2
  store i8 74, ptr %t734
  %t735 = getelementptr i8, ptr %t731, i32 3
  store i8 75, ptr %t735
  %t736 = alloca i32
  store i32 0, ptr %t736
  br label %str_loop_cond138
str_loop_cond138:
  %t737 = load i32, ptr %t736
  %t738 = icmp slt i32 %t737, 4
  br i1 %t738, label %str_loop_body139, label %str_loop_end143
str_loop_body139:
  %t739 = icmp slt i32 %t737, 4
  br i1 %t739, label %str_copy140, label %str_pad141
str_copy140:
  %t740 = getelementptr i8, ptr %t731, i32 %t737
  %t741 = load i8, ptr %t740
  %t742 = getelementptr i8, ptr %t730, i32 %t737
  store i8 %t741, ptr %t742
  br label %str_loop_inc142
str_pad141:
  %t743 = getelementptr i8, ptr %t730, i32 %t737
  store i8 32, ptr %t743
  br label %str_loop_inc142
str_loop_inc142:
  %t744 = add i32 %t737, 1
  store i32 %t744, ptr %t736
  br label %str_loop_cond138
str_loop_end143:
  %t745 = sext i32 15 to i64
  %t746 = sub i64 %t745, 1
  %t747 = mul i64 %t746, 1
  %t748 = add i64 0, %t747
  %t749 = mul i64 %t748, 4
  %t750 = getelementptr i8, ptr %t13, i64 %t749
  %t751 = alloca i8, i32 4
  %t752 = getelementptr i8, ptr %t751, i32 0
  store i8 81, ptr %t752
  %t753 = getelementptr i8, ptr %t751, i32 1
  store i8 87, ptr %t753
  %t754 = getelementptr i8, ptr %t751, i32 2
  store i8 69, ptr %t754
  %t755 = getelementptr i8, ptr %t751, i32 3
  store i8 82, ptr %t755
  %t756 = alloca i32
  store i32 0, ptr %t756
  br label %str_loop_cond144
str_loop_cond144:
  %t757 = load i32, ptr %t756
  %t758 = icmp slt i32 %t757, 4
  br i1 %t758, label %str_loop_body145, label %str_loop_end149
str_loop_body145:
  %t759 = icmp slt i32 %t757, 4
  br i1 %t759, label %str_copy146, label %str_pad147
str_copy146:
  %t760 = getelementptr i8, ptr %t751, i32 %t757
  %t761 = load i8, ptr %t760
  %t762 = getelementptr i8, ptr %t750, i32 %t757
  store i8 %t761, ptr %t762
  br label %str_loop_inc148
str_pad147:
  %t763 = getelementptr i8, ptr %t750, i32 %t757
  store i8 32, ptr %t763
  br label %str_loop_inc148
str_loop_inc148:
  %t764 = add i32 %t757, 1
  store i32 %t764, ptr %t756
  br label %str_loop_cond144
str_loop_end149:
  %t765 = sext i32 1 to i64
  %t766 = sub i64 %t765, 1
  %t767 = mul i64 %t766, 1
  %t768 = add i64 0, %t767
  %t769 = getelementptr i32, ptr %t6, i64 %t768
  %t770 = zext i1 1 to i32
  store i32 %t770, ptr %t769
  %t771 = sext i32 2 to i64
  %t772 = sub i64 %t771, 1
  %t773 = mul i64 %t772, 1
  %t774 = add i64 0, %t773
  %t775 = getelementptr i32, ptr %t6, i64 %t774
  %t776 = zext i1 0 to i32
  store i32 %t776, ptr %t775
  %t777 = sext i32 3 to i64
  %t778 = sub i64 %t777, 1
  %t779 = mul i64 %t778, 1
  %t780 = add i64 0, %t779
  %t781 = getelementptr i32, ptr %t6, i64 %t780
  %t782 = zext i1 1 to i32
  store i32 %t782, ptr %t781
  %t783 = sext i32 4 to i64
  %t784 = sub i64 %t783, 1
  %t785 = mul i64 %t784, 1
  %t786 = add i64 0, %t785
  %t787 = getelementptr i32, ptr %t6, i64 %t786
  %t788 = zext i1 1 to i32
  store i32 %t788, ptr %t787
  %t789 = sext i32 5 to i64
  %t790 = sub i64 %t789, 1
  %t791 = mul i64 %t790, 1
  %t792 = add i64 0, %t791
  %t793 = getelementptr i32, ptr %t6, i64 %t792
  %t794 = zext i1 1 to i32
  store i32 %t794, ptr %t793
  %t795 = sext i32 6 to i64
  %t796 = sub i64 %t795, 1
  %t797 = mul i64 %t796, 1
  %t798 = add i64 0, %t797
  %t799 = getelementptr i32, ptr %t6, i64 %t798
  %t800 = zext i1 0 to i32
  store i32 %t800, ptr %t799
  %t801 = sext i32 7 to i64
  %t802 = sub i64 %t801, 1
  %t803 = mul i64 %t802, 1
  %t804 = add i64 0, %t803
  %t805 = getelementptr i32, ptr %t6, i64 %t804
  %t806 = zext i1 0 to i32
  store i32 %t806, ptr %t805
  %t807 = sext i32 8 to i64
  %t808 = sub i64 %t807, 1
  %t809 = mul i64 %t808, 1
  %t810 = add i64 0, %t809
  %t811 = getelementptr i32, ptr %t6, i64 %t810
  %t812 = zext i1 1 to i32
  store i32 %t812, ptr %t811
  %t813 = sext i32 9 to i64
  %t814 = sub i64 %t813, 1
  %t815 = mul i64 %t814, 1
  %t816 = add i64 0, %t815
  %t817 = getelementptr i32, ptr %t6, i64 %t816
  %t818 = zext i1 1 to i32
  store i32 %t818, ptr %t817
  %t819 = sext i32 10 to i64
  %t820 = sub i64 %t819, 1
  %t821 = mul i64 %t820, 1
  %t822 = add i64 0, %t821
  %t823 = getelementptr i32, ptr %t6, i64 %t822
  %t824 = zext i1 0 to i32
  store i32 %t824, ptr %t823
  %t825 = sext i32 1 to i64
  %t826 = sub i64 %t825, 1
  %t827 = mul i64 %t826, 1
  %t828 = add i64 0, %t827
  %t829 = getelementptr i32, ptr %t7, i64 %t828
  %t830 = zext i1 0 to i32
  store i32 %t830, ptr %t829
  %t831 = sext i32 2 to i64
  %t832 = sub i64 %t831, 1
  %t833 = mul i64 %t832, 1
  %t834 = add i64 0, %t833
  %t835 = getelementptr i32, ptr %t7, i64 %t834
  %t836 = zext i1 0 to i32
  store i32 %t836, ptr %t835
  %t837 = sext i32 3 to i64
  %t838 = sub i64 %t837, 1
  %t839 = mul i64 %t838, 1
  %t840 = add i64 0, %t839
  %t841 = getelementptr i32, ptr %t7, i64 %t840
  %t842 = zext i1 0 to i32
  store i32 %t842, ptr %t841
  %t843 = sext i32 4 to i64
  %t844 = sub i64 %t843, 1
  %t845 = mul i64 %t844, 1
  %t846 = add i64 0, %t845
  %t847 = getelementptr i32, ptr %t7, i64 %t846
  %t848 = zext i1 1 to i32
  store i32 %t848, ptr %t847
  %t849 = sext i32 5 to i64
  %t850 = sub i64 %t849, 1
  %t851 = mul i64 %t850, 1
  %t852 = add i64 0, %t851
  %t853 = getelementptr i32, ptr %t7, i64 %t852
  %t854 = zext i1 0 to i32
  store i32 %t854, ptr %t853
  %t855 = sext i32 6 to i64
  %t856 = sub i64 %t855, 1
  %t857 = mul i64 %t856, 1
  %t858 = add i64 0, %t857
  %t859 = getelementptr i32, ptr %t7, i64 %t858
  %t860 = zext i1 0 to i32
  store i32 %t860, ptr %t859
  %t861 = sext i32 7 to i64
  %t862 = sub i64 %t861, 1
  %t863 = mul i64 %t862, 1
  %t864 = add i64 0, %t863
  %t865 = getelementptr i32, ptr %t7, i64 %t864
  %t866 = zext i1 1 to i32
  store i32 %t866, ptr %t865
  %t867 = sext i32 8 to i64
  %t868 = sub i64 %t867, 1
  %t869 = mul i64 %t868, 1
  %t870 = add i64 0, %t869
  %t871 = getelementptr i32, ptr %t7, i64 %t870
  %t872 = zext i1 1 to i32
  store i32 %t872, ptr %t871
  %t873 = sext i32 9 to i64
  %t874 = sub i64 %t873, 1
  %t875 = mul i64 %t874, 1
  %t876 = add i64 0, %t875
  %t877 = getelementptr i32, ptr %t7, i64 %t876
  %t878 = zext i1 0 to i32
  store i32 %t878, ptr %t877
  %t879 = sext i32 10 to i64
  %t880 = sub i64 %t879, 1
  %t881 = mul i64 %t880, 1
  %t882 = add i64 0, %t881
  %t883 = getelementptr i32, ptr %t7, i64 %t882
  %t884 = zext i1 1 to i32
  store i32 %t884, ptr %t883
  %t885 = sext i32 11 to i64
  %t886 = sub i64 %t885, 1
  %t887 = mul i64 %t886, 1
  %t888 = add i64 0, %t887
  %t889 = getelementptr i32, ptr %t7, i64 %t888
  %t890 = zext i1 1 to i32
  store i32 %t890, ptr %t889
  %t891 = sext i32 12 to i64
  %t892 = sub i64 %t891, 1
  %t893 = mul i64 %t892, 1
  %t894 = add i64 0, %t893
  %t895 = getelementptr i32, ptr %t7, i64 %t894
  %t896 = zext i1 1 to i32
  store i32 %t896, ptr %t895
  %t897 = sext i32 13 to i64
  %t898 = sub i64 %t897, 1
  %t899 = mul i64 %t898, 1
  %t900 = add i64 0, %t899
  %t901 = getelementptr i32, ptr %t7, i64 %t900
  %t902 = zext i1 0 to i32
  store i32 %t902, ptr %t901
  %t903 = sext i32 14 to i64
  %t904 = sub i64 %t903, 1
  %t905 = mul i64 %t904, 1
  %t906 = add i64 0, %t905
  %t907 = getelementptr i32, ptr %t7, i64 %t906
  %t908 = zext i1 1 to i32
  store i32 %t908, ptr %t907
  %t909 = sext i32 15 to i64
  %t910 = sub i64 %t909, 1
  %t911 = mul i64 %t910, 1
  %t912 = add i64 0, %t911
  %t913 = getelementptr i32, ptr %t7, i64 %t912
  %t914 = zext i1 0 to i32
  store i32 %t914, ptr %t913
  %t915 = sext i32 1 to i64
  %t916 = sub i64 %t915, 1
  %t917 = mul i64 %t916, 1
  %t918 = add i64 0, %t917
  %t919 = getelementptr double, ptr %t8, i64 %t918
  store double 1.23e1, ptr %t919
  %t920 = sext i32 2 to i64
  %t921 = sub i64 %t920, 1
  %t922 = mul i64 %t921, 1
  %t923 = add i64 0, %t922
  %t924 = getelementptr double, ptr %t8, i64 %t923
  store double 2.34e1, ptr %t924
  %t925 = sext i32 3 to i64
  %t926 = sub i64 %t925, 1
  %t927 = mul i64 %t926, 1
  %t928 = add i64 0, %t927
  %t929 = getelementptr double, ptr %t8, i64 %t928
  store double 3.45e3, ptr %t929
  %t930 = sext i32 4 to i64
  %t931 = sub i64 %t930, 1
  %t932 = mul i64 %t931, 1
  %t933 = add i64 0, %t932
  %t934 = getelementptr double, ptr %t8, i64 %t933
  store double 4.56e4, ptr %t934
  %t935 = sext i32 5 to i64
  %t936 = sub i64 %t935, 1
  %t937 = mul i64 %t936, 1
  %t938 = add i64 0, %t937
  %t939 = getelementptr double, ptr %t8, i64 %t938
  store double 5.602e0, ptr %t939
  %t940 = sext i32 6 to i64
  %t941 = sub i64 %t940, 1
  %t942 = mul i64 %t941, 1
  %t943 = add i64 0, %t942
  %t944 = getelementptr double, ptr %t8, i64 %t943
  store double 3.435e2, ptr %t944
  %t945 = sext i32 7 to i64
  %t946 = sub i64 %t945, 1
  %t947 = mul i64 %t946, 1
  %t948 = add i64 0, %t947
  %t949 = getelementptr double, ptr %t8, i64 %t948
  store double 2.34e1, ptr %t949
  %t950 = sext i32 8 to i64
  %t951 = sub i64 %t950, 1
  %t952 = mul i64 %t951, 1
  %t953 = add i64 0, %t952
  %t954 = getelementptr double, ptr %t8, i64 %t953
  store double 3.98e2, ptr %t954
  %t955 = sext i32 9 to i64
  %t956 = sub i64 %t955, 1
  %t957 = mul i64 %t956, 1
  %t958 = add i64 0, %t957
  %t959 = getelementptr double, ptr %t8, i64 %t958
  store double 3.49e-1, ptr %t959
  %t960 = sext i32 10 to i64
  %t961 = sub i64 %t960, 1
  %t962 = mul i64 %t961, 1
  %t963 = add i64 0, %t962
  %t964 = getelementptr double, ptr %t8, i64 %t963
  store double 9.9e0, ptr %t964
  %t965 = sext i32 1 to i64
  %t966 = sub i64 %t965, 1
  %t967 = mul i64 %t966, 1
  %t968 = add i64 0, %t967
  %t969 = getelementptr double, ptr %t9, i64 %t968
  store double 3.45e1, ptr %t969
  %t970 = sext i32 2 to i64
  %t971 = sub i64 %t970, 1
  %t972 = mul i64 %t971, 1
  %t973 = add i64 0, %t972
  %t974 = getelementptr double, ptr %t9, i64 %t973
  store double 3.45e1, ptr %t974
  %t975 = sext i32 3 to i64
  %t976 = sub i64 %t975, 1
  %t977 = mul i64 %t976, 1
  %t978 = add i64 0, %t977
  %t979 = getelementptr double, ptr %t9, i64 %t978
  store double 3.45e5, ptr %t979
  %t980 = sext i32 4 to i64
  %t981 = sub i64 %t980, 1
  %t982 = mul i64 %t981, 1
  %t983 = add i64 0, %t982
  %t984 = getelementptr double, ptr %t9, i64 %t983
  store double 2.93e3, ptr %t984
  %t985 = sext i32 5 to i64
  %t986 = sub i64 %t985, 1
  %t987 = mul i64 %t986, 1
  %t988 = add i64 0, %t987
  %t989 = getelementptr double, ptr %t9, i64 %t988
  store double 9.0e-4, ptr %t989
  %t990 = sext i32 6 to i64
  %t991 = sub i64 %t990, 1
  %t992 = mul i64 %t991, 1
  %t993 = add i64 0, %t992
  %t994 = getelementptr double, ptr %t9, i64 %t993
  store double 3.4e-1, ptr %t994
  %t995 = sext i32 7 to i64
  %t996 = sub i64 %t995, 1
  %t997 = mul i64 %t996, 1
  %t998 = add i64 0, %t997
  %t999 = getelementptr double, ptr %t9, i64 %t998
  store double 3.4e2, ptr %t999
  %t1000 = sext i32 8 to i64
  %t1001 = sub i64 %t1000, 1
  %t1002 = mul i64 %t1001, 1
  %t1003 = add i64 0, %t1002
  %t1004 = getelementptr double, ptr %t9, i64 %t1003
  store double 8.5e2, ptr %t1004
  %t1005 = sext i32 9 to i64
  %t1006 = sub i64 %t1005, 1
  %t1007 = mul i64 %t1006, 1
  %t1008 = add i64 0, %t1007
  %t1009 = getelementptr double, ptr %t9, i64 %t1008
  store double 3.968e0, ptr %t1009
  %t1010 = sext i32 10 to i64
  %t1011 = sub i64 %t1010, 1
  %t1012 = mul i64 %t1011, 1
  %t1013 = add i64 0, %t1012
  %t1014 = getelementptr double, ptr %t9, i64 %t1013
  store double 3.48e1, ptr %t1014
  %t1015 = sext i32 11 to i64
  %t1016 = sub i64 %t1015, 1
  %t1017 = mul i64 %t1016, 1
  %t1018 = add i64 0, %t1017
  %t1019 = getelementptr double, ptr %t9, i64 %t1018
  store double 3.93e5, ptr %t1019
  %t1020 = sext i32 12 to i64
  %t1021 = sub i64 %t1020, 1
  %t1022 = mul i64 %t1021, 1
  %t1023 = add i64 0, %t1022
  %t1024 = getelementptr double, ptr %t9, i64 %t1023
  store double 9.0e1, ptr %t1024
  %t1025 = sext i32 13 to i64
  %t1026 = sub i64 %t1025, 1
  %t1027 = mul i64 %t1026, 1
  %t1028 = add i64 0, %t1027
  %t1029 = getelementptr double, ptr %t9, i64 %t1028
  store double 3.89098e3, ptr %t1029
  %t1030 = sext i32 14 to i64
  %t1031 = sub i64 %t1030, 1
  %t1032 = mul i64 %t1031, 1
  %t1033 = add i64 0, %t1032
  %t1034 = getelementptr double, ptr %t9, i64 %t1033
  store double 4.8398e2, ptr %t1034
  %t1035 = sext i32 15 to i64
  %t1036 = sub i64 %t1035, 1
  %t1037 = mul i64 %t1036, 1
  %t1038 = add i64 0, %t1037
  %t1039 = getelementptr double, ptr %t9, i64 %t1038
  store double 3.456e-1, ptr %t1039
  %t1040 = sext i32 1 to i64
  %t1041 = sub i64 %t1040, 1
  %t1042 = mul i64 %t1041, 1
  %t1043 = add i64 0, %t1042
  %t1044 = getelementptr {float, float}, ptr %t10, i64 %t1043
  %t1045 = insertvalue {float, float} undef, float 1.2000000476837158e0, 0
  %t1046 = insertvalue {float, float} %t1045, float 3.4000000953674316e0, 1
  store {float, float} %t1046, ptr %t1044
  %t1047 = sext i32 2 to i64
  %t1048 = sub i64 %t1047, 1
  %t1049 = mul i64 %t1048, 1
  %t1050 = add i64 0, %t1049
  %t1051 = getelementptr {float, float}, ptr %t10, i64 %t1050
  %t1052 = insertvalue {float, float} undef, float 9.800000190734863e0, 0
  %t1053 = insertvalue {float, float} %t1052, float 3.45e1, 1
  store {float, float} %t1053, ptr %t1051
  %t1054 = sext i32 3 to i64
  %t1055 = sub i64 %t1054, 1
  %t1056 = mul i64 %t1055, 1
  %t1057 = add i64 0, %t1056
  %t1058 = getelementptr {float, float}, ptr %t10, i64 %t1057
  %t1059 = insertvalue {float, float} undef, float 3.4000000953674316e0, 0
  %t1060 = insertvalue {float, float} %t1059, float 3.4900001525878906e1, 1
  store {float, float} %t1060, ptr %t1058
  %t1061 = sext i32 4 to i64
  %t1062 = sub i64 %t1061, 1
  %t1063 = mul i64 %t1062, 1
  %t1064 = add i64 0, %t1063
  %t1065 = getelementptr {float, float}, ptr %t10, i64 %t1064
  %t1066 = insertvalue {float, float} undef, float 9.0e0, 0
  %t1067 = insertvalue {float, float} %t1066, float 3.4900001525878906e1, 1
  store {float, float} %t1067, ptr %t1065
  %t1068 = sext i32 5 to i64
  %t1069 = sub i64 %t1068, 1
  %t1070 = mul i64 %t1069, 1
  %t1071 = add i64 0, %t1070
  %t1072 = getelementptr {float, float}, ptr %t10, i64 %t1071
  %t1073 = insertvalue {float, float} undef, float 2.299999952316284e0, 0
  %t1074 = insertvalue {float, float} %t1073, float 3.9000000953674316e0, 1
  store {float, float} %t1074, ptr %t1072
  %t1075 = sext i32 6 to i64
  %t1076 = sub i64 %t1075, 1
  %t1077 = mul i64 %t1076, 1
  %t1078 = add i64 0, %t1077
  %t1079 = getelementptr {float, float}, ptr %t10, i64 %t1078
  %t1080 = insertvalue {float, float} undef, float 3.9800000190734863e0, 0
  %t1081 = insertvalue {float, float} %t1080, float 8.899999618530273e0, 1
  store {float, float} %t1081, ptr %t1079
  %t1082 = sext i32 7 to i64
  %t1083 = sub i64 %t1082, 1
  %t1084 = mul i64 %t1083, 1
  %t1085 = add i64 0, %t1084
  %t1086 = getelementptr {float, float}, ptr %t10, i64 %t1085
  %t1087 = insertvalue {float, float} undef, float 3.111999988555908e0, 0
  %t1088 = insertvalue {float, float} %t1087, float 3.4000000953674316e0, 1
  store {float, float} %t1088, ptr %t1086
  %t1089 = sext i32 8 to i64
  %t1090 = sub i64 %t1089, 1
  %t1091 = mul i64 %t1090, 1
  %t1092 = add i64 0, %t1091
  %t1093 = getelementptr {float, float}, ptr %t10, i64 %t1092
  %t1094 = insertvalue {float, float} undef, float 8.0e0, 0
  %t1095 = insertvalue {float, float} %t1094, float 1.2000000476837158e0, 1
  store {float, float} %t1095, ptr %t1093
  %t1096 = sext i32 9 to i64
  %t1097 = sub i64 %t1096, 1
  %t1098 = mul i64 %t1097, 1
  %t1099 = add i64 0, %t1098
  %t1100 = getelementptr {float, float}, ptr %t10, i64 %t1099
  %t1101 = insertvalue {float, float} undef, float 2.559999942779541e0, 0
  %t1102 = insertvalue {float, float} %t1101, float 2.0999999046325684e0, 1
  store {float, float} %t1102, ptr %t1100
  %t1103 = sext i32 10 to i64
  %t1104 = sub i64 %t1103, 1
  %t1105 = mul i64 %t1104, 1
  %t1106 = add i64 0, %t1105
  %t1107 = getelementptr {float, float}, ptr %t10, i64 %t1106
  %t1108 = insertvalue {float, float} undef, float 3.4000000953674316e0, 0
  %t1109 = insertvalue {float, float} %t1108, float 4.5e0, 1
  store {float, float} %t1109, ptr %t1107
  %t1110 = sext i32 1 to i64
  %t1111 = sub i64 %t1110, 1
  %t1112 = mul i64 %t1111, 1
  %t1113 = add i64 0, %t1112
  %t1114 = getelementptr {float, float}, ptr %t11, i64 %t1113
  %t1115 = insertvalue {float, float} undef, float 2.299999952316284e0, 0
  %t1116 = insertvalue {float, float} %t1115, float 3.9000000953674316e0, 1
  store {float, float} %t1116, ptr %t1114
  %t1117 = sext i32 2 to i64
  %t1118 = sub i64 %t1117, 1
  %t1119 = mul i64 %t1118, 1
  %t1120 = add i64 0, %t1119
  %t1121 = getelementptr {float, float}, ptr %t11, i64 %t1120
  %t1122 = insertvalue {float, float} undef, float 3.9800000190734863e0, 0
  %t1123 = insertvalue {float, float} %t1122, float 8.899999618530273e0, 1
  store {float, float} %t1123, ptr %t1121
  %t1124 = sext i32 3 to i64
  %t1125 = sub i64 %t1124, 1
  %t1126 = mul i64 %t1125, 1
  %t1127 = add i64 0, %t1126
  %t1128 = getelementptr {float, float}, ptr %t11, i64 %t1127
  %t1129 = insertvalue {float, float} undef, float 3.111999988555908e0, 0
  %t1130 = insertvalue {float, float} %t1129, float 3.4000000953674316e0, 1
  store {float, float} %t1130, ptr %t1128
  %t1131 = sext i32 4 to i64
  %t1132 = sub i64 %t1131, 1
  %t1133 = mul i64 %t1132, 1
  %t1134 = add i64 0, %t1133
  %t1135 = getelementptr {float, float}, ptr %t11, i64 %t1134
  %t1136 = insertvalue {float, float} undef, float 8.0e0, 0
  %t1137 = insertvalue {float, float} %t1136, float 1.2000000476837158e0, 1
  store {float, float} %t1137, ptr %t1135
  %t1138 = sext i32 5 to i64
  %t1139 = sub i64 %t1138, 1
  %t1140 = mul i64 %t1139, 1
  %t1141 = add i64 0, %t1140
  %t1142 = getelementptr {float, float}, ptr %t11, i64 %t1141
  %t1143 = insertvalue {float, float} undef, float 2.559999942779541e0, 0
  %t1144 = insertvalue {float, float} %t1143, float 2.0999999046325684e0, 1
  store {float, float} %t1144, ptr %t1142
  %t1145 = sext i32 6 to i64
  %t1146 = sub i64 %t1145, 1
  %t1147 = mul i64 %t1146, 1
  %t1148 = add i64 0, %t1147
  %t1149 = getelementptr {float, float}, ptr %t11, i64 %t1148
  %t1150 = insertvalue {float, float} undef, float 3.4000000953674316e0, 0
  %t1151 = insertvalue {float, float} %t1150, float 4.5e0, 1
  store {float, float} %t1151, ptr %t1149
  %t1152 = sext i32 7 to i64
  %t1153 = sub i64 %t1152, 1
  %t1154 = mul i64 %t1153, 1
  %t1155 = add i64 0, %t1154
  %t1156 = getelementptr {float, float}, ptr %t11, i64 %t1155
  %t1157 = insertvalue {float, float} undef, float 3.4000000953674316e0, 0
  %t1158 = insertvalue {float, float} %t1157, float 3.4900001525878906e1, 1
  store {float, float} %t1158, ptr %t1156
  %t1159 = sext i32 8 to i64
  %t1160 = sub i64 %t1159, 1
  %t1161 = mul i64 %t1160, 1
  %t1162 = add i64 0, %t1161
  %t1163 = getelementptr {float, float}, ptr %t11, i64 %t1162
  %t1164 = insertvalue {float, float} undef, float 9.0e0, 0
  %t1165 = insertvalue {float, float} %t1164, float 3.4900001525878906e1, 1
  store {float, float} %t1165, ptr %t1163
  %t1166 = sext i32 9 to i64
  %t1167 = sub i64 %t1166, 1
  %t1168 = mul i64 %t1167, 1
  %t1169 = add i64 0, %t1168
  %t1170 = getelementptr {float, float}, ptr %t11, i64 %t1169
  %t1171 = insertvalue {float, float} undef, float 1.2000000476837158e0, 0
  %t1172 = insertvalue {float, float} %t1171, float 3.4000000953674316e0, 1
  store {float, float} %t1172, ptr %t1170
  %t1173 = sext i32 10 to i64
  %t1174 = sub i64 %t1173, 1
  %t1175 = mul i64 %t1174, 1
  %t1176 = add i64 0, %t1175
  %t1177 = getelementptr {float, float}, ptr %t11, i64 %t1176
  %t1178 = insertvalue {float, float} undef, float 9.800000190734863e0, 0
  %t1179 = insertvalue {float, float} %t1178, float 3.45e1, 1
  store {float, float} %t1179, ptr %t1177
  %t1180 = sext i32 11 to i64
  %t1181 = sub i64 %t1180, 1
  %t1182 = mul i64 %t1181, 1
  %t1183 = add i64 0, %t1182
  %t1184 = getelementptr {float, float}, ptr %t11, i64 %t1183
  %t1185 = insertvalue {float, float} undef, float 3.4000000953674316e0, 0
  %t1186 = insertvalue {float, float} %t1185, float 3.4900001525878906e1, 1
  store {float, float} %t1186, ptr %t1184
  %t1187 = sext i32 12 to i64
  %t1188 = sub i64 %t1187, 1
  %t1189 = mul i64 %t1188, 1
  %t1190 = add i64 0, %t1189
  %t1191 = getelementptr {float, float}, ptr %t11, i64 %t1190
  %t1192 = insertvalue {float, float} undef, float 9.0e0, 0
  %t1193 = insertvalue {float, float} %t1192, float 3.4900001525878906e1, 1
  store {float, float} %t1193, ptr %t1191
  %t1194 = sext i32 13 to i64
  %t1195 = sub i64 %t1194, 1
  %t1196 = mul i64 %t1195, 1
  %t1197 = add i64 0, %t1196
  %t1198 = getelementptr {float, float}, ptr %t11, i64 %t1197
  %t1199 = insertvalue {float, float} undef, float 3.111999988555908e0, 0
  %t1200 = insertvalue {float, float} %t1199, float 3.4000000953674316e0, 1
  store {float, float} %t1200, ptr %t1198
  %t1201 = sext i32 14 to i64
  %t1202 = sub i64 %t1201, 1
  %t1203 = mul i64 %t1202, 1
  %t1204 = add i64 0, %t1203
  %t1205 = getelementptr {float, float}, ptr %t11, i64 %t1204
  %t1206 = insertvalue {float, float} undef, float 8.0e0, 0
  %t1207 = insertvalue {float, float} %t1206, float 1.2000000476837158e0, 1
  store {float, float} %t1207, ptr %t1205
  %t1208 = sext i32 15 to i64
  %t1209 = sub i64 %t1208, 1
  %t1210 = mul i64 %t1209, 1
  %t1211 = add i64 0, %t1210
  %t1212 = getelementptr {float, float}, ptr %t11, i64 %t1211
  %t1213 = insertvalue {float, float} undef, float 3.111999988555908e0, 0
  %t1214 = insertvalue {float, float} %t1213, float 3.4000000953674316e0, 1
  store {float, float} %t1214, ptr %t1212
  br label %do_prelude150
do_prelude150:
  store i32 1, ptr %t14
  %t1215 = icmp sle i32 1, 10
  %t1216 = icmp ne i32 1, 0
  br i1 %t1216, label %do_trip_range153, label %do_trip_zero_step154
do_trip_zero_step154:
  %t1217 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1217, i32 496, i32 7)
  %t1218 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1218)
  call void @llvm.trap()
  unreachable
do_trip_range153:
  br i1 %t1215, label %do_trip_calc151, label %do_trip_empty152
do_trip_calc151:
  %t1219 = sub i32 10, 1
  %t1220 = add i32 %t1219, 1
  %t1221 = sdiv i32 %t1220, 1
  %t1222 = sext i32 %t1221 to i64
  br label %do_trip_done155
do_trip_empty152:
  br label %do_trip_done155
do_trip_done155:
  %t1223 = phi i64 [ %t1222, %do_trip_calc151 ], [ 0, %do_trip_empty152 ]
  br label %do_test156
do_test156:
  %t1224 = phi i64 [ 0, %do_trip_done155 ], [ %t1225, %do_inc157 ]
  %t1226 = icmp slt i64 %t1224, %t1223
  br i1 %t1226, label %bb13, label %bb20
bb13:
  %t1227 = load i32, ptr %t14
  %t1228 = sext i32 %t1227 to i64
  %t1229 = sub i64 %t1228, 1
  %t1230 = mul i64 %t1229, 1
  %t1231 = add i64 0, %t1230
  %t1232 = getelementptr i32, ptr %arg0, i64 %t1231
  %t1233 = load i32, ptr %t14
  %t1234 = sext i32 %t1233 to i64
  %t1235 = sub i64 %t1234, 1
  %t1236 = mul i64 %t1235, 1
  %t1237 = add i64 0, %t1236
  %t1238 = getelementptr i32, ptr %t2, i64 %t1237
  %t1239 = load i32, ptr %t1238
  store i32 %t1239, ptr %t1232
  %t1240 = load i32, ptr %t14
  %t1241 = sext i32 %t1240 to i64
  %t1242 = sub i64 %t1241, 1
  %t1243 = mul i64 %t1242, 1
  %t1244 = add i64 0, %t1243
  %t1245 = getelementptr float, ptr %arg2, i64 %t1244
  %t1246 = load i32, ptr %t14
  %t1247 = sext i32 %t1246 to i64
  %t1248 = sub i64 %t1247, 1
  %t1249 = mul i64 %t1248, 1
  %t1250 = add i64 0, %t1249
  %t1251 = getelementptr float, ptr %t4, i64 %t1250
  %t1252 = load float, ptr %t1251
  store float %t1252, ptr %t1245
  %t1253 = load i32, ptr %t14
  %t1254 = sext i32 %t1253 to i64
  %t1255 = sub i64 %t1254, 1
  %t1256 = mul i64 %t1255, 1
  %t1257 = add i64 0, %t1256
  %t1258 = getelementptr i32, ptr %arg4, i64 %t1257
  %t1259 = load i32, ptr %t14
  %t1260 = sext i32 %t1259 to i64
  %t1261 = sub i64 %t1260, 1
  %t1262 = mul i64 %t1261, 1
  %t1263 = add i64 0, %t1262
  %t1264 = getelementptr i32, ptr %t6, i64 %t1263
  %t1265 = load i32, ptr %t1264
  %t1266 = trunc i32 %t1265 to i1
  %t1267 = zext i1 %t1266 to i32
  store i32 %t1267, ptr %t1258
  %t1268 = load i32, ptr %t14
  %t1269 = sext i32 %t1268 to i64
  %t1270 = sub i64 %t1269, 1
  %t1271 = mul i64 %t1270, 1
  %t1272 = add i64 0, %t1271
  %t1273 = getelementptr double, ptr %arg6, i64 %t1272
  %t1274 = load i32, ptr %t14
  %t1275 = sext i32 %t1274 to i64
  %t1276 = sub i64 %t1275, 1
  %t1277 = mul i64 %t1276, 1
  %t1278 = add i64 0, %t1277
  %t1279 = getelementptr double, ptr %t8, i64 %t1278
  %t1280 = load double, ptr %t1279
  store double %t1280, ptr %t1273
  %t1281 = load i32, ptr %t14
  %t1282 = sext i32 %t1281 to i64
  %t1283 = sub i64 %t1282, 1
  %t1284 = mul i64 %t1283, 1
  %t1285 = add i64 0, %t1284
  %t1286 = getelementptr {float, float}, ptr %arg8, i64 %t1285
  %t1287 = load i32, ptr %t14
  %t1288 = sext i32 %t1287 to i64
  %t1289 = sub i64 %t1288, 1
  %t1290 = mul i64 %t1289, 1
  %t1291 = add i64 0, %t1290
  %t1292 = getelementptr {float, float}, ptr %t10, i64 %t1291
  %t1293 = load {float, float}, ptr %t1292
  store {float, float} %t1293, ptr %t1286
  %t1294 = load i32, ptr %t14
  %t1295 = sext i32 %t1294 to i64
  %t1296 = sub i64 %t1295, 1
  %t1297 = mul i64 %t1296, 1
  %t1298 = add i64 0, %t1297
  %t1299 = sext i32 %t0 to i64
  %t1300 = mul i64 %t1298, %t1299
  %t1301 = getelementptr i8, ptr %arg10, i64 %t1300
  %t1302 = load i32, ptr %t14
  %t1303 = sext i32 %t1302 to i64
  %t1304 = sub i64 %t1303, 1
  %t1305 = mul i64 %t1304, 1
  %t1306 = add i64 0, %t1305
  %t1307 = mul i64 %t1306, 4
  %t1308 = getelementptr i8, ptr %t12, i64 %t1307
  %t1309 = alloca i32
  store i32 0, ptr %t1309
  br label %str_loop_cond158
str_loop_cond158:
  %t1310 = load i32, ptr %t1309
  %t1311 = icmp slt i32 %t1310, 4
  br i1 %t1311, label %str_loop_body159, label %str_loop_end163
str_loop_body159:
  %t1312 = icmp slt i32 %t1310, 4
  br i1 %t1312, label %str_copy160, label %str_pad161
str_copy160:
  %t1313 = getelementptr i8, ptr %t1308, i32 %t1310
  %t1314 = load i8, ptr %t1313
  %t1315 = getelementptr i8, ptr %t1301, i32 %t1310
  store i8 %t1314, ptr %t1315
  br label %str_loop_inc162
str_pad161:
  %t1316 = getelementptr i8, ptr %t1301, i32 %t1310
  store i8 32, ptr %t1316
  br label %str_loop_inc162
str_loop_inc162:
  %t1317 = add i32 %t1310, 1
  store i32 %t1317, ptr %t1309
  br label %str_loop_cond158
str_loop_end163:
  br label %L1
L1:
  br label %do_inc157
do_inc157:
  %t1318 = load i32, ptr %t14
  %t1319 = add i32 %t1318, 1
  store i32 %t1319, ptr %t14
  %t1225 = add i64 %t1224, 1
  br label %do_test156
bb20:
  br label %do_prelude164
do_prelude164:
  store i32 1, ptr %t14
  %t1320 = icmp sle i32 1, 15
  %t1321 = icmp ne i32 1, 0
  br i1 %t1321, label %do_trip_range167, label %do_trip_zero_step168
do_trip_zero_step168:
  %t1322 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1322, i32 505, i32 7)
  %t1323 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1323)
  call void @llvm.trap()
  unreachable
do_trip_range167:
  br i1 %t1320, label %do_trip_calc165, label %do_trip_empty166
do_trip_calc165:
  %t1324 = sub i32 15, 1
  %t1325 = add i32 %t1324, 1
  %t1326 = sdiv i32 %t1325, 1
  %t1327 = sext i32 %t1326 to i64
  br label %do_trip_done169
do_trip_empty166:
  br label %do_trip_done169
do_trip_done169:
  %t1328 = phi i64 [ %t1327, %do_trip_calc165 ], [ 0, %do_trip_empty166 ]
  br label %do_test170
do_test170:
  %t1329 = phi i64 [ 0, %do_trip_done169 ], [ %t1330, %do_inc171 ]
  %t1331 = icmp slt i64 %t1329, %t1328
  br i1 %t1331, label %bb21, label %bb28
bb21:
  %t1332 = load i32, ptr %t14
  %t1333 = sext i32 %t1332 to i64
  %t1334 = sub i64 %t1333, 1
  %t1335 = mul i64 %t1334, 1
  %t1336 = add i64 0, %t1335
  %t1337 = getelementptr i32, ptr %arg1, i64 %t1336
  %t1338 = load i32, ptr %t14
  %t1339 = sext i32 %t1338 to i64
  %t1340 = sub i64 %t1339, 1
  %t1341 = mul i64 %t1340, 1
  %t1342 = add i64 0, %t1341
  %t1343 = getelementptr i32, ptr %t3, i64 %t1342
  %t1344 = load i32, ptr %t1343
  store i32 %t1344, ptr %t1337
  %t1345 = load i32, ptr %t14
  %t1346 = sext i32 %t1345 to i64
  %t1347 = sub i64 %t1346, 1
  %t1348 = mul i64 %t1347, 1
  %t1349 = add i64 0, %t1348
  %t1350 = getelementptr float, ptr %arg3, i64 %t1349
  %t1351 = load i32, ptr %t14
  %t1352 = sext i32 %t1351 to i64
  %t1353 = sub i64 %t1352, 1
  %t1354 = mul i64 %t1353, 1
  %t1355 = add i64 0, %t1354
  %t1356 = getelementptr float, ptr %t5, i64 %t1355
  %t1357 = load float, ptr %t1356
  store float %t1357, ptr %t1350
  %t1358 = load i32, ptr %t14
  %t1359 = sext i32 %t1358 to i64
  %t1360 = sub i64 %t1359, 1
  %t1361 = mul i64 %t1360, 1
  %t1362 = add i64 0, %t1361
  %t1363 = getelementptr i32, ptr %arg5, i64 %t1362
  %t1364 = load i32, ptr %t14
  %t1365 = sext i32 %t1364 to i64
  %t1366 = sub i64 %t1365, 1
  %t1367 = mul i64 %t1366, 1
  %t1368 = add i64 0, %t1367
  %t1369 = getelementptr i32, ptr %t7, i64 %t1368
  %t1370 = load i32, ptr %t1369
  %t1371 = trunc i32 %t1370 to i1
  %t1372 = zext i1 %t1371 to i32
  store i32 %t1372, ptr %t1363
  %t1373 = load i32, ptr %t14
  %t1374 = sext i32 %t1373 to i64
  %t1375 = sub i64 %t1374, 1
  %t1376 = mul i64 %t1375, 1
  %t1377 = add i64 0, %t1376
  %t1378 = getelementptr double, ptr %arg7, i64 %t1377
  %t1379 = load i32, ptr %t14
  %t1380 = sext i32 %t1379 to i64
  %t1381 = sub i64 %t1380, 1
  %t1382 = mul i64 %t1381, 1
  %t1383 = add i64 0, %t1382
  %t1384 = getelementptr double, ptr %t9, i64 %t1383
  %t1385 = load double, ptr %t1384
  store double %t1385, ptr %t1378
  %t1386 = load i32, ptr %t14
  %t1387 = sext i32 %t1386 to i64
  %t1388 = sub i64 %t1387, 1
  %t1389 = mul i64 %t1388, 1
  %t1390 = add i64 0, %t1389
  %t1391 = getelementptr {float, float}, ptr %arg9, i64 %t1390
  %t1392 = load i32, ptr %t14
  %t1393 = sext i32 %t1392 to i64
  %t1394 = sub i64 %t1393, 1
  %t1395 = mul i64 %t1394, 1
  %t1396 = add i64 0, %t1395
  %t1397 = getelementptr {float, float}, ptr %t11, i64 %t1396
  %t1398 = load {float, float}, ptr %t1397
  store {float, float} %t1398, ptr %t1391
  %t1399 = load i32, ptr %t14
  %t1400 = sext i32 %t1399 to i64
  %t1401 = sub i64 %t1400, 1
  %t1402 = mul i64 %t1401, 1
  %t1403 = add i64 0, %t1402
  %t1404 = sext i32 %t1 to i64
  %t1405 = mul i64 %t1403, %t1404
  %t1406 = getelementptr i8, ptr %arg11, i64 %t1405
  %t1407 = load i32, ptr %t14
  %t1408 = sext i32 %t1407 to i64
  %t1409 = sub i64 %t1408, 1
  %t1410 = mul i64 %t1409, 1
  %t1411 = add i64 0, %t1410
  %t1412 = mul i64 %t1411, 4
  %t1413 = getelementptr i8, ptr %t13, i64 %t1412
  %t1414 = alloca i32
  store i32 0, ptr %t1414
  br label %str_loop_cond172
str_loop_cond172:
  %t1415 = load i32, ptr %t1414
  %t1416 = icmp slt i32 %t1415, 4
  br i1 %t1416, label %str_loop_body173, label %str_loop_end177
str_loop_body173:
  %t1417 = icmp slt i32 %t1415, 4
  br i1 %t1417, label %str_copy174, label %str_pad175
str_copy174:
  %t1418 = getelementptr i8, ptr %t1413, i32 %t1415
  %t1419 = load i8, ptr %t1418
  %t1420 = getelementptr i8, ptr %t1406, i32 %t1415
  store i8 %t1419, ptr %t1420
  br label %str_loop_inc176
str_pad175:
  %t1421 = getelementptr i8, ptr %t1406, i32 %t1415
  store i8 32, ptr %t1421
  br label %str_loop_inc176
str_loop_inc176:
  %t1422 = add i32 %t1415, 1
  store i32 %t1422, ptr %t1414
  br label %str_loop_cond172
str_loop_end177:
  br label %L2
L2:
  br label %do_inc171
do_inc171:
  %t1423 = load i32, ptr %t14
  %t1424 = add i32 %t1423, 1
  store i32 %t1424, ptr %t14
  %t1330 = add i64 %t1329, 1
  br label %do_test170
bb28:
  ret void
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
@str7 = private unnamed_addr constant [111 x i8] c" \0A DIRAF2 - (411) DIRECT ACCESS UNFORMATTED FILE\0A\0A WITH OPTION TO OPEN AS A SEQUENTIAL FILE\0A\0A ANS REF. - 12.5\0A\00", align 1
@str8 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str9 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str10 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str11 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [7 x i8] c"DIRECT\00", align 1
@str14 = private unnamed_addr constant [4 x i8] c"NEW\00", align 1
@str15 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM910.f\00", align 1
@str16 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str17 = private unnamed_addr constant [7 x i8] c"ifsldc\00", align 1
@str18 = private unnamed_addr constant [487 x i8] c"                                                 TESTS 2 THRU 6 ARE EXPECTED TO \0A                                                 EXECUTE                        \0A                                                 TEST 1 IS OPTIONAL AND IS NOT  \0A                                                 EXECUTED IF DIRECT ACCESS      \0A                                                 FILE CANNOT BE REOPENED AS     \0A                                                 A SEQUENTIAL FILE              \0A\00", align 1
@str19 = private unnamed_addr constant [11 x i8] c"SEQUENTIAL\00", align 1
@str20 = private unnamed_addr constant [12 x i8] c"UNFORMATTED\00", align 1
@str21 = private unnamed_addr constant [4 x i8] c"OLD\00", align 1
@str22 = private unnamed_addr constant [28 x i8] c"   %3d     FAIL ON REC %2d\0A\00", align 1
@str23 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str24 = private unnamed_addr constant [113 x i8] c"                 COMPUTED: %2d %s %*.*s %1c %s (%s, %s)\0A                 CORRECT:  %2d %s %*.*s %1c %s (%s, %s)\0A\00", align 1
@str25 = private unnamed_addr constant [19 x i8] c"isiisisssisiisisss\00", align 1
@str26 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str27 = private unnamed_addr constant [8 x i8] c"SCRATCH\00", align 1
@str28 = private unnamed_addr constant [40 x i8] c"   %3d     FAIL ON RECL AND/OR NEXTREC\0A\00", align 1
@str29 = private unnamed_addr constant [103 x i8] c"                 COMPUTED:  RECL=%4d, NEXTREC=%4d\0A                 CORRECT:   RECL=  80, NEXTREC=   1\0A\00", align 1
@str30 = private unnamed_addr constant [7 x i8] c"lcsidf\00", align 1
@str31 = private unnamed_addr constant [103 x i8] c"                 COMPUTED:  RECL=%4d, NEXTREC=%4d\0A                 CORRECT:   RECL=  80, NEXTREC=   6\0A\00", align 1
@str32 = private unnamed_addr constant [7 x i8] c"DELETE\00", align 1
@str33 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@str34 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@str35 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@str36 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@str37 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
@str38 = private unnamed_addr constant [49 x i8] c" \0A *%*.*sEND*              END OF TEST - %*.*s\0A\0A\00", align 1
@str39 = private unnamed_addr constant [44 x i8] c" %*.*s             %*.*s   *   %*.*s/%*.*s\0A\00", align 1
@str40 = private unnamed_addr constant [13 x i8] c"iisiisiisiis\00", align 1
@str41 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
define i32 @main() {
entry:
  call void @fm910_()
  ret i32 0
}
declare i32 @col6forge_close_ex(i32, ptr, i32)
declare void @llvm.trap()
declare i32 @col6forge_unformatted_read_stream_finish(ptr)
declare i32 @col6forge_read_direct_typed(i32, i32, ptr, ptr, ptr, i32)
declare i32 @col6forge_unformatted_read_stream_typed(ptr, ptr, ptr, ptr, i32)
declare i32 @col6forge_open_ex(i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, i32, i32)
declare ptr @col6forge_fmt_d(i32, i32, i32, i32, i32, double)
declare i32 @col6forge_rewind(i32)
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare ptr @col6forge_unformatted_read_stream_begin(i32, i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare void @exit(i32)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare void @col6forge_write_direct_typed(i32, i32, ptr, ptr, ptr, i32)
declare void @col6forge_inquire_unit(i32, ptr, ptr, ptr, ptr, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, ptr, ptr, ...)
declare void @col6forge_clear_runtime_source_context()
declare void @col6forge_report_runtime_check_failure(ptr)
declare ptr @col6forge_fmt_f(i32, i32, i32, double)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
