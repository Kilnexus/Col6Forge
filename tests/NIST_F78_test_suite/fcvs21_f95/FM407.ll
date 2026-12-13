; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM407.f"
@fmt_fm407_41000 = private unnamed_addr constant [74 x i8] c" \0A DIRAF1 - (410) DIRECT ACCESS UNFORMATTED FILE\0A\0A SUBSET REF. - 12.10.1\0A\00", align 1
@fmt_fm407_41099 = private unnamed_addr constant [325 x i8] c"                                                 EACH TEST READS 10 RECORDS AND \0A                                                 EACH RECORD IS CHECKED, I.E.,  \0A                                                 THERE ARE 10 SUBTESTS MADE FOR \0A                                                 EACH TEST                      \0A\00", align 1
@fmt_fm407_70010 = private unnamed_addr constant [28 x i8] c"   %3d     FAIL ON REC %2d\0A\00", align 1
@fmt_fm407_70020 = private unnamed_addr constant [91 x i8] c"                 COMPUTED: %2d %5.2f %4s %1c\0A                 CORRECT:  %2d %5.2f %4s %1c\0A\00", align 1
@fmt_fm407_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm407_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm407_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm407_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm407_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm407_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm407_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm407_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm407_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm407_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm407_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm407_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm407_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm407_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm407_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm407_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm407_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm407_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm407_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm407_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm407_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm407_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm407_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm407_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm407_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm407_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm407_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm407_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm407_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm407_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm407_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm407_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm407_() {
entry:
  %t0 = alloca i32, i32 10
  %t1 = alloca i32, i32 10
  %t2 = alloca i32, i32 10
  %t3 = alloca float, i32 10
  %t4 = alloca float, i32 10
  %t5 = alloca i8, i32 4
  %t6 = alloca i8, i32 4
  %t7 = alloca i8, i32 40
  %t8 = alloca i8, i32 40
  %t9 = alloca i32
  %t10 = alloca i32
  %t11 = alloca i32, i32 10
  %t12 = alloca i32, i32 10
  %t13 = alloca i8, i32 13
  %t14 = alloca i8, i32 17
  %t15 = alloca i8, i32 17
  %t16 = alloca i8, i32 5
  %t17 = alloca i8, i32 20
  %t18 = alloca i8, i32 20
  %t19 = alloca i8, i32 10
  %t20 = alloca i8, i32 13
  %t21 = alloca i8, i32 31
  %t22 = alloca i8, i32 13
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
  %t33 = alloca i32
  %t34 = alloca i32
  %t35 = alloca i32
  %t36 = alloca float
  %t37 = alloca i32
  %t38 = alloca i32
  %t39 = alloca i32
  %t40 = alloca float
  %t41 = alloca i32
  br label %bb0
bb0:
  %t42 = alloca i8, i32 13
  %t43 = getelementptr i8, ptr %t42, i32 0
  store i8 86, ptr %t43
  %t44 = getelementptr i8, ptr %t42, i32 1
  store i8 69, ptr %t44
  %t45 = getelementptr i8, ptr %t42, i32 2
  store i8 82, ptr %t45
  %t46 = getelementptr i8, ptr %t42, i32 3
  store i8 83, ptr %t46
  %t47 = getelementptr i8, ptr %t42, i32 4
  store i8 73, ptr %t47
  %t48 = getelementptr i8, ptr %t42, i32 5
  store i8 79, ptr %t48
  %t49 = getelementptr i8, ptr %t42, i32 6
  store i8 78, ptr %t49
  %t50 = getelementptr i8, ptr %t42, i32 7
  store i8 32, ptr %t50
  %t51 = getelementptr i8, ptr %t42, i32 8
  store i8 50, ptr %t51
  %t52 = getelementptr i8, ptr %t42, i32 9
  store i8 46, ptr %t52
  %t53 = getelementptr i8, ptr %t42, i32 10
  store i8 49, ptr %t53
  %t54 = getelementptr i8, ptr %t42, i32 11
  store i8 32, ptr %t54
  %t55 = getelementptr i8, ptr %t42, i32 12
  store i8 32, ptr %t55
  %t56 = alloca i32
  store i32 0, ptr %t56
  br label %str_loop_cond0
str_loop_cond0:
  %t57 = load i32, ptr %t56
  %t58 = icmp slt i32 %t57, 13
  br i1 %t58, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t59 = icmp slt i32 %t57, 13
  br i1 %t59, label %str_copy2, label %str_pad3
str_copy2:
  %t60 = getelementptr i8, ptr %t42, i32 %t57
  %t61 = load i8, ptr %t60
  %t62 = getelementptr i8, ptr %t13, i32 %t57
  store i8 %t61, ptr %t62
  br label %str_loop_inc4
str_pad3:
  %t63 = getelementptr i8, ptr %t13, i32 %t57
  store i8 32, ptr %t63
  br label %str_loop_inc4
str_loop_inc4:
  %t64 = add i32 %t57, 1
  store i32 %t64, ptr %t56
  br label %str_loop_cond0
str_loop_end5:
  %t65 = alloca i8, i32 17
  %t66 = getelementptr i8, ptr %t65, i32 0
  store i8 57, ptr %t66
  %t67 = getelementptr i8, ptr %t65, i32 1
  store i8 51, ptr %t67
  %t68 = getelementptr i8, ptr %t65, i32 2
  store i8 47, ptr %t68
  %t69 = getelementptr i8, ptr %t65, i32 3
  store i8 49, ptr %t69
  %t70 = getelementptr i8, ptr %t65, i32 4
  store i8 48, ptr %t70
  %t71 = getelementptr i8, ptr %t65, i32 5
  store i8 47, ptr %t71
  %t72 = getelementptr i8, ptr %t65, i32 6
  store i8 50, ptr %t72
  %t73 = getelementptr i8, ptr %t65, i32 7
  store i8 49, ptr %t73
  %t74 = getelementptr i8, ptr %t65, i32 8
  store i8 42, ptr %t74
  %t75 = getelementptr i8, ptr %t65, i32 9
  store i8 50, ptr %t75
  %t76 = getelementptr i8, ptr %t65, i32 10
  store i8 49, ptr %t76
  %t77 = getelementptr i8, ptr %t65, i32 11
  store i8 46, ptr %t77
  %t78 = getelementptr i8, ptr %t65, i32 12
  store i8 48, ptr %t78
  %t79 = getelementptr i8, ptr %t65, i32 13
  store i8 50, ptr %t79
  %t80 = getelementptr i8, ptr %t65, i32 14
  store i8 46, ptr %t80
  %t81 = getelementptr i8, ptr %t65, i32 15
  store i8 48, ptr %t81
  %t82 = getelementptr i8, ptr %t65, i32 16
  store i8 48, ptr %t82
  %t83 = alloca i32
  store i32 0, ptr %t83
  br label %str_loop_cond6
str_loop_cond6:
  %t84 = load i32, ptr %t83
  %t85 = icmp slt i32 %t84, 17
  br i1 %t85, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t86 = icmp slt i32 %t84, 17
  br i1 %t86, label %str_copy8, label %str_pad9
str_copy8:
  %t87 = getelementptr i8, ptr %t65, i32 %t84
  %t88 = load i8, ptr %t87
  %t89 = getelementptr i8, ptr %t14, i32 %t84
  store i8 %t88, ptr %t89
  br label %str_loop_inc10
str_pad9:
  %t90 = getelementptr i8, ptr %t14, i32 %t84
  store i8 32, ptr %t90
  br label %str_loop_inc10
str_loop_inc10:
  %t91 = add i32 %t84, 1
  store i32 %t91, ptr %t83
  br label %str_loop_cond6
str_loop_end11:
  %t92 = alloca i8, i32 13
  %t93 = getelementptr i8, ptr %t92, i32 0
  store i8 42, ptr %t93
  %t94 = getelementptr i8, ptr %t92, i32 1
  store i8 78, ptr %t94
  %t95 = getelementptr i8, ptr %t92, i32 2
  store i8 79, ptr %t95
  %t96 = getelementptr i8, ptr %t92, i32 3
  store i8 32, ptr %t96
  %t97 = getelementptr i8, ptr %t92, i32 4
  store i8 68, ptr %t97
  %t98 = getelementptr i8, ptr %t92, i32 5
  store i8 65, ptr %t98
  %t99 = getelementptr i8, ptr %t92, i32 6
  store i8 84, ptr %t99
  %t100 = getelementptr i8, ptr %t92, i32 7
  store i8 69, ptr %t100
  %t101 = getelementptr i8, ptr %t92, i32 8
  store i8 42, ptr %t101
  %t102 = getelementptr i8, ptr %t92, i32 9
  store i8 84, ptr %t102
  %t103 = getelementptr i8, ptr %t92, i32 10
  store i8 73, ptr %t103
  %t104 = getelementptr i8, ptr %t92, i32 11
  store i8 77, ptr %t104
  %t105 = getelementptr i8, ptr %t92, i32 12
  store i8 69, ptr %t105
  %t106 = alloca i32
  store i32 0, ptr %t106
  br label %str_loop_cond12
str_loop_cond12:
  %t107 = load i32, ptr %t106
  %t108 = icmp slt i32 %t107, 17
  br i1 %t108, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t109 = icmp slt i32 %t107, 13
  br i1 %t109, label %str_copy14, label %str_pad15
str_copy14:
  %t110 = getelementptr i8, ptr %t92, i32 %t107
  %t111 = load i8, ptr %t110
  %t112 = getelementptr i8, ptr %t15, i32 %t107
  store i8 %t111, ptr %t112
  br label %str_loop_inc16
str_pad15:
  %t113 = getelementptr i8, ptr %t15, i32 %t107
  store i8 32, ptr %t113
  br label %str_loop_inc16
str_loop_inc16:
  %t114 = add i32 %t107, 1
  store i32 %t114, ptr %t106
  br label %str_loop_cond12
str_loop_end17:
  %t115 = alloca i8, i32 16
  %t116 = getelementptr i8, ptr %t115, i32 0
  store i8 42, ptr %t116
  %t117 = getelementptr i8, ptr %t115, i32 1
  store i8 78, ptr %t117
  %t118 = getelementptr i8, ptr %t115, i32 2
  store i8 79, ptr %t118
  %t119 = getelementptr i8, ptr %t115, i32 3
  store i8 78, ptr %t119
  %t120 = getelementptr i8, ptr %t115, i32 4
  store i8 69, ptr %t120
  %t121 = getelementptr i8, ptr %t115, i32 5
  store i8 32, ptr %t121
  %t122 = getelementptr i8, ptr %t115, i32 6
  store i8 83, ptr %t122
  %t123 = getelementptr i8, ptr %t115, i32 7
  store i8 80, ptr %t123
  %t124 = getelementptr i8, ptr %t115, i32 8
  store i8 69, ptr %t124
  %t125 = getelementptr i8, ptr %t115, i32 9
  store i8 67, ptr %t125
  %t126 = getelementptr i8, ptr %t115, i32 10
  store i8 73, ptr %t126
  %t127 = getelementptr i8, ptr %t115, i32 11
  store i8 70, ptr %t127
  %t128 = getelementptr i8, ptr %t115, i32 12
  store i8 73, ptr %t128
  %t129 = getelementptr i8, ptr %t115, i32 13
  store i8 69, ptr %t129
  %t130 = getelementptr i8, ptr %t115, i32 14
  store i8 68, ptr %t130
  %t131 = getelementptr i8, ptr %t115, i32 15
  store i8 42, ptr %t131
  %t132 = alloca i32
  store i32 0, ptr %t132
  br label %str_loop_cond18
str_loop_cond18:
  %t133 = load i32, ptr %t132
  %t134 = icmp slt i32 %t133, 20
  br i1 %t134, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t135 = icmp slt i32 %t133, 16
  br i1 %t135, label %str_copy20, label %str_pad21
str_copy20:
  %t136 = getelementptr i8, ptr %t115, i32 %t133
  %t137 = load i8, ptr %t136
  %t138 = getelementptr i8, ptr %t17, i32 %t133
  store i8 %t137, ptr %t138
  br label %str_loop_inc22
str_pad21:
  %t139 = getelementptr i8, ptr %t17, i32 %t133
  store i8 32, ptr %t139
  br label %str_loop_inc22
str_loop_inc22:
  %t140 = add i32 %t133, 1
  store i32 %t140, ptr %t132
  br label %str_loop_cond18
str_loop_end23:
  %t141 = alloca i8, i32 17
  %t142 = getelementptr i8, ptr %t141, i32 0
  store i8 42, ptr %t142
  %t143 = getelementptr i8, ptr %t141, i32 1
  store i8 78, ptr %t143
  %t144 = getelementptr i8, ptr %t141, i32 2
  store i8 79, ptr %t144
  %t145 = getelementptr i8, ptr %t141, i32 3
  store i8 32, ptr %t145
  %t146 = getelementptr i8, ptr %t141, i32 4
  store i8 67, ptr %t146
  %t147 = getelementptr i8, ptr %t141, i32 5
  store i8 79, ptr %t147
  %t148 = getelementptr i8, ptr %t141, i32 6
  store i8 77, ptr %t148
  %t149 = getelementptr i8, ptr %t141, i32 7
  store i8 80, ptr %t149
  %t150 = getelementptr i8, ptr %t141, i32 8
  store i8 65, ptr %t150
  %t151 = getelementptr i8, ptr %t141, i32 9
  store i8 78, ptr %t151
  %t152 = getelementptr i8, ptr %t141, i32 10
  store i8 89, ptr %t152
  %t153 = getelementptr i8, ptr %t141, i32 11
  store i8 32, ptr %t153
  %t154 = getelementptr i8, ptr %t141, i32 12
  store i8 78, ptr %t154
  %t155 = getelementptr i8, ptr %t141, i32 13
  store i8 65, ptr %t155
  %t156 = getelementptr i8, ptr %t141, i32 14
  store i8 77, ptr %t156
  %t157 = getelementptr i8, ptr %t141, i32 15
  store i8 69, ptr %t157
  %t158 = getelementptr i8, ptr %t141, i32 16
  store i8 42, ptr %t158
  %t159 = alloca i32
  store i32 0, ptr %t159
  br label %str_loop_cond24
str_loop_cond24:
  %t160 = load i32, ptr %t159
  %t161 = icmp slt i32 %t160, 20
  br i1 %t161, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t162 = icmp slt i32 %t160, 17
  br i1 %t162, label %str_copy26, label %str_pad27
str_copy26:
  %t163 = getelementptr i8, ptr %t141, i32 %t160
  %t164 = load i8, ptr %t163
  %t165 = getelementptr i8, ptr %t18, i32 %t160
  store i8 %t164, ptr %t165
  br label %str_loop_inc28
str_pad27:
  %t166 = getelementptr i8, ptr %t18, i32 %t160
  store i8 32, ptr %t166
  br label %str_loop_inc28
str_loop_inc28:
  %t167 = add i32 %t160, 1
  store i32 %t167, ptr %t159
  br label %str_loop_cond24
str_loop_end29:
  %t168 = alloca i8, i32 9
  %t169 = getelementptr i8, ptr %t168, i32 0
  store i8 42, ptr %t169
  %t170 = getelementptr i8, ptr %t168, i32 1
  store i8 78, ptr %t170
  %t171 = getelementptr i8, ptr %t168, i32 2
  store i8 79, ptr %t171
  %t172 = getelementptr i8, ptr %t168, i32 3
  store i8 32, ptr %t172
  %t173 = getelementptr i8, ptr %t168, i32 4
  store i8 84, ptr %t173
  %t174 = getelementptr i8, ptr %t168, i32 5
  store i8 65, ptr %t174
  %t175 = getelementptr i8, ptr %t168, i32 6
  store i8 80, ptr %t175
  %t176 = getelementptr i8, ptr %t168, i32 7
  store i8 69, ptr %t176
  %t177 = getelementptr i8, ptr %t168, i32 8
  store i8 42, ptr %t177
  %t178 = alloca i32
  store i32 0, ptr %t178
  br label %str_loop_cond30
str_loop_cond30:
  %t179 = load i32, ptr %t178
  %t180 = icmp slt i32 %t179, 10
  br i1 %t180, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t181 = icmp slt i32 %t179, 9
  br i1 %t181, label %str_copy32, label %str_pad33
str_copy32:
  %t182 = getelementptr i8, ptr %t168, i32 %t179
  %t183 = load i8, ptr %t182
  %t184 = getelementptr i8, ptr %t19, i32 %t179
  store i8 %t183, ptr %t184
  br label %str_loop_inc34
str_pad33:
  %t185 = getelementptr i8, ptr %t19, i32 %t179
  store i8 32, ptr %t185
  br label %str_loop_inc34
str_loop_inc34:
  %t186 = add i32 %t179, 1
  store i32 %t186, ptr %t178
  br label %str_loop_cond30
str_loop_end35:
  %t187 = alloca i8, i32 12
  %t188 = getelementptr i8, ptr %t187, i32 0
  store i8 42, ptr %t188
  %t189 = getelementptr i8, ptr %t187, i32 1
  store i8 78, ptr %t189
  %t190 = getelementptr i8, ptr %t187, i32 2
  store i8 79, ptr %t190
  %t191 = getelementptr i8, ptr %t187, i32 3
  store i8 32, ptr %t191
  %t192 = getelementptr i8, ptr %t187, i32 4
  store i8 80, ptr %t192
  %t193 = getelementptr i8, ptr %t187, i32 5
  store i8 82, ptr %t193
  %t194 = getelementptr i8, ptr %t187, i32 6
  store i8 79, ptr %t194
  %t195 = getelementptr i8, ptr %t187, i32 7
  store i8 74, ptr %t195
  %t196 = getelementptr i8, ptr %t187, i32 8
  store i8 69, ptr %t196
  %t197 = getelementptr i8, ptr %t187, i32 9
  store i8 67, ptr %t197
  %t198 = getelementptr i8, ptr %t187, i32 10
  store i8 84, ptr %t198
  %t199 = getelementptr i8, ptr %t187, i32 11
  store i8 42, ptr %t199
  %t200 = alloca i32
  store i32 0, ptr %t200
  br label %str_loop_cond36
str_loop_cond36:
  %t201 = load i32, ptr %t200
  %t202 = icmp slt i32 %t201, 13
  br i1 %t202, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t203 = icmp slt i32 %t201, 12
  br i1 %t203, label %str_copy38, label %str_pad39
str_copy38:
  %t204 = getelementptr i8, ptr %t187, i32 %t201
  %t205 = load i8, ptr %t204
  %t206 = getelementptr i8, ptr %t20, i32 %t201
  store i8 %t205, ptr %t206
  br label %str_loop_inc40
str_pad39:
  %t207 = getelementptr i8, ptr %t20, i32 %t201
  store i8 32, ptr %t207
  br label %str_loop_inc40
str_loop_inc40:
  %t208 = add i32 %t201, 1
  store i32 %t208, ptr %t200
  br label %str_loop_cond36
str_loop_end41:
  %t209 = alloca i8, i32 13
  %t210 = getelementptr i8, ptr %t209, i32 0
  store i8 42, ptr %t210
  %t211 = getelementptr i8, ptr %t209, i32 1
  store i8 78, ptr %t211
  %t212 = getelementptr i8, ptr %t209, i32 2
  store i8 79, ptr %t212
  %t213 = getelementptr i8, ptr %t209, i32 3
  store i8 32, ptr %t213
  %t214 = getelementptr i8, ptr %t209, i32 4
  store i8 84, ptr %t214
  %t215 = getelementptr i8, ptr %t209, i32 5
  store i8 65, ptr %t215
  %t216 = getelementptr i8, ptr %t209, i32 6
  store i8 80, ptr %t216
  %t217 = getelementptr i8, ptr %t209, i32 7
  store i8 69, ptr %t217
  %t218 = getelementptr i8, ptr %t209, i32 8
  store i8 32, ptr %t218
  %t219 = getelementptr i8, ptr %t209, i32 9
  store i8 68, ptr %t219
  %t220 = getelementptr i8, ptr %t209, i32 10
  store i8 65, ptr %t220
  %t221 = getelementptr i8, ptr %t209, i32 11
  store i8 84, ptr %t221
  %t222 = getelementptr i8, ptr %t209, i32 12
  store i8 69, ptr %t222
  %t223 = alloca i32
  store i32 0, ptr %t223
  br label %str_loop_cond42
str_loop_cond42:
  %t224 = load i32, ptr %t223
  %t225 = icmp slt i32 %t224, 13
  br i1 %t225, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t226 = icmp slt i32 %t224, 13
  br i1 %t226, label %str_copy44, label %str_pad45
str_copy44:
  %t227 = getelementptr i8, ptr %t209, i32 %t224
  %t228 = load i8, ptr %t227
  %t229 = getelementptr i8, ptr %t22, i32 %t224
  store i8 %t228, ptr %t229
  br label %str_loop_inc46
str_pad45:
  %t230 = getelementptr i8, ptr %t22, i32 %t224
  store i8 32, ptr %t230
  br label %str_loop_inc46
str_loop_inc46:
  %t231 = add i32 %t224, 1
  store i32 %t231, ptr %t223
  br label %str_loop_cond42
str_loop_end47:
  %t232 = alloca i8, i32 5
  %t233 = getelementptr i8, ptr %t232, i32 0
  store i8 88, ptr %t233
  %t234 = getelementptr i8, ptr %t232, i32 1
  store i8 88, ptr %t234
  %t235 = getelementptr i8, ptr %t232, i32 2
  store i8 88, ptr %t235
  %t236 = getelementptr i8, ptr %t232, i32 3
  store i8 88, ptr %t236
  %t237 = getelementptr i8, ptr %t232, i32 4
  store i8 88, ptr %t237
  %t238 = alloca i32
  store i32 0, ptr %t238
  br label %str_loop_cond48
str_loop_cond48:
  %t239 = load i32, ptr %t238
  %t240 = icmp slt i32 %t239, 5
  br i1 %t240, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t241 = icmp slt i32 %t239, 5
  br i1 %t241, label %str_copy50, label %str_pad51
str_copy50:
  %t242 = getelementptr i8, ptr %t232, i32 %t239
  %t243 = load i8, ptr %t242
  %t244 = getelementptr i8, ptr %t16, i32 %t239
  store i8 %t243, ptr %t244
  br label %str_loop_inc52
str_pad51:
  %t245 = getelementptr i8, ptr %t16, i32 %t239
  store i8 32, ptr %t245
  br label %str_loop_inc52
str_loop_inc52:
  %t246 = add i32 %t239, 1
  store i32 %t246, ptr %t238
  br label %str_loop_cond48
str_loop_end53:
  %t247 = alloca i8, i32 31
  %t248 = getelementptr i8, ptr %t247, i32 0
  store i8 32, ptr %t248
  %t249 = getelementptr i8, ptr %t247, i32 1
  store i8 32, ptr %t249
  %t250 = getelementptr i8, ptr %t247, i32 2
  store i8 32, ptr %t250
  %t251 = getelementptr i8, ptr %t247, i32 3
  store i8 32, ptr %t251
  %t252 = getelementptr i8, ptr %t247, i32 4
  store i8 32, ptr %t252
  %t253 = getelementptr i8, ptr %t247, i32 5
  store i8 32, ptr %t253
  %t254 = getelementptr i8, ptr %t247, i32 6
  store i8 32, ptr %t254
  %t255 = getelementptr i8, ptr %t247, i32 7
  store i8 32, ptr %t255
  %t256 = getelementptr i8, ptr %t247, i32 8
  store i8 32, ptr %t256
  %t257 = getelementptr i8, ptr %t247, i32 9
  store i8 32, ptr %t257
  %t258 = getelementptr i8, ptr %t247, i32 10
  store i8 32, ptr %t258
  %t259 = getelementptr i8, ptr %t247, i32 11
  store i8 32, ptr %t259
  %t260 = getelementptr i8, ptr %t247, i32 12
  store i8 32, ptr %t260
  %t261 = getelementptr i8, ptr %t247, i32 13
  store i8 32, ptr %t261
  %t262 = getelementptr i8, ptr %t247, i32 14
  store i8 32, ptr %t262
  %t263 = getelementptr i8, ptr %t247, i32 15
  store i8 32, ptr %t263
  %t264 = getelementptr i8, ptr %t247, i32 16
  store i8 32, ptr %t264
  %t265 = getelementptr i8, ptr %t247, i32 17
  store i8 32, ptr %t265
  %t266 = getelementptr i8, ptr %t247, i32 18
  store i8 32, ptr %t266
  %t267 = getelementptr i8, ptr %t247, i32 19
  store i8 32, ptr %t267
  %t268 = getelementptr i8, ptr %t247, i32 20
  store i8 32, ptr %t268
  %t269 = getelementptr i8, ptr %t247, i32 21
  store i8 32, ptr %t269
  %t270 = getelementptr i8, ptr %t247, i32 22
  store i8 32, ptr %t270
  %t271 = getelementptr i8, ptr %t247, i32 23
  store i8 32, ptr %t271
  %t272 = getelementptr i8, ptr %t247, i32 24
  store i8 32, ptr %t272
  %t273 = getelementptr i8, ptr %t247, i32 25
  store i8 32, ptr %t273
  %t274 = getelementptr i8, ptr %t247, i32 26
  store i8 32, ptr %t274
  %t275 = getelementptr i8, ptr %t247, i32 27
  store i8 32, ptr %t275
  %t276 = getelementptr i8, ptr %t247, i32 28
  store i8 32, ptr %t276
  %t277 = getelementptr i8, ptr %t247, i32 29
  store i8 32, ptr %t277
  %t278 = getelementptr i8, ptr %t247, i32 30
  store i8 32, ptr %t278
  %t279 = alloca i32
  store i32 0, ptr %t279
  br label %str_loop_cond54
str_loop_cond54:
  %t280 = load i32, ptr %t279
  %t281 = icmp slt i32 %t280, 31
  br i1 %t281, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t282 = icmp slt i32 %t280, 31
  br i1 %t282, label %str_copy56, label %str_pad57
str_copy56:
  %t283 = getelementptr i8, ptr %t247, i32 %t280
  %t284 = load i8, ptr %t283
  %t285 = getelementptr i8, ptr %t21, i32 %t280
  store i8 %t284, ptr %t285
  br label %str_loop_inc58
str_pad57:
  %t286 = getelementptr i8, ptr %t21, i32 %t280
  store i8 32, ptr %t286
  br label %str_loop_inc58
str_loop_inc58:
  %t287 = add i32 %t280, 1
  store i32 %t287, ptr %t279
  br label %str_loop_cond54
str_loop_end59:
  store i32 0, ptr %t23
  store i32 0, ptr %t24
  store i32 0, ptr %t25
  store i32 0, ptr %t26
  store i32 0, ptr %t27
  store i32 0, ptr %t28
  store i32 0, ptr %t29
  store i32 05, ptr %t30
  store i32 06, ptr %t31
  store i32 24, ptr %t32
  %t288 = load i32, ptr %t31
  store i32 %t288, ptr %t33
  store i32 4, ptr %t27
  %t289 = alloca i8, i32 5
  %t290 = getelementptr i8, ptr %t289, i32 0
  store i8 70, ptr %t290
  %t291 = getelementptr i8, ptr %t289, i32 1
  store i8 77, ptr %t291
  %t292 = getelementptr i8, ptr %t289, i32 2
  store i8 52, ptr %t292
  %t293 = getelementptr i8, ptr %t289, i32 3
  store i8 48, ptr %t293
  %t294 = getelementptr i8, ptr %t289, i32 4
  store i8 55, ptr %t294
  %t295 = alloca i32
  store i32 0, ptr %t295
  br label %str_loop_cond60
str_loop_cond60:
  %t296 = load i32, ptr %t295
  %t297 = icmp slt i32 %t296, 5
  br i1 %t297, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t298 = icmp slt i32 %t296, 5
  br i1 %t298, label %str_copy62, label %str_pad63
str_copy62:
  %t299 = getelementptr i8, ptr %t289, i32 %t296
  %t300 = load i8, ptr %t299
  %t301 = getelementptr i8, ptr %t16, i32 %t296
  store i8 %t300, ptr %t301
  br label %str_loop_inc64
str_pad63:
  %t302 = getelementptr i8, ptr %t16, i32 %t296
  store i8 32, ptr %t302
  br label %str_loop_inc64
str_loop_inc64:
  %t303 = add i32 %t296, 1
  store i32 %t303, ptr %t295
  br label %str_loop_cond60
str_loop_end65:
  %t304 = load i32, ptr %t31
  %t305 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t304, ptr %t305, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t306 = load i32, ptr %t31
  %t307 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t306, ptr %t307, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t308 = load i32, ptr %t31
  %t309 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t308, ptr %t309, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t310 = load i32, ptr %t31
  %t311 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t312 = alloca i32, i32 4
  %t313 = getelementptr i32, ptr %t312, i32 0
  store i32 13, ptr %t313
  %t314 = getelementptr i32, ptr %t312, i32 1
  store i32 13, ptr %t314
  %t315 = getelementptr i32, ptr %t312, i32 2
  store i32 17, ptr %t315
  %t316 = getelementptr i32, ptr %t312, i32 3
  store i32 17, ptr %t316
  %t317 = alloca ptr, i32 6
  %t318 = getelementptr ptr, ptr %t317, i32 0
  store ptr %t313, ptr %t318
  %t319 = getelementptr ptr, ptr %t317, i32 1
  store ptr %t314, ptr %t319
  %t320 = getelementptr ptr, ptr %t317, i32 2
  store ptr %t13, ptr %t320
  %t321 = getelementptr ptr, ptr %t317, i32 3
  store ptr %t315, ptr %t321
  %t322 = getelementptr ptr, ptr %t317, i32 4
  store ptr %t316, ptr %t322
  %t323 = getelementptr ptr, ptr %t317, i32 5
  store ptr %t14, ptr %t323
  %t324 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t310, ptr %t311, ptr %t317, ptr %t324, i32 6, i32 0)
  br label %bb21
bb21:
  %t325 = load i32, ptr %t31
  %t326 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t327 = alloca i32, i32 4
  %t328 = getelementptr i32, ptr %t327, i32 0
  store i32 5, ptr %t328
  %t329 = getelementptr i32, ptr %t327, i32 1
  store i32 5, ptr %t329
  %t330 = getelementptr i32, ptr %t327, i32 2
  store i32 5, ptr %t330
  %t331 = getelementptr i32, ptr %t327, i32 3
  store i32 5, ptr %t331
  %t332 = alloca ptr, i32 6
  %t333 = getelementptr ptr, ptr %t332, i32 0
  store ptr %t328, ptr %t333
  %t334 = getelementptr ptr, ptr %t332, i32 1
  store ptr %t329, ptr %t334
  %t335 = getelementptr ptr, ptr %t332, i32 2
  store ptr %t16, ptr %t335
  %t336 = getelementptr ptr, ptr %t332, i32 3
  store ptr %t330, ptr %t336
  %t337 = getelementptr ptr, ptr %t332, i32 4
  store ptr %t331, ptr %t337
  %t338 = getelementptr ptr, ptr %t332, i32 5
  store ptr %t16, ptr %t338
  %t339 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t325, ptr %t326, ptr %t332, ptr %t339, i32 6, i32 0)
  br label %bb22
bb22:
  %t340 = load i32, ptr %t31
  %t341 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t342 = alloca i32, i32 4
  %t343 = getelementptr i32, ptr %t342, i32 0
  store i32 17, ptr %t343
  %t344 = getelementptr i32, ptr %t342, i32 1
  store i32 17, ptr %t344
  %t345 = getelementptr i32, ptr %t342, i32 2
  store i32 20, ptr %t345
  %t346 = getelementptr i32, ptr %t342, i32 3
  store i32 20, ptr %t346
  %t347 = alloca ptr, i32 6
  %t348 = getelementptr ptr, ptr %t347, i32 0
  store ptr %t343, ptr %t348
  %t349 = getelementptr ptr, ptr %t347, i32 1
  store ptr %t344, ptr %t349
  %t350 = getelementptr ptr, ptr %t347, i32 2
  store ptr %t15, ptr %t350
  %t351 = getelementptr ptr, ptr %t347, i32 3
  store ptr %t345, ptr %t351
  %t352 = getelementptr ptr, ptr %t347, i32 4
  store ptr %t346, ptr %t352
  %t353 = getelementptr ptr, ptr %t347, i32 5
  store ptr %t17, ptr %t353
  %t354 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t340, ptr %t341, ptr %t347, ptr %t354, i32 6, i32 0)
  br label %bb23
bb23:
  %t355 = load i32, ptr %t32
  store i32 %t355, ptr %t34
  %t356 = load i32, ptr %t33
  %t357 = getelementptr [74 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t356, ptr %t357, ptr null, ptr null, i32 0, i32 0)
  br label %L41000
L41000:
  br label %bb26
bb26:
  %t358 = load i32, ptr %t31
  %t359 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t358, ptr %t359, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t360 = load i32, ptr %t31
  %t361 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t360, ptr %t361, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t362 = load i32, ptr %t31
  %t363 = getelementptr [58 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t362, ptr %t363, ptr null, ptr null, i32 0, i32 0)
  br label %bb29
bb29:
  %t364 = load i32, ptr %t31
  %t365 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t364, ptr %t365, ptr null, ptr null, i32 0, i32 0)
  br label %bb30
bb30:
  %t366 = load i32, ptr %t31
  %t367 = load i32, ptr %t27
  %t368 = getelementptr [78 x i8], ptr @str11, i32 0, i32 0
  %t369 = alloca i32, i32 1
  %t370 = getelementptr i32, ptr %t369, i32 0
  store i32 %t367, ptr %t370
  %t371 = alloca ptr, i32 1
  %t372 = getelementptr ptr, ptr %t371, i32 0
  store ptr %t370, ptr %t372
  %t373 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t366, ptr %t368, ptr %t371, ptr %t373, i32 1, i32 0)
  br label %bb31
bb31:
  %t374 = load i32, ptr %t33
  %t375 = getelementptr [325 x i8], ptr @str13, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t374, ptr %t375, ptr null, ptr null, i32 0, i32 0)
  br label %L41099
L41099:
  br label %bb33
bb33:
  %t376 = sext i32 10 to i64
  %t377 = sext i32 10 to i64
  %t378 = mul i64 1, %t377
  %t379 = sext i32 10 to i64
  %t380 = sext i32 10 to i64
  %t381 = mul i64 1, %t380
  %t382 = sext i32 10 to i64
  %t383 = sext i32 10 to i64
  %t384 = mul i64 1, %t383
  %t385 = sext i32 10 to i64
  %t386 = sext i32 10 to i64
  %t387 = mul i64 1, %t386
  %t388 = sext i32 10 to i64
  %t389 = sext i32 10 to i64
  %t390 = mul i64 1, %t389
  %t391 = sext i32 10 to i64
  %t392 = sext i32 10 to i64
  %t393 = mul i64 1, %t392
  %t394 = sext i32 10 to i64
  %t395 = sext i32 10 to i64
  %t396 = mul i64 1, %t395
  %t397 = sext i32 10 to i64
  %t398 = sext i32 10 to i64
  %t399 = mul i64 1, %t398
  %t400 = sext i32 10 to i64
  %t401 = sext i32 10 to i64
  %t402 = mul i64 1, %t401
  %t403 = sext i32 4 to i64
  %t404 = sext i32 4 to i64
  call void @sn408_(ptr %t0, ptr %t1, ptr %t2, ptr %t3, ptr %t4, ptr %t11, ptr %t12, ptr %t7, ptr %t8, i64 %t403, i64 %t404)
  br label %bb34
bb34:
  %t405 = load i32, ptr %t34
  %t406 = getelementptr [7 x i8], ptr @str14, i32 0, i32 0
  %t407 = call i32 @col6forge_open_ex(i32 %t405, ptr null, i32 0, ptr %t406, i32 6, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, i32 132, i32 1)
  br label %bb35
bb35:
  br label %do_prelude66
do_prelude66:
  store i32 1, ptr %t35
  %t408 = icmp sle i32 1, 10
  %t409 = icmp ne i32 1, 0
  br i1 %t409, label %do_trip_range69, label %do_trip_zero_step70
do_trip_zero_step70:
  %t410 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t410, i32 142, i32 7)
  %t411 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t411)
  call void @llvm.trap()
  unreachable
do_trip_range69:
  br i1 %t408, label %do_trip_calc67, label %do_trip_empty68
do_trip_calc67:
  %t412 = sub i32 10, 1
  %t413 = add i32 %t412, 1
  %t414 = sdiv i32 %t413, 1
  %t415 = sext i32 %t414 to i64
  br label %do_trip_done71
do_trip_empty68:
  br label %do_trip_done71
do_trip_done71:
  %t416 = phi i64 [ %t415, %do_trip_calc67 ], [ 0, %do_trip_empty68 ]
  br label %do_test72
do_test72:
  %t417 = phi i64 [ 0, %do_trip_done71 ], [ %t418, %do_inc73 ]
  %t419 = icmp slt i64 %t417, %t416
  br i1 %t419, label %bb36, label %bb41
bb36:
  %t420 = load i32, ptr %t35
  %t421 = sext i32 %t420 to i64
  %t422 = sub i64 %t421, 1
  %t423 = mul i64 %t422, 1
  %t424 = add i64 0, %t423
  %t425 = getelementptr float, ptr %t3, i64 %t424
  %t426 = load float, ptr %t425
  store float %t426, ptr %t36
  %t427 = load i32, ptr %t35
  %t428 = sext i32 %t427 to i64
  %t429 = sub i64 %t428, 1
  %t430 = mul i64 %t429, 1
  %t431 = add i64 0, %t430
  %t432 = mul i64 %t431, 4
  %t433 = getelementptr i8, ptr %t7, i64 %t432
  %t434 = alloca i32
  store i32 0, ptr %t434
  br label %str_loop_cond74
str_loop_cond74:
  %t435 = load i32, ptr %t434
  %t436 = icmp slt i32 %t435, 4
  br i1 %t436, label %str_loop_body75, label %str_loop_end79
str_loop_body75:
  %t437 = icmp slt i32 %t435, 4
  br i1 %t437, label %str_copy76, label %str_pad77
str_copy76:
  %t438 = getelementptr i8, ptr %t433, i32 %t435
  %t439 = load i8, ptr %t438
  %t440 = getelementptr i8, ptr %t5, i32 %t435
  store i8 %t439, ptr %t440
  br label %str_loop_inc78
str_pad77:
  %t441 = getelementptr i8, ptr %t5, i32 %t435
  store i8 32, ptr %t441
  br label %str_loop_inc78
str_loop_inc78:
  %t442 = add i32 %t435, 1
  store i32 %t442, ptr %t434
  br label %str_loop_cond74
str_loop_end79:
  %t443 = load i32, ptr %t35
  %t444 = sext i32 %t443 to i64
  %t445 = sub i64 %t444, 1
  %t446 = mul i64 %t445, 1
  %t447 = add i64 0, %t446
  %t448 = getelementptr i32, ptr %t11, i64 %t447
  %t449 = load i32, ptr %t448
  %t450 = trunc i32 %t449 to i1
  %t451 = zext i1 %t450 to i32
  store i32 %t451, ptr %t9
  %t452 = load i32, ptr %t34
  %t453 = call i32 @col6forge_stream_rec_guard(i32 %t452)
  %t454 = load i32, ptr %t34
  %t455 = load i32, ptr %t35
  %t456 = load i32, ptr %t35
  %t457 = load float, ptr %t36
  %t458 = load i32, ptr %t9
  %t459 = trunc i32 %t458 to i1
  %t460 = alloca ptr, i32 4
  %t461 = getelementptr ptr, ptr %t460, i32 0
  store ptr %t35, ptr %t461
  %t462 = getelementptr ptr, ptr %t460, i32 1
  store ptr %t36, ptr %t462
  %t463 = getelementptr ptr, ptr %t460, i32 2
  store ptr %t5, ptr %t463
  %t464 = getelementptr ptr, ptr %t460, i32 3
  store ptr %t9, ptr %t464
  %t465 = getelementptr [5 x i8], ptr @str17, i32 0, i32 0
  %t466 = alloca i32, i32 4
  %t467 = getelementptr i32, ptr %t466, i32 0
  store i32 0, ptr %t467
  %t468 = getelementptr i32, ptr %t466, i32 1
  store i32 0, ptr %t468
  %t469 = getelementptr i32, ptr %t466, i32 2
  store i32 4, ptr %t469
  %t470 = getelementptr i32, ptr %t466, i32 3
  store i32 0, ptr %t470
  call void @col6forge_write_direct_typed(i32 %t454, i32 %t455, ptr %t460, ptr %t465, ptr %t466, i32 4)
  br label %L41001
L41001:
  br label %do_inc73
do_inc73:
  %t471 = load i32, ptr %t35
  %t472 = add i32 %t471, 1
  store i32 %t472, ptr %t35
  %t418 = add i64 %t417, 1
  br label %do_test72
bb41:
  store i32 1, ptr %t37
  store i32 0, ptr %t38
  br label %do_prelude80
do_prelude80:
  store i32 1, ptr %t35
  %t473 = icmp sle i32 1, 10
  %t474 = icmp ne i32 1, 0
  br i1 %t474, label %do_trip_range83, label %do_trip_zero_step84
do_trip_zero_step84:
  %t475 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t475, i32 151, i32 7)
  %t476 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t476)
  call void @llvm.trap()
  unreachable
do_trip_range83:
  br i1 %t473, label %do_trip_calc81, label %do_trip_empty82
do_trip_calc81:
  %t477 = sub i32 10, 1
  %t478 = add i32 %t477, 1
  %t479 = sdiv i32 %t478, 1
  %t480 = sext i32 %t479 to i64
  br label %do_trip_done85
do_trip_empty82:
  br label %do_trip_done85
do_trip_done85:
  %t481 = phi i64 [ %t480, %do_trip_calc81 ], [ 0, %do_trip_empty82 ]
  br label %do_test86
do_test86:
  %t482 = phi i64 [ 0, %do_trip_done85 ], [ %t483, %do_inc87 ]
  %t484 = icmp slt i64 %t482, %t481
  br i1 %t484, label %bb44, label %bb57
bb44:
  %t485 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t485, i32 152, i32 7)
  %t486 = load i32, ptr %t34
  %t487 = load i32, ptr %t35
  %t488 = alloca ptr, i32 4
  %t489 = getelementptr ptr, ptr %t488, i32 0
  store ptr %t39, ptr %t489
  %t490 = getelementptr ptr, ptr %t488, i32 1
  store ptr %t40, ptr %t490
  %t491 = getelementptr ptr, ptr %t488, i32 2
  store ptr %t6, ptr %t491
  %t492 = getelementptr ptr, ptr %t488, i32 3
  store ptr %t10, ptr %t492
  %t493 = getelementptr [5 x i8], ptr @str17, i32 0, i32 0
  %t494 = alloca i32, i32 4
  %t495 = getelementptr i32, ptr %t494, i32 0
  store i32 0, ptr %t495
  %t496 = getelementptr i32, ptr %t494, i32 1
  store i32 0, ptr %t496
  %t497 = getelementptr i32, ptr %t494, i32 2
  store i32 4, ptr %t497
  %t498 = getelementptr i32, ptr %t494, i32 3
  store i32 0, ptr %t498
  call i32 @col6forge_read_direct_typed(i32 %t486, i32 %t487, ptr %t488, ptr %t493, ptr %t494, i32 4)
  call void @col6forge_clear_runtime_source_context()
  br label %bb45
bb45:
  %t499 = load i32, ptr %t35
  %t500 = load i32, ptr %t39
  %t501 = icmp ne i32 %t499, %t500
  br i1 %t501, label %if_then88, label %bb46
if_then88:
  br label %L20010
bb46:
  %t502 = load i32, ptr %t35
  %t503 = sext i32 %t502 to i64
  %t504 = sub i64 %t503, 1
  %t505 = mul i64 %t504, 1
  %t506 = add i64 0, %t505
  %t507 = mul i64 %t506, 4
  %t508 = getelementptr i8, ptr %t7, i64 %t507
  %t509 = call i32 @col6forge_char_compare(ptr %t6, i32 4, ptr %t508, i32 4)
  %t510 = icmp ne i32 %t509, 0
  br i1 %t510, label %if_then89, label %bb47
if_then89:
  br label %L20010
bb47:
  %t511 = load i32, ptr %t10
  %t512 = trunc i32 %t511 to i1
  %t513 = load i32, ptr %t35
  %t514 = sext i32 %t513 to i64
  %t515 = sub i64 %t514, 1
  %t516 = mul i64 %t515, 1
  %t517 = add i64 0, %t516
  %t518 = getelementptr i32, ptr %t11, i64 %t517
  %t519 = load i32, ptr %t518
  %t520 = trunc i32 %t519 to i1
  %t521 = xor i1 %t520, true
  %t522 = and i1 %t512, %t521
  %t523 = load i32, ptr %t10
  %t524 = trunc i32 %t523 to i1
  %t525 = xor i1 %t524, true
  %t526 = load i32, ptr %t35
  %t527 = sext i32 %t526 to i64
  %t528 = sub i64 %t527, 1
  %t529 = mul i64 %t528, 1
  %t530 = add i64 0, %t529
  %t531 = getelementptr i32, ptr %t11, i64 %t530
  %t532 = load i32, ptr %t531
  %t533 = trunc i32 %t532 to i1
  %t534 = and i1 %t525, %t533
  %t535 = or i1 %t522, %t534
  br i1 %t535, label %if_then90, label %bb48
if_then90:
  br label %L20010
bb48:
  %t536 = load float, ptr %t40
  %t537 = load i32, ptr %t35
  %t538 = sext i32 %t537 to i64
  %t539 = sub i64 %t538, 1
  %t540 = mul i64 %t539, 1
  %t541 = add i64 0, %t540
  %t542 = getelementptr float, ptr %t3, i64 %t541
  %t543 = load float, ptr %t542
  %t544 = fcmp une float %t536, %t543
  br i1 %t544, label %if_then91, label %bb49
if_then91:
  br label %L20010
bb49:
  br label %L41002
L20010:
  %t545 = load i32, ptr %t38
  %t546 = add i32 %t545, 1
  store i32 %t546, ptr %t38
  br label %bb51
bb51:
  %t547 = load i32, ptr %t38
  %t548 = icmp sle i32 %t547, 1
  br i1 %t548, label %if_then92, label %bb52
if_then92:
  %t549 = load i32, ptr %t24
  %t550 = add i32 %t549, 1
  store i32 %t550, ptr %t24
  br label %bb52
bb52:
  %t551 = load i32, ptr %t33
  %t552 = load i32, ptr %t37
  %t553 = load i32, ptr %t37
  %t554 = load i32, ptr %t35
  %t555 = getelementptr [28 x i8], ptr @str18, i32 0, i32 0
  %t556 = alloca i32, i32 2
  %t557 = getelementptr i32, ptr %t556, i32 0
  store i32 %t553, ptr %t557
  %t558 = getelementptr i32, ptr %t556, i32 1
  store i32 %t554, ptr %t558
  %t559 = alloca ptr, i32 2
  %t560 = getelementptr ptr, ptr %t559, i32 0
  store ptr %t557, ptr %t560
  %t561 = getelementptr ptr, ptr %t559, i32 1
  store ptr %t558, ptr %t561
  %t562 = getelementptr [3 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t551, ptr %t555, ptr %t559, ptr %t562, i32 2, i32 0)
  br label %bb53
bb53:
  %t563 = load i32, ptr %t33
  %t564 = load i32, ptr %t39
  %t565 = load float, ptr %t40
  %t566 = load i32, ptr %t10
  %t567 = trunc i32 %t566 to i1
  %t568 = load i32, ptr %t35
  %t569 = load i32, ptr %t35
  %t570 = sext i32 %t569 to i64
  %t571 = sub i64 %t570, 1
  %t572 = mul i64 %t571, 1
  %t573 = add i64 0, %t572
  %t574 = getelementptr float, ptr %t3, i64 %t573
  %t575 = load i32, ptr %t35
  %t576 = sext i32 %t575 to i64
  %t577 = sub i64 %t576, 1
  %t578 = mul i64 %t577, 1
  %t579 = add i64 0, %t578
  %t580 = getelementptr float, ptr %t3, i64 %t579
  %t581 = load float, ptr %t580
  %t582 = load i32, ptr %t35
  %t583 = sext i32 %t582 to i64
  %t584 = sub i64 %t583, 1
  %t585 = mul i64 %t584, 1
  %t586 = add i64 0, %t585
  %t587 = mul i64 %t586, 4
  %t588 = getelementptr i8, ptr %t7, i64 %t587
  %t589 = load i32, ptr %t35
  %t590 = sext i32 %t589 to i64
  %t591 = sub i64 %t590, 1
  %t592 = mul i64 %t591, 1
  %t593 = add i64 0, %t592
  %t594 = mul i64 %t593, 4
  %t595 = getelementptr i8, ptr %t7, i64 %t594
  %t596 = load i32, ptr %t35
  %t597 = sext i32 %t596 to i64
  %t598 = sub i64 %t597, 1
  %t599 = mul i64 %t598, 1
  %t600 = add i64 0, %t599
  %t601 = getelementptr i32, ptr %t11, i64 %t600
  %t602 = load i32, ptr %t35
  %t603 = sext i32 %t602 to i64
  %t604 = sub i64 %t603, 1
  %t605 = mul i64 %t604, 1
  %t606 = add i64 0, %t605
  %t607 = getelementptr i32, ptr %t11, i64 %t606
  %t608 = load i32, ptr %t607
  %t609 = trunc i32 %t608 to i1
  %t610 = fpext float %t565 to double
  %t611 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t610)
  %t612 = select i1 %t567, i32 84, i32 70
  %t613 = fpext float %t581 to double
  %t614 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t613)
  %t615 = select i1 %t609, i32 84, i32 70
  %t616 = getelementptr [89 x i8], ptr @str20, i32 0, i32 0
  %t617 = alloca i32, i32 8
  %t618 = getelementptr i32, ptr %t617, i32 0
  store i32 %t564, ptr %t618
  %t619 = getelementptr i32, ptr %t617, i32 1
  store i32 4, ptr %t619
  %t620 = getelementptr i32, ptr %t617, i32 2
  store i32 4, ptr %t620
  %t621 = getelementptr i32, ptr %t617, i32 3
  store i32 %t612, ptr %t621
  %t622 = getelementptr i32, ptr %t617, i32 4
  store i32 %t568, ptr %t622
  %t623 = getelementptr i32, ptr %t617, i32 5
  store i32 4, ptr %t623
  %t624 = getelementptr i32, ptr %t617, i32 6
  store i32 4, ptr %t624
  %t625 = getelementptr i32, ptr %t617, i32 7
  store i32 %t615, ptr %t625
  %t626 = alloca ptr, i32 12
  %t627 = getelementptr ptr, ptr %t626, i32 0
  store ptr %t618, ptr %t627
  %t628 = getelementptr ptr, ptr %t626, i32 1
  store ptr %t611, ptr %t628
  %t629 = getelementptr ptr, ptr %t626, i32 2
  store ptr %t619, ptr %t629
  %t630 = getelementptr ptr, ptr %t626, i32 3
  store ptr %t620, ptr %t630
  %t631 = getelementptr ptr, ptr %t626, i32 4
  store ptr %t6, ptr %t631
  %t632 = getelementptr ptr, ptr %t626, i32 5
  store ptr %t621, ptr %t632
  %t633 = getelementptr ptr, ptr %t626, i32 6
  store ptr %t622, ptr %t633
  %t634 = getelementptr ptr, ptr %t626, i32 7
  store ptr %t614, ptr %t634
  %t635 = getelementptr ptr, ptr %t626, i32 8
  store ptr %t623, ptr %t635
  %t636 = getelementptr ptr, ptr %t626, i32 9
  store ptr %t624, ptr %t636
  %t637 = getelementptr ptr, ptr %t626, i32 10
  store ptr %t595, ptr %t637
  %t638 = getelementptr ptr, ptr %t626, i32 11
  store ptr %t625, ptr %t638
  %t639 = getelementptr [13 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t563, ptr %t616, ptr %t626, ptr %t639, i32 12, i32 0)
  br label %L70010
L70010:
  br label %L70020
L70020:
  br label %L41002
L41002:
  br label %do_inc87
do_inc87:
  %t640 = load i32, ptr %t35
  %t641 = add i32 %t640, 1
  store i32 %t641, ptr %t35
  %t483 = add i64 %t482, 1
  br label %do_test86
bb57:
  %t642 = load i32, ptr %t38
  %t643 = sub i32 %t642, 0
  %t644 = icmp slt i32 %t643, 0
  br i1 %t644, label %L11, label %arith_if_zero93
arith_if_zero93:
  %t645 = icmp eq i32 %t643, 0
  br i1 %t645, label %L10010, label %L11
L10010:
  %t646 = load i32, ptr %t23
  %t647 = add i32 %t646, 1
  store i32 %t647, ptr %t23
  br label %bb59
bb59:
  %t648 = load i32, ptr %t33
  %t649 = load i32, ptr %t37
  %t650 = getelementptr [19 x i8], ptr @str22, i32 0, i32 0
  %t651 = alloca i32, i32 1
  %t652 = getelementptr i32, ptr %t651, i32 0
  store i32 %t649, ptr %t652
  %t653 = alloca ptr, i32 1
  %t654 = getelementptr ptr, ptr %t653, i32 0
  store ptr %t652, ptr %t654
  %t655 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t648, ptr %t650, ptr %t653, ptr %t655, i32 1, i32 0)
  br label %L11
L11:
  br label %bb61
bb61:
  store i32 2, ptr %t37
  store i32 0, ptr %t38
  br label %do_prelude94
do_prelude94:
  store i32 1, ptr %t35
  %t656 = icmp sle i32 1, 10
  %t657 = icmp ne i32 1, 0
  br i1 %t657, label %do_trip_range97, label %do_trip_zero_step98
do_trip_zero_step98:
  %t658 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t658, i32 175, i32 7)
  %t659 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t659)
  call void @llvm.trap()
  unreachable
do_trip_range97:
  br i1 %t656, label %do_trip_calc95, label %do_trip_empty96
do_trip_calc95:
  %t660 = sub i32 10, 1
  %t661 = add i32 %t660, 1
  %t662 = sdiv i32 %t661, 1
  %t663 = sext i32 %t662 to i64
  br label %do_trip_done99
do_trip_empty96:
  br label %do_trip_done99
do_trip_done99:
  %t664 = phi i64 [ %t663, %do_trip_calc95 ], [ 0, %do_trip_empty96 ]
  br label %do_test100
do_test100:
  %t665 = phi i64 [ 0, %do_trip_done99 ], [ %t666, %do_inc101 ]
  %t667 = icmp slt i64 %t665, %t664
  br i1 %t667, label %bb64, label %bb76
bb64:
  %t668 = load i32, ptr %t35
  %t669 = sext i32 %t668 to i64
  %t670 = sub i64 %t669, 1
  %t671 = mul i64 %t670, 1
  %t672 = add i64 0, %t671
  %t673 = getelementptr i32, ptr %t0, i64 %t672
  %t674 = load i32, ptr %t673
  store i32 %t674, ptr %t41
  %t675 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t675, i32 177, i32 7)
  %t676 = load i32, ptr %t34
  %t677 = load i32, ptr %t41
  %t678 = alloca ptr, i32 4
  %t679 = getelementptr ptr, ptr %t678, i32 0
  store ptr %t39, ptr %t679
  %t680 = getelementptr ptr, ptr %t678, i32 1
  store ptr %t40, ptr %t680
  %t681 = getelementptr ptr, ptr %t678, i32 2
  store ptr %t6, ptr %t681
  %t682 = getelementptr ptr, ptr %t678, i32 3
  store ptr %t10, ptr %t682
  %t683 = getelementptr [5 x i8], ptr @str17, i32 0, i32 0
  %t684 = alloca i32, i32 4
  %t685 = getelementptr i32, ptr %t684, i32 0
  store i32 0, ptr %t685
  %t686 = getelementptr i32, ptr %t684, i32 1
  store i32 0, ptr %t686
  %t687 = getelementptr i32, ptr %t684, i32 2
  store i32 4, ptr %t687
  %t688 = getelementptr i32, ptr %t684, i32 3
  store i32 0, ptr %t688
  call i32 @col6forge_read_direct_typed(i32 %t676, i32 %t677, ptr %t678, ptr %t683, ptr %t684, i32 4)
  call void @col6forge_clear_runtime_source_context()
  br label %bb66
bb66:
  %t689 = load i32, ptr %t39
  %t690 = load i32, ptr %t41
  %t691 = icmp ne i32 %t689, %t690
  br i1 %t691, label %if_then102, label %bb67
if_then102:
  br label %L20020
bb67:
  %t692 = load i32, ptr %t41
  %t693 = sext i32 %t692 to i64
  %t694 = sub i64 %t693, 1
  %t695 = mul i64 %t694, 1
  %t696 = add i64 0, %t695
  %t697 = mul i64 %t696, 4
  %t698 = getelementptr i8, ptr %t7, i64 %t697
  %t699 = call i32 @col6forge_char_compare(ptr %t6, i32 4, ptr %t698, i32 4)
  %t700 = icmp ne i32 %t699, 0
  br i1 %t700, label %if_then103, label %bb68
if_then103:
  br label %L20020
bb68:
  %t701 = load i32, ptr %t10
  %t702 = trunc i32 %t701 to i1
  %t703 = load i32, ptr %t41
  %t704 = sext i32 %t703 to i64
  %t705 = sub i64 %t704, 1
  %t706 = mul i64 %t705, 1
  %t707 = add i64 0, %t706
  %t708 = getelementptr i32, ptr %t11, i64 %t707
  %t709 = load i32, ptr %t708
  %t710 = trunc i32 %t709 to i1
  %t711 = xor i1 %t710, true
  %t712 = and i1 %t702, %t711
  %t713 = load i32, ptr %t10
  %t714 = trunc i32 %t713 to i1
  %t715 = xor i1 %t714, true
  %t716 = load i32, ptr %t41
  %t717 = sext i32 %t716 to i64
  %t718 = sub i64 %t717, 1
  %t719 = mul i64 %t718, 1
  %t720 = add i64 0, %t719
  %t721 = getelementptr i32, ptr %t11, i64 %t720
  %t722 = load i32, ptr %t721
  %t723 = trunc i32 %t722 to i1
  %t724 = and i1 %t715, %t723
  %t725 = or i1 %t712, %t724
  br i1 %t725, label %if_then104, label %bb69
if_then104:
  br label %L20020
bb69:
  %t726 = load float, ptr %t40
  %t727 = load i32, ptr %t41
  %t728 = sext i32 %t727 to i64
  %t729 = sub i64 %t728, 1
  %t730 = mul i64 %t729, 1
  %t731 = add i64 0, %t730
  %t732 = getelementptr float, ptr %t3, i64 %t731
  %t733 = load float, ptr %t732
  %t734 = fcmp une float %t726, %t733
  br i1 %t734, label %if_then105, label %bb70
if_then105:
  br label %L20020
bb70:
  br label %L41013
L20020:
  %t735 = load i32, ptr %t38
  %t736 = add i32 %t735, 1
  store i32 %t736, ptr %t38
  br label %bb72
bb72:
  %t737 = load i32, ptr %t38
  %t738 = icmp sle i32 %t737, 1
  br i1 %t738, label %if_then106, label %bb73
if_then106:
  %t739 = load i32, ptr %t24
  %t740 = add i32 %t739, 1
  store i32 %t740, ptr %t24
  br label %bb73
bb73:
  %t741 = load i32, ptr %t33
  %t742 = load i32, ptr %t37
  %t743 = load i32, ptr %t37
  %t744 = load i32, ptr %t41
  %t745 = getelementptr [28 x i8], ptr @str18, i32 0, i32 0
  %t746 = alloca i32, i32 2
  %t747 = getelementptr i32, ptr %t746, i32 0
  store i32 %t743, ptr %t747
  %t748 = getelementptr i32, ptr %t746, i32 1
  store i32 %t744, ptr %t748
  %t749 = alloca ptr, i32 2
  %t750 = getelementptr ptr, ptr %t749, i32 0
  store ptr %t747, ptr %t750
  %t751 = getelementptr ptr, ptr %t749, i32 1
  store ptr %t748, ptr %t751
  %t752 = getelementptr [3 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t741, ptr %t745, ptr %t749, ptr %t752, i32 2, i32 0)
  br label %bb74
bb74:
  %t753 = load i32, ptr %t33
  %t754 = load i32, ptr %t39
  %t755 = load float, ptr %t40
  %t756 = load i32, ptr %t10
  %t757 = trunc i32 %t756 to i1
  %t758 = load i32, ptr %t41
  %t759 = load i32, ptr %t41
  %t760 = sext i32 %t759 to i64
  %t761 = sub i64 %t760, 1
  %t762 = mul i64 %t761, 1
  %t763 = add i64 0, %t762
  %t764 = getelementptr float, ptr %t3, i64 %t763
  %t765 = load i32, ptr %t41
  %t766 = sext i32 %t765 to i64
  %t767 = sub i64 %t766, 1
  %t768 = mul i64 %t767, 1
  %t769 = add i64 0, %t768
  %t770 = getelementptr float, ptr %t3, i64 %t769
  %t771 = load float, ptr %t770
  %t772 = load i32, ptr %t41
  %t773 = sext i32 %t772 to i64
  %t774 = sub i64 %t773, 1
  %t775 = mul i64 %t774, 1
  %t776 = add i64 0, %t775
  %t777 = mul i64 %t776, 4
  %t778 = getelementptr i8, ptr %t7, i64 %t777
  %t779 = load i32, ptr %t41
  %t780 = sext i32 %t779 to i64
  %t781 = sub i64 %t780, 1
  %t782 = mul i64 %t781, 1
  %t783 = add i64 0, %t782
  %t784 = mul i64 %t783, 4
  %t785 = getelementptr i8, ptr %t7, i64 %t784
  %t786 = load i32, ptr %t41
  %t787 = sext i32 %t786 to i64
  %t788 = sub i64 %t787, 1
  %t789 = mul i64 %t788, 1
  %t790 = add i64 0, %t789
  %t791 = getelementptr i32, ptr %t11, i64 %t790
  %t792 = load i32, ptr %t41
  %t793 = sext i32 %t792 to i64
  %t794 = sub i64 %t793, 1
  %t795 = mul i64 %t794, 1
  %t796 = add i64 0, %t795
  %t797 = getelementptr i32, ptr %t11, i64 %t796
  %t798 = load i32, ptr %t797
  %t799 = trunc i32 %t798 to i1
  %t800 = fpext float %t755 to double
  %t801 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t800)
  %t802 = select i1 %t757, i32 84, i32 70
  %t803 = fpext float %t771 to double
  %t804 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t803)
  %t805 = select i1 %t799, i32 84, i32 70
  %t806 = getelementptr [89 x i8], ptr @str20, i32 0, i32 0
  %t807 = alloca i32, i32 8
  %t808 = getelementptr i32, ptr %t807, i32 0
  store i32 %t754, ptr %t808
  %t809 = getelementptr i32, ptr %t807, i32 1
  store i32 4, ptr %t809
  %t810 = getelementptr i32, ptr %t807, i32 2
  store i32 4, ptr %t810
  %t811 = getelementptr i32, ptr %t807, i32 3
  store i32 %t802, ptr %t811
  %t812 = getelementptr i32, ptr %t807, i32 4
  store i32 %t758, ptr %t812
  %t813 = getelementptr i32, ptr %t807, i32 5
  store i32 4, ptr %t813
  %t814 = getelementptr i32, ptr %t807, i32 6
  store i32 4, ptr %t814
  %t815 = getelementptr i32, ptr %t807, i32 7
  store i32 %t805, ptr %t815
  %t816 = alloca ptr, i32 12
  %t817 = getelementptr ptr, ptr %t816, i32 0
  store ptr %t808, ptr %t817
  %t818 = getelementptr ptr, ptr %t816, i32 1
  store ptr %t801, ptr %t818
  %t819 = getelementptr ptr, ptr %t816, i32 2
  store ptr %t809, ptr %t819
  %t820 = getelementptr ptr, ptr %t816, i32 3
  store ptr %t810, ptr %t820
  %t821 = getelementptr ptr, ptr %t816, i32 4
  store ptr %t6, ptr %t821
  %t822 = getelementptr ptr, ptr %t816, i32 5
  store ptr %t811, ptr %t822
  %t823 = getelementptr ptr, ptr %t816, i32 6
  store ptr %t812, ptr %t823
  %t824 = getelementptr ptr, ptr %t816, i32 7
  store ptr %t804, ptr %t824
  %t825 = getelementptr ptr, ptr %t816, i32 8
  store ptr %t813, ptr %t825
  %t826 = getelementptr ptr, ptr %t816, i32 9
  store ptr %t814, ptr %t826
  %t827 = getelementptr ptr, ptr %t816, i32 10
  store ptr %t785, ptr %t827
  %t828 = getelementptr ptr, ptr %t816, i32 11
  store ptr %t815, ptr %t828
  %t829 = getelementptr [13 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t753, ptr %t806, ptr %t816, ptr %t829, i32 12, i32 0)
  br label %L41013
L41013:
  br label %do_inc101
do_inc101:
  %t830 = load i32, ptr %t35
  %t831 = add i32 %t830, 1
  store i32 %t831, ptr %t35
  %t666 = add i64 %t665, 1
  br label %do_test100
bb76:
  %t832 = load i32, ptr %t38
  %t833 = sub i32 %t832, 0
  %t834 = icmp slt i32 %t833, 0
  br i1 %t834, label %L21, label %arith_if_zero107
arith_if_zero107:
  %t835 = icmp eq i32 %t833, 0
  br i1 %t835, label %L10020, label %L21
L10020:
  %t836 = load i32, ptr %t23
  %t837 = add i32 %t836, 1
  store i32 %t837, ptr %t23
  br label %bb78
bb78:
  %t838 = load i32, ptr %t33
  %t839 = load i32, ptr %t37
  %t840 = getelementptr [19 x i8], ptr @str22, i32 0, i32 0
  %t841 = alloca i32, i32 1
  %t842 = getelementptr i32, ptr %t841, i32 0
  store i32 %t839, ptr %t842
  %t843 = alloca ptr, i32 1
  %t844 = getelementptr ptr, ptr %t843, i32 0
  store ptr %t842, ptr %t844
  %t845 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t838, ptr %t840, ptr %t843, ptr %t845, i32 1, i32 0)
  br label %L21
L21:
  br label %L41014
L41014:
  br label %do_prelude108
do_prelude108:
  store i32 1, ptr %t35
  %t846 = icmp sle i32 1, 10
  %t847 = icmp ne i32 1, 0
  br i1 %t847, label %do_trip_range111, label %do_trip_zero_step112
do_trip_zero_step112:
  %t848 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t848, i32 195, i32 7)
  %t849 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t849)
  call void @llvm.trap()
  unreachable
do_trip_range111:
  br i1 %t846, label %do_trip_calc109, label %do_trip_empty110
do_trip_calc109:
  %t850 = sub i32 10, 1
  %t851 = add i32 %t850, 1
  %t852 = sdiv i32 %t851, 1
  %t853 = sext i32 %t852 to i64
  br label %do_trip_done113
do_trip_empty110:
  br label %do_trip_done113
do_trip_done113:
  %t854 = phi i64 [ %t853, %do_trip_calc109 ], [ 0, %do_trip_empty110 ]
  br label %do_test114
do_test114:
  %t855 = phi i64 [ 0, %do_trip_done113 ], [ %t856, %do_inc115 ]
  %t857 = icmp slt i64 %t855, %t854
  br i1 %t857, label %bb81, label %bb87
bb81:
  %t858 = load i32, ptr %t35
  %t859 = sext i32 %t858 to i64
  %t860 = sub i64 %t859, 1
  %t861 = mul i64 %t860, 1
  %t862 = add i64 0, %t861
  %t863 = getelementptr i32, ptr %t1, i64 %t862
  %t864 = load i32, ptr %t863
  store i32 %t864, ptr %t41
  %t865 = load i32, ptr %t41
  %t866 = sext i32 %t865 to i64
  %t867 = sub i64 %t866, 1
  %t868 = mul i64 %t867, 1
  %t869 = add i64 0, %t868
  %t870 = getelementptr float, ptr %t4, i64 %t869
  %t871 = load float, ptr %t870
  store float %t871, ptr %t36
  %t872 = load i32, ptr %t41
  %t873 = sext i32 %t872 to i64
  %t874 = sub i64 %t873, 1
  %t875 = mul i64 %t874, 1
  %t876 = add i64 0, %t875
  %t877 = mul i64 %t876, 4
  %t878 = getelementptr i8, ptr %t8, i64 %t877
  %t879 = alloca i32
  store i32 0, ptr %t879
  br label %str_loop_cond116
str_loop_cond116:
  %t880 = load i32, ptr %t879
  %t881 = icmp slt i32 %t880, 4
  br i1 %t881, label %str_loop_body117, label %str_loop_end121
str_loop_body117:
  %t882 = icmp slt i32 %t880, 4
  br i1 %t882, label %str_copy118, label %str_pad119
str_copy118:
  %t883 = getelementptr i8, ptr %t878, i32 %t880
  %t884 = load i8, ptr %t883
  %t885 = getelementptr i8, ptr %t5, i32 %t880
  store i8 %t884, ptr %t885
  br label %str_loop_inc120
str_pad119:
  %t886 = getelementptr i8, ptr %t5, i32 %t880
  store i8 32, ptr %t886
  br label %str_loop_inc120
str_loop_inc120:
  %t887 = add i32 %t880, 1
  store i32 %t887, ptr %t879
  br label %str_loop_cond116
str_loop_end121:
  %t888 = load i32, ptr %t41
  %t889 = sext i32 %t888 to i64
  %t890 = sub i64 %t889, 1
  %t891 = mul i64 %t890, 1
  %t892 = add i64 0, %t891
  %t893 = getelementptr i32, ptr %t12, i64 %t892
  %t894 = load i32, ptr %t893
  %t895 = trunc i32 %t894 to i1
  %t896 = zext i1 %t895 to i32
  store i32 %t896, ptr %t9
  %t897 = load i32, ptr %t34
  %t898 = call i32 @col6forge_stream_rec_guard(i32 %t897)
  %t899 = load i32, ptr %t34
  %t900 = load i32, ptr %t41
  %t901 = load i32, ptr %t9
  %t902 = trunc i32 %t901 to i1
  %t903 = load i32, ptr %t41
  %t904 = load float, ptr %t36
  %t905 = alloca ptr, i32 4
  %t906 = getelementptr ptr, ptr %t905, i32 0
  store ptr %t9, ptr %t906
  %t907 = getelementptr ptr, ptr %t905, i32 1
  store ptr %t5, ptr %t907
  %t908 = getelementptr ptr, ptr %t905, i32 2
  store ptr %t41, ptr %t908
  %t909 = getelementptr ptr, ptr %t905, i32 3
  store ptr %t36, ptr %t909
  %t910 = getelementptr [5 x i8], ptr @str23, i32 0, i32 0
  %t911 = alloca i32, i32 4
  %t912 = getelementptr i32, ptr %t911, i32 0
  store i32 0, ptr %t912
  %t913 = getelementptr i32, ptr %t911, i32 1
  store i32 4, ptr %t913
  %t914 = getelementptr i32, ptr %t911, i32 2
  store i32 0, ptr %t914
  %t915 = getelementptr i32, ptr %t911, i32 3
  store i32 0, ptr %t915
  call void @col6forge_write_direct_typed(i32 %t899, i32 %t900, ptr %t905, ptr %t910, ptr %t911, i32 4)
  br label %L41015
L41015:
  br label %do_inc115
do_inc115:
  %t916 = load i32, ptr %t35
  %t917 = add i32 %t916, 1
  store i32 %t917, ptr %t35
  %t856 = add i64 %t855, 1
  br label %do_test114
bb87:
  store i32 3, ptr %t37
  store i32 0, ptr %t38
  br label %do_prelude122
do_prelude122:
  store i32 1, ptr %t35
  %t918 = icmp sle i32 1, 10
  %t919 = icmp ne i32 1, 0
  br i1 %t919, label %do_trip_range125, label %do_trip_zero_step126
do_trip_zero_step126:
  %t920 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t920, i32 205, i32 7)
  %t921 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t921)
  call void @llvm.trap()
  unreachable
do_trip_range125:
  br i1 %t918, label %do_trip_calc123, label %do_trip_empty124
do_trip_calc123:
  %t922 = sub i32 10, 1
  %t923 = add i32 %t922, 1
  %t924 = sdiv i32 %t923, 1
  %t925 = sext i32 %t924 to i64
  br label %do_trip_done127
do_trip_empty124:
  br label %do_trip_done127
do_trip_done127:
  %t926 = phi i64 [ %t925, %do_trip_calc123 ], [ 0, %do_trip_empty124 ]
  br label %do_test128
do_test128:
  %t927 = phi i64 [ 0, %do_trip_done127 ], [ %t928, %do_inc129 ]
  %t929 = icmp slt i64 %t927, %t926
  br i1 %t929, label %bb90, label %bb101
bb90:
  %t930 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t930, i32 206, i32 7)
  %t931 = load i32, ptr %t34
  %t932 = load i32, ptr %t35
  %t933 = alloca ptr, i32 4
  %t934 = getelementptr ptr, ptr %t933, i32 0
  store ptr %t10, ptr %t934
  %t935 = getelementptr ptr, ptr %t933, i32 1
  store ptr %t6, ptr %t935
  %t936 = getelementptr ptr, ptr %t933, i32 2
  store ptr %t41, ptr %t936
  %t937 = getelementptr ptr, ptr %t933, i32 3
  store ptr %t40, ptr %t937
  %t938 = getelementptr [5 x i8], ptr @str23, i32 0, i32 0
  %t939 = alloca i32, i32 4
  %t940 = getelementptr i32, ptr %t939, i32 0
  store i32 0, ptr %t940
  %t941 = getelementptr i32, ptr %t939, i32 1
  store i32 4, ptr %t941
  %t942 = getelementptr i32, ptr %t939, i32 2
  store i32 0, ptr %t942
  %t943 = getelementptr i32, ptr %t939, i32 3
  store i32 0, ptr %t943
  call i32 @col6forge_read_direct_typed(i32 %t931, i32 %t932, ptr %t933, ptr %t938, ptr %t939, i32 4)
  call void @col6forge_clear_runtime_source_context()
  br label %bb91
bb91:
  %t944 = load i32, ptr %t41
  %t945 = load i32, ptr %t35
  %t946 = icmp ne i32 %t944, %t945
  br i1 %t946, label %if_then130, label %bb92
if_then130:
  br label %L20030
bb92:
  %t947 = load i32, ptr %t35
  %t948 = sext i32 %t947 to i64
  %t949 = sub i64 %t948, 1
  %t950 = mul i64 %t949, 1
  %t951 = add i64 0, %t950
  %t952 = mul i64 %t951, 4
  %t953 = getelementptr i8, ptr %t8, i64 %t952
  %t954 = call i32 @col6forge_char_compare(ptr %t6, i32 4, ptr %t953, i32 4)
  %t955 = icmp ne i32 %t954, 0
  br i1 %t955, label %if_then131, label %bb93
if_then131:
  br label %L20030
bb93:
  %t956 = load i32, ptr %t10
  %t957 = trunc i32 %t956 to i1
  %t958 = load i32, ptr %t35
  %t959 = sext i32 %t958 to i64
  %t960 = sub i64 %t959, 1
  %t961 = mul i64 %t960, 1
  %t962 = add i64 0, %t961
  %t963 = getelementptr i32, ptr %t12, i64 %t962
  %t964 = load i32, ptr %t963
  %t965 = trunc i32 %t964 to i1
  %t966 = xor i1 %t965, true
  %t967 = and i1 %t957, %t966
  %t968 = load i32, ptr %t10
  %t969 = trunc i32 %t968 to i1
  %t970 = xor i1 %t969, true
  %t971 = load i32, ptr %t35
  %t972 = sext i32 %t971 to i64
  %t973 = sub i64 %t972, 1
  %t974 = mul i64 %t973, 1
  %t975 = add i64 0, %t974
  %t976 = getelementptr i32, ptr %t12, i64 %t975
  %t977 = load i32, ptr %t976
  %t978 = trunc i32 %t977 to i1
  %t979 = and i1 %t970, %t978
  %t980 = or i1 %t967, %t979
  br i1 %t980, label %if_then132, label %bb94
if_then132:
  br label %L20030
bb94:
  %t981 = load float, ptr %t40
  %t982 = load i32, ptr %t41
  %t983 = sext i32 %t982 to i64
  %t984 = sub i64 %t983, 1
  %t985 = mul i64 %t984, 1
  %t986 = add i64 0, %t985
  %t987 = getelementptr float, ptr %t4, i64 %t986
  %t988 = load float, ptr %t987
  %t989 = fcmp une float %t981, %t988
  br i1 %t989, label %if_then133, label %bb95
if_then133:
  br label %L20030
bb95:
  br label %L41016
L20030:
  %t990 = load i32, ptr %t38
  %t991 = add i32 %t990, 1
  store i32 %t991, ptr %t38
  br label %bb97
bb97:
  %t992 = load i32, ptr %t38
  %t993 = icmp sle i32 %t992, 1
  br i1 %t993, label %if_then134, label %bb98
if_then134:
  %t994 = load i32, ptr %t24
  %t995 = add i32 %t994, 1
  store i32 %t995, ptr %t24
  br label %bb98
bb98:
  %t996 = load i32, ptr %t33
  %t997 = load i32, ptr %t37
  %t998 = load i32, ptr %t37
  %t999 = load i32, ptr %t35
  %t1000 = getelementptr [28 x i8], ptr @str18, i32 0, i32 0
  %t1001 = alloca i32, i32 2
  %t1002 = getelementptr i32, ptr %t1001, i32 0
  store i32 %t998, ptr %t1002
  %t1003 = getelementptr i32, ptr %t1001, i32 1
  store i32 %t999, ptr %t1003
  %t1004 = alloca ptr, i32 2
  %t1005 = getelementptr ptr, ptr %t1004, i32 0
  store ptr %t1002, ptr %t1005
  %t1006 = getelementptr ptr, ptr %t1004, i32 1
  store ptr %t1003, ptr %t1006
  %t1007 = getelementptr [3 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t996, ptr %t1000, ptr %t1004, ptr %t1007, i32 2, i32 0)
  br label %bb99
bb99:
  %t1008 = load i32, ptr %t33
  %t1009 = load i32, ptr %t41
  %t1010 = load float, ptr %t40
  %t1011 = load i32, ptr %t10
  %t1012 = trunc i32 %t1011 to i1
  %t1013 = load i32, ptr %t35
  %t1014 = load i32, ptr %t35
  %t1015 = sext i32 %t1014 to i64
  %t1016 = sub i64 %t1015, 1
  %t1017 = mul i64 %t1016, 1
  %t1018 = add i64 0, %t1017
  %t1019 = getelementptr float, ptr %t4, i64 %t1018
  %t1020 = load i32, ptr %t35
  %t1021 = sext i32 %t1020 to i64
  %t1022 = sub i64 %t1021, 1
  %t1023 = mul i64 %t1022, 1
  %t1024 = add i64 0, %t1023
  %t1025 = getelementptr float, ptr %t4, i64 %t1024
  %t1026 = load float, ptr %t1025
  %t1027 = load i32, ptr %t35
  %t1028 = sext i32 %t1027 to i64
  %t1029 = sub i64 %t1028, 1
  %t1030 = mul i64 %t1029, 1
  %t1031 = add i64 0, %t1030
  %t1032 = mul i64 %t1031, 4
  %t1033 = getelementptr i8, ptr %t8, i64 %t1032
  %t1034 = load i32, ptr %t35
  %t1035 = sext i32 %t1034 to i64
  %t1036 = sub i64 %t1035, 1
  %t1037 = mul i64 %t1036, 1
  %t1038 = add i64 0, %t1037
  %t1039 = mul i64 %t1038, 4
  %t1040 = getelementptr i8, ptr %t8, i64 %t1039
  %t1041 = load i32, ptr %t35
  %t1042 = sext i32 %t1041 to i64
  %t1043 = sub i64 %t1042, 1
  %t1044 = mul i64 %t1043, 1
  %t1045 = add i64 0, %t1044
  %t1046 = getelementptr i32, ptr %t12, i64 %t1045
  %t1047 = load i32, ptr %t35
  %t1048 = sext i32 %t1047 to i64
  %t1049 = sub i64 %t1048, 1
  %t1050 = mul i64 %t1049, 1
  %t1051 = add i64 0, %t1050
  %t1052 = getelementptr i32, ptr %t12, i64 %t1051
  %t1053 = load i32, ptr %t1052
  %t1054 = trunc i32 %t1053 to i1
  %t1055 = fpext float %t1010 to double
  %t1056 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1055)
  %t1057 = select i1 %t1012, i32 84, i32 70
  %t1058 = fpext float %t1026 to double
  %t1059 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1058)
  %t1060 = select i1 %t1054, i32 84, i32 70
  %t1061 = getelementptr [89 x i8], ptr @str20, i32 0, i32 0
  %t1062 = alloca i32, i32 8
  %t1063 = getelementptr i32, ptr %t1062, i32 0
  store i32 %t1009, ptr %t1063
  %t1064 = getelementptr i32, ptr %t1062, i32 1
  store i32 4, ptr %t1064
  %t1065 = getelementptr i32, ptr %t1062, i32 2
  store i32 4, ptr %t1065
  %t1066 = getelementptr i32, ptr %t1062, i32 3
  store i32 %t1057, ptr %t1066
  %t1067 = getelementptr i32, ptr %t1062, i32 4
  store i32 %t1013, ptr %t1067
  %t1068 = getelementptr i32, ptr %t1062, i32 5
  store i32 4, ptr %t1068
  %t1069 = getelementptr i32, ptr %t1062, i32 6
  store i32 4, ptr %t1069
  %t1070 = getelementptr i32, ptr %t1062, i32 7
  store i32 %t1060, ptr %t1070
  %t1071 = alloca ptr, i32 12
  %t1072 = getelementptr ptr, ptr %t1071, i32 0
  store ptr %t1063, ptr %t1072
  %t1073 = getelementptr ptr, ptr %t1071, i32 1
  store ptr %t1056, ptr %t1073
  %t1074 = getelementptr ptr, ptr %t1071, i32 2
  store ptr %t1064, ptr %t1074
  %t1075 = getelementptr ptr, ptr %t1071, i32 3
  store ptr %t1065, ptr %t1075
  %t1076 = getelementptr ptr, ptr %t1071, i32 4
  store ptr %t6, ptr %t1076
  %t1077 = getelementptr ptr, ptr %t1071, i32 5
  store ptr %t1066, ptr %t1077
  %t1078 = getelementptr ptr, ptr %t1071, i32 6
  store ptr %t1067, ptr %t1078
  %t1079 = getelementptr ptr, ptr %t1071, i32 7
  store ptr %t1059, ptr %t1079
  %t1080 = getelementptr ptr, ptr %t1071, i32 8
  store ptr %t1068, ptr %t1080
  %t1081 = getelementptr ptr, ptr %t1071, i32 9
  store ptr %t1069, ptr %t1081
  %t1082 = getelementptr ptr, ptr %t1071, i32 10
  store ptr %t1040, ptr %t1082
  %t1083 = getelementptr ptr, ptr %t1071, i32 11
  store ptr %t1070, ptr %t1083
  %t1084 = getelementptr [13 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1008, ptr %t1061, ptr %t1071, ptr %t1084, i32 12, i32 0)
  br label %L41016
L41016:
  br label %do_inc129
do_inc129:
  %t1085 = load i32, ptr %t35
  %t1086 = add i32 %t1085, 1
  store i32 %t1086, ptr %t35
  %t928 = add i64 %t927, 1
  br label %do_test128
bb101:
  %t1087 = load i32, ptr %t38
  %t1088 = sub i32 %t1087, 0
  %t1089 = icmp slt i32 %t1088, 0
  br i1 %t1089, label %L31, label %arith_if_zero135
arith_if_zero135:
  %t1090 = icmp eq i32 %t1088, 0
  br i1 %t1090, label %L10030, label %L31
L10030:
  %t1091 = load i32, ptr %t23
  %t1092 = add i32 %t1091, 1
  store i32 %t1092, ptr %t23
  br label %bb103
bb103:
  %t1093 = load i32, ptr %t33
  %t1094 = load i32, ptr %t37
  %t1095 = getelementptr [19 x i8], ptr @str22, i32 0, i32 0
  %t1096 = alloca i32, i32 1
  %t1097 = getelementptr i32, ptr %t1096, i32 0
  store i32 %t1094, ptr %t1097
  %t1098 = alloca ptr, i32 1
  %t1099 = getelementptr ptr, ptr %t1098, i32 0
  store ptr %t1097, ptr %t1099
  %t1100 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1093, ptr %t1095, ptr %t1098, ptr %t1100, i32 1, i32 0)
  br label %L31
L31:
  br label %bb105
bb105:
  store i32 4, ptr %t37
  store i32 0, ptr %t38
  br label %do_prelude136
do_prelude136:
  store i32 1, ptr %t35
  %t1101 = icmp sle i32 1, 10
  %t1102 = icmp ne i32 1, 0
  br i1 %t1102, label %do_trip_range139, label %do_trip_zero_step140
do_trip_zero_step140:
  %t1103 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1103, i32 226, i32 7)
  %t1104 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t1104)
  call void @llvm.trap()
  unreachable
do_trip_range139:
  br i1 %t1101, label %do_trip_calc137, label %do_trip_empty138
do_trip_calc137:
  %t1105 = sub i32 10, 1
  %t1106 = add i32 %t1105, 1
  %t1107 = sdiv i32 %t1106, 1
  %t1108 = sext i32 %t1107 to i64
  br label %do_trip_done141
do_trip_empty138:
  br label %do_trip_done141
do_trip_done141:
  %t1109 = phi i64 [ %t1108, %do_trip_calc137 ], [ 0, %do_trip_empty138 ]
  br label %do_test142
do_test142:
  %t1110 = phi i64 [ 0, %do_trip_done141 ], [ %t1111, %do_inc143 ]
  %t1112 = icmp slt i64 %t1110, %t1109
  br i1 %t1112, label %bb108, label %bb120
bb108:
  %t1113 = load i32, ptr %t35
  %t1114 = sext i32 %t1113 to i64
  %t1115 = sub i64 %t1114, 1
  %t1116 = mul i64 %t1115, 1
  %t1117 = add i64 0, %t1116
  %t1118 = getelementptr i32, ptr %t2, i64 %t1117
  %t1119 = load i32, ptr %t1118
  store i32 %t1119, ptr %t41
  %t1120 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1120, i32 228, i32 7)
  %t1121 = load i32, ptr %t34
  %t1122 = load i32, ptr %t41
  %t1123 = alloca ptr, i32 4
  %t1124 = getelementptr ptr, ptr %t1123, i32 0
  store ptr %t10, ptr %t1124
  %t1125 = getelementptr ptr, ptr %t1123, i32 1
  store ptr %t6, ptr %t1125
  %t1126 = getelementptr ptr, ptr %t1123, i32 2
  store ptr %t39, ptr %t1126
  %t1127 = getelementptr ptr, ptr %t1123, i32 3
  store ptr %t40, ptr %t1127
  %t1128 = getelementptr [5 x i8], ptr @str23, i32 0, i32 0
  %t1129 = alloca i32, i32 4
  %t1130 = getelementptr i32, ptr %t1129, i32 0
  store i32 0, ptr %t1130
  %t1131 = getelementptr i32, ptr %t1129, i32 1
  store i32 4, ptr %t1131
  %t1132 = getelementptr i32, ptr %t1129, i32 2
  store i32 0, ptr %t1132
  %t1133 = getelementptr i32, ptr %t1129, i32 3
  store i32 0, ptr %t1133
  call i32 @col6forge_read_direct_typed(i32 %t1121, i32 %t1122, ptr %t1123, ptr %t1128, ptr %t1129, i32 4)
  call void @col6forge_clear_runtime_source_context()
  br label %bb110
bb110:
  %t1134 = load i32, ptr %t39
  %t1135 = load i32, ptr %t41
  %t1136 = icmp ne i32 %t1134, %t1135
  br i1 %t1136, label %if_then144, label %bb111
if_then144:
  br label %L20040
bb111:
  %t1137 = load i32, ptr %t41
  %t1138 = sext i32 %t1137 to i64
  %t1139 = sub i64 %t1138, 1
  %t1140 = mul i64 %t1139, 1
  %t1141 = add i64 0, %t1140
  %t1142 = mul i64 %t1141, 4
  %t1143 = getelementptr i8, ptr %t8, i64 %t1142
  %t1144 = call i32 @col6forge_char_compare(ptr %t6, i32 4, ptr %t1143, i32 4)
  %t1145 = icmp ne i32 %t1144, 0
  br i1 %t1145, label %if_then145, label %bb112
if_then145:
  br label %L20040
bb112:
  %t1146 = load i32, ptr %t10
  %t1147 = trunc i32 %t1146 to i1
  %t1148 = load i32, ptr %t41
  %t1149 = sext i32 %t1148 to i64
  %t1150 = sub i64 %t1149, 1
  %t1151 = mul i64 %t1150, 1
  %t1152 = add i64 0, %t1151
  %t1153 = getelementptr i32, ptr %t12, i64 %t1152
  %t1154 = load i32, ptr %t1153
  %t1155 = trunc i32 %t1154 to i1
  %t1156 = xor i1 %t1155, true
  %t1157 = and i1 %t1147, %t1156
  %t1158 = load i32, ptr %t10
  %t1159 = trunc i32 %t1158 to i1
  %t1160 = xor i1 %t1159, true
  %t1161 = load i32, ptr %t41
  %t1162 = sext i32 %t1161 to i64
  %t1163 = sub i64 %t1162, 1
  %t1164 = mul i64 %t1163, 1
  %t1165 = add i64 0, %t1164
  %t1166 = getelementptr i32, ptr %t12, i64 %t1165
  %t1167 = load i32, ptr %t1166
  %t1168 = trunc i32 %t1167 to i1
  %t1169 = and i1 %t1160, %t1168
  %t1170 = or i1 %t1157, %t1169
  br i1 %t1170, label %if_then146, label %bb113
if_then146:
  br label %L20040
bb113:
  %t1171 = load float, ptr %t40
  %t1172 = load i32, ptr %t41
  %t1173 = sext i32 %t1172 to i64
  %t1174 = sub i64 %t1173, 1
  %t1175 = mul i64 %t1174, 1
  %t1176 = add i64 0, %t1175
  %t1177 = getelementptr float, ptr %t4, i64 %t1176
  %t1178 = load float, ptr %t1177
  %t1179 = fcmp une float %t1171, %t1178
  br i1 %t1179, label %if_then147, label %bb114
if_then147:
  br label %L20040
bb114:
  br label %L41018
L20040:
  %t1180 = load i32, ptr %t38
  %t1181 = add i32 %t1180, 1
  store i32 %t1181, ptr %t38
  br label %bb116
bb116:
  %t1182 = load i32, ptr %t38
  %t1183 = icmp sle i32 %t1182, 1
  br i1 %t1183, label %if_then148, label %bb117
if_then148:
  %t1184 = load i32, ptr %t24
  %t1185 = add i32 %t1184, 1
  store i32 %t1185, ptr %t24
  br label %bb117
bb117:
  %t1186 = load i32, ptr %t33
  %t1187 = load i32, ptr %t37
  %t1188 = load i32, ptr %t37
  %t1189 = load i32, ptr %t41
  %t1190 = getelementptr [28 x i8], ptr @str18, i32 0, i32 0
  %t1191 = alloca i32, i32 2
  %t1192 = getelementptr i32, ptr %t1191, i32 0
  store i32 %t1188, ptr %t1192
  %t1193 = getelementptr i32, ptr %t1191, i32 1
  store i32 %t1189, ptr %t1193
  %t1194 = alloca ptr, i32 2
  %t1195 = getelementptr ptr, ptr %t1194, i32 0
  store ptr %t1192, ptr %t1195
  %t1196 = getelementptr ptr, ptr %t1194, i32 1
  store ptr %t1193, ptr %t1196
  %t1197 = getelementptr [3 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1186, ptr %t1190, ptr %t1194, ptr %t1197, i32 2, i32 0)
  br label %bb118
bb118:
  %t1198 = load i32, ptr %t33
  %t1199 = load i32, ptr %t39
  %t1200 = load float, ptr %t40
  %t1201 = load i32, ptr %t10
  %t1202 = trunc i32 %t1201 to i1
  %t1203 = load i32, ptr %t41
  %t1204 = load i32, ptr %t41
  %t1205 = sext i32 %t1204 to i64
  %t1206 = sub i64 %t1205, 1
  %t1207 = mul i64 %t1206, 1
  %t1208 = add i64 0, %t1207
  %t1209 = getelementptr float, ptr %t4, i64 %t1208
  %t1210 = load i32, ptr %t41
  %t1211 = sext i32 %t1210 to i64
  %t1212 = sub i64 %t1211, 1
  %t1213 = mul i64 %t1212, 1
  %t1214 = add i64 0, %t1213
  %t1215 = getelementptr float, ptr %t4, i64 %t1214
  %t1216 = load float, ptr %t1215
  %t1217 = load i32, ptr %t41
  %t1218 = sext i32 %t1217 to i64
  %t1219 = sub i64 %t1218, 1
  %t1220 = mul i64 %t1219, 1
  %t1221 = add i64 0, %t1220
  %t1222 = mul i64 %t1221, 4
  %t1223 = getelementptr i8, ptr %t8, i64 %t1222
  %t1224 = load i32, ptr %t41
  %t1225 = sext i32 %t1224 to i64
  %t1226 = sub i64 %t1225, 1
  %t1227 = mul i64 %t1226, 1
  %t1228 = add i64 0, %t1227
  %t1229 = mul i64 %t1228, 4
  %t1230 = getelementptr i8, ptr %t8, i64 %t1229
  %t1231 = load i32, ptr %t41
  %t1232 = sext i32 %t1231 to i64
  %t1233 = sub i64 %t1232, 1
  %t1234 = mul i64 %t1233, 1
  %t1235 = add i64 0, %t1234
  %t1236 = getelementptr i32, ptr %t12, i64 %t1235
  %t1237 = load i32, ptr %t41
  %t1238 = sext i32 %t1237 to i64
  %t1239 = sub i64 %t1238, 1
  %t1240 = mul i64 %t1239, 1
  %t1241 = add i64 0, %t1240
  %t1242 = getelementptr i32, ptr %t12, i64 %t1241
  %t1243 = load i32, ptr %t1242
  %t1244 = trunc i32 %t1243 to i1
  %t1245 = fpext float %t1200 to double
  %t1246 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1245)
  %t1247 = select i1 %t1202, i32 84, i32 70
  %t1248 = fpext float %t1216 to double
  %t1249 = call ptr @col6forge_fmt_f(i32 5, i32 2, i32 0, double %t1248)
  %t1250 = select i1 %t1244, i32 84, i32 70
  %t1251 = getelementptr [89 x i8], ptr @str20, i32 0, i32 0
  %t1252 = alloca i32, i32 8
  %t1253 = getelementptr i32, ptr %t1252, i32 0
  store i32 %t1199, ptr %t1253
  %t1254 = getelementptr i32, ptr %t1252, i32 1
  store i32 4, ptr %t1254
  %t1255 = getelementptr i32, ptr %t1252, i32 2
  store i32 4, ptr %t1255
  %t1256 = getelementptr i32, ptr %t1252, i32 3
  store i32 %t1247, ptr %t1256
  %t1257 = getelementptr i32, ptr %t1252, i32 4
  store i32 %t1203, ptr %t1257
  %t1258 = getelementptr i32, ptr %t1252, i32 5
  store i32 4, ptr %t1258
  %t1259 = getelementptr i32, ptr %t1252, i32 6
  store i32 4, ptr %t1259
  %t1260 = getelementptr i32, ptr %t1252, i32 7
  store i32 %t1250, ptr %t1260
  %t1261 = alloca ptr, i32 12
  %t1262 = getelementptr ptr, ptr %t1261, i32 0
  store ptr %t1253, ptr %t1262
  %t1263 = getelementptr ptr, ptr %t1261, i32 1
  store ptr %t1246, ptr %t1263
  %t1264 = getelementptr ptr, ptr %t1261, i32 2
  store ptr %t1254, ptr %t1264
  %t1265 = getelementptr ptr, ptr %t1261, i32 3
  store ptr %t1255, ptr %t1265
  %t1266 = getelementptr ptr, ptr %t1261, i32 4
  store ptr %t6, ptr %t1266
  %t1267 = getelementptr ptr, ptr %t1261, i32 5
  store ptr %t1256, ptr %t1267
  %t1268 = getelementptr ptr, ptr %t1261, i32 6
  store ptr %t1257, ptr %t1268
  %t1269 = getelementptr ptr, ptr %t1261, i32 7
  store ptr %t1249, ptr %t1269
  %t1270 = getelementptr ptr, ptr %t1261, i32 8
  store ptr %t1258, ptr %t1270
  %t1271 = getelementptr ptr, ptr %t1261, i32 9
  store ptr %t1259, ptr %t1271
  %t1272 = getelementptr ptr, ptr %t1261, i32 10
  store ptr %t1230, ptr %t1272
  %t1273 = getelementptr ptr, ptr %t1261, i32 11
  store ptr %t1260, ptr %t1273
  %t1274 = getelementptr [13 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1198, ptr %t1251, ptr %t1261, ptr %t1274, i32 12, i32 0)
  br label %L41018
L41018:
  br label %do_inc143
do_inc143:
  %t1275 = load i32, ptr %t35
  %t1276 = add i32 %t1275, 1
  store i32 %t1276, ptr %t35
  %t1111 = add i64 %t1110, 1
  br label %do_test142
bb120:
  %t1277 = load i32, ptr %t38
  %t1278 = sub i32 %t1277, 0
  %t1279 = icmp slt i32 %t1278, 0
  br i1 %t1279, label %L41, label %arith_if_zero149
arith_if_zero149:
  %t1280 = icmp eq i32 %t1278, 0
  br i1 %t1280, label %L10040, label %L41
L10040:
  %t1281 = load i32, ptr %t23
  %t1282 = add i32 %t1281, 1
  store i32 %t1282, ptr %t23
  br label %bb122
bb122:
  %t1283 = load i32, ptr %t33
  %t1284 = load i32, ptr %t37
  %t1285 = getelementptr [19 x i8], ptr @str22, i32 0, i32 0
  %t1286 = alloca i32, i32 1
  %t1287 = getelementptr i32, ptr %t1286, i32 0
  store i32 %t1284, ptr %t1287
  %t1288 = alloca ptr, i32 1
  %t1289 = getelementptr ptr, ptr %t1288, i32 0
  store ptr %t1287, ptr %t1289
  %t1290 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1283, ptr %t1285, ptr %t1288, ptr %t1290, i32 1, i32 0)
  br label %L41
L41:
  br label %bb124
bb124:
  %t1291 = load i32, ptr %t23
  %t1292 = load i32, ptr %t24
  %t1293 = add i32 %t1291, %t1292
  %t1294 = load i32, ptr %t25
  %t1295 = add i32 %t1293, %t1294
  %t1296 = load i32, ptr %t26
  %t1297 = add i32 %t1295, %t1296
  store i32 %t1297, ptr %t28
  %t1298 = load i32, ptr %t31
  %t1299 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1298, ptr %t1299, ptr null, ptr null, i32 0, i32 0)
  br label %bb126
bb126:
  %t1300 = load i32, ptr %t31
  %t1301 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1300, ptr %t1301, ptr null, ptr null, i32 0, i32 0)
  br label %bb127
bb127:
  %t1302 = load i32, ptr %t31
  %t1303 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1302, ptr %t1303, ptr null, ptr null, i32 0, i32 0)
  br label %bb128
bb128:
  %t1304 = load i32, ptr %t31
  %t1305 = load i32, ptr %t23
  %t1306 = getelementptr [40 x i8], ptr @str24, i32 0, i32 0
  %t1307 = alloca i32, i32 1
  %t1308 = getelementptr i32, ptr %t1307, i32 0
  store i32 %t1305, ptr %t1308
  %t1309 = alloca ptr, i32 1
  %t1310 = getelementptr ptr, ptr %t1309, i32 0
  store ptr %t1308, ptr %t1310
  %t1311 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1304, ptr %t1306, ptr %t1309, ptr %t1311, i32 1, i32 0)
  br label %bb129
bb129:
  %t1312 = load i32, ptr %t31
  %t1313 = load i32, ptr %t24
  %t1314 = getelementptr [40 x i8], ptr @str25, i32 0, i32 0
  %t1315 = alloca i32, i32 1
  %t1316 = getelementptr i32, ptr %t1315, i32 0
  store i32 %t1313, ptr %t1316
  %t1317 = alloca ptr, i32 1
  %t1318 = getelementptr ptr, ptr %t1317, i32 0
  store ptr %t1316, ptr %t1318
  %t1319 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1312, ptr %t1314, ptr %t1317, ptr %t1319, i32 1, i32 0)
  br label %bb130
bb130:
  %t1320 = load i32, ptr %t31
  %t1321 = load i32, ptr %t25
  %t1322 = getelementptr [41 x i8], ptr @str26, i32 0, i32 0
  %t1323 = alloca i32, i32 1
  %t1324 = getelementptr i32, ptr %t1323, i32 0
  store i32 %t1321, ptr %t1324
  %t1325 = alloca ptr, i32 1
  %t1326 = getelementptr ptr, ptr %t1325, i32 0
  store ptr %t1324, ptr %t1326
  %t1327 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1320, ptr %t1322, ptr %t1325, ptr %t1327, i32 1, i32 0)
  br label %bb131
bb131:
  %t1328 = load i32, ptr %t31
  %t1329 = load i32, ptr %t26
  %t1330 = getelementptr [52 x i8], ptr @str27, i32 0, i32 0
  %t1331 = alloca i32, i32 1
  %t1332 = getelementptr i32, ptr %t1331, i32 0
  store i32 %t1329, ptr %t1332
  %t1333 = alloca ptr, i32 1
  %t1334 = getelementptr ptr, ptr %t1333, i32 0
  store ptr %t1332, ptr %t1334
  %t1335 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1328, ptr %t1330, ptr %t1333, ptr %t1335, i32 1, i32 0)
  br label %bb132
bb132:
  %t1336 = load i32, ptr %t31
  %t1337 = load i32, ptr %t28
  %t1338 = load i32, ptr %t28
  %t1339 = load i32, ptr %t27
  %t1340 = getelementptr [49 x i8], ptr @str28, i32 0, i32 0
  %t1341 = alloca i32, i32 2
  %t1342 = getelementptr i32, ptr %t1341, i32 0
  store i32 %t1338, ptr %t1342
  %t1343 = getelementptr i32, ptr %t1341, i32 1
  store i32 %t1339, ptr %t1343
  %t1344 = alloca ptr, i32 2
  %t1345 = getelementptr ptr, ptr %t1344, i32 0
  store ptr %t1342, ptr %t1345
  %t1346 = getelementptr ptr, ptr %t1344, i32 1
  store ptr %t1343, ptr %t1346
  %t1347 = getelementptr [3 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1336, ptr %t1340, ptr %t1344, ptr %t1347, i32 2, i32 0)
  br label %bb133
bb133:
  %t1348 = load i32, ptr %t31
  %t1349 = getelementptr [49 x i8], ptr @str29, i32 0, i32 0
  %t1350 = alloca i32, i32 4
  %t1351 = getelementptr i32, ptr %t1350, i32 0
  store i32 5, ptr %t1351
  %t1352 = getelementptr i32, ptr %t1350, i32 1
  store i32 5, ptr %t1352
  %t1353 = getelementptr i32, ptr %t1350, i32 2
  store i32 5, ptr %t1353
  %t1354 = getelementptr i32, ptr %t1350, i32 3
  store i32 5, ptr %t1354
  %t1355 = alloca ptr, i32 6
  %t1356 = getelementptr ptr, ptr %t1355, i32 0
  store ptr %t1351, ptr %t1356
  %t1357 = getelementptr ptr, ptr %t1355, i32 1
  store ptr %t1352, ptr %t1357
  %t1358 = getelementptr ptr, ptr %t1355, i32 2
  store ptr %t16, ptr %t1358
  %t1359 = getelementptr ptr, ptr %t1355, i32 3
  store ptr %t1353, ptr %t1359
  %t1360 = getelementptr ptr, ptr %t1355, i32 4
  store ptr %t1354, ptr %t1360
  %t1361 = getelementptr ptr, ptr %t1355, i32 5
  store ptr %t16, ptr %t1361
  %t1362 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1348, ptr %t1349, ptr %t1355, ptr %t1362, i32 6, i32 0)
  br label %bb134
bb134:
  %t1363 = load i32, ptr %t31
  %t1364 = getelementptr [44 x i8], ptr @str30, i32 0, i32 0
  %t1365 = alloca i32, i32 8
  %t1366 = getelementptr i32, ptr %t1365, i32 0
  store i32 13, ptr %t1366
  %t1367 = getelementptr i32, ptr %t1365, i32 1
  store i32 13, ptr %t1367
  %t1368 = getelementptr i32, ptr %t1365, i32 2
  store i32 20, ptr %t1368
  %t1369 = getelementptr i32, ptr %t1365, i32 3
  store i32 20, ptr %t1369
  %t1370 = getelementptr i32, ptr %t1365, i32 4
  store i32 10, ptr %t1370
  %t1371 = getelementptr i32, ptr %t1365, i32 5
  store i32 10, ptr %t1371
  %t1372 = getelementptr i32, ptr %t1365, i32 6
  store i32 13, ptr %t1372
  %t1373 = getelementptr i32, ptr %t1365, i32 7
  store i32 13, ptr %t1373
  %t1374 = alloca ptr, i32 12
  %t1375 = getelementptr ptr, ptr %t1374, i32 0
  store ptr %t1366, ptr %t1375
  %t1376 = getelementptr ptr, ptr %t1374, i32 1
  store ptr %t1367, ptr %t1376
  %t1377 = getelementptr ptr, ptr %t1374, i32 2
  store ptr %t20, ptr %t1377
  %t1378 = getelementptr ptr, ptr %t1374, i32 3
  store ptr %t1368, ptr %t1378
  %t1379 = getelementptr ptr, ptr %t1374, i32 4
  store ptr %t1369, ptr %t1379
  %t1380 = getelementptr ptr, ptr %t1374, i32 5
  store ptr %t18, ptr %t1380
  %t1381 = getelementptr ptr, ptr %t1374, i32 6
  store ptr %t1370, ptr %t1381
  %t1382 = getelementptr ptr, ptr %t1374, i32 7
  store ptr %t1371, ptr %t1382
  %t1383 = getelementptr ptr, ptr %t1374, i32 8
  store ptr %t19, ptr %t1383
  %t1384 = getelementptr ptr, ptr %t1374, i32 9
  store ptr %t1372, ptr %t1384
  %t1385 = getelementptr ptr, ptr %t1374, i32 10
  store ptr %t1373, ptr %t1385
  %t1386 = getelementptr ptr, ptr %t1374, i32 11
  store ptr %t22, ptr %t1386
  %t1387 = getelementptr [13 x i8], ptr @str31, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1363, ptr %t1364, ptr %t1374, ptr %t1387, i32 12, i32 0)
  br label %bb135
bb135:
  %t1388 = load i32, ptr %t31
  %t1389 = getelementptr [79 x i8], ptr @str32, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1388, ptr %t1389, ptr null, ptr null, i32 0, i32 0)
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
  br label %bb168
bb168:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
exit:
  ret void
}
define void @sn408_(ptr %arg0, ptr %arg1, ptr %arg2, ptr %arg3, ptr %arg4, ptr %arg5, ptr %arg6, ptr %arg7, ptr %arg8, i64 %arg9, i64 %arg10) {
entry:
  %t0 = trunc i64 %arg9 to i32
  %t1 = trunc i64 %arg10 to i32
  %t2 = alloca i32, i32 10
  %t3 = alloca i32, i32 10
  %t4 = alloca i32, i32 10
  %t5 = alloca float, i32 10
  %t6 = alloca float, i32 10
  %t7 = alloca i32, i32 10
  %t8 = alloca i32, i32 10
  %t9 = alloca i8, i32 40
  %t10 = alloca i8, i32 40
  %t11 = alloca i32
  br label %bb0
bb0:
  %t12 = sext i32 1 to i64
  %t13 = sub i64 %t12, 1
  %t14 = mul i64 %t13, 1
  %t15 = add i64 0, %t14
  %t16 = getelementptr i32, ptr %t2, i64 %t15
  store i32 2, ptr %t16
  %t17 = sext i32 2 to i64
  %t18 = sub i64 %t17, 1
  %t19 = mul i64 %t18, 1
  %t20 = add i64 0, %t19
  %t21 = getelementptr i32, ptr %t2, i64 %t20
  store i32 4, ptr %t21
  %t22 = sext i32 3 to i64
  %t23 = sub i64 %t22, 1
  %t24 = mul i64 %t23, 1
  %t25 = add i64 0, %t24
  %t26 = getelementptr i32, ptr %t2, i64 %t25
  store i32 1, ptr %t26
  %t27 = sext i32 4 to i64
  %t28 = sub i64 %t27, 1
  %t29 = mul i64 %t28, 1
  %t30 = add i64 0, %t29
  %t31 = getelementptr i32, ptr %t2, i64 %t30
  store i32 3, ptr %t31
  %t32 = sext i32 5 to i64
  %t33 = sub i64 %t32, 1
  %t34 = mul i64 %t33, 1
  %t35 = add i64 0, %t34
  %t36 = getelementptr i32, ptr %t2, i64 %t35
  store i32 10, ptr %t36
  %t37 = sext i32 6 to i64
  %t38 = sub i64 %t37, 1
  %t39 = mul i64 %t38, 1
  %t40 = add i64 0, %t39
  %t41 = getelementptr i32, ptr %t2, i64 %t40
  store i32 8, ptr %t41
  %t42 = sext i32 7 to i64
  %t43 = sub i64 %t42, 1
  %t44 = mul i64 %t43, 1
  %t45 = add i64 0, %t44
  %t46 = getelementptr i32, ptr %t2, i64 %t45
  store i32 9, ptr %t46
  %t47 = sext i32 8 to i64
  %t48 = sub i64 %t47, 1
  %t49 = mul i64 %t48, 1
  %t50 = add i64 0, %t49
  %t51 = getelementptr i32, ptr %t2, i64 %t50
  store i32 6, ptr %t51
  %t52 = sext i32 9 to i64
  %t53 = sub i64 %t52, 1
  %t54 = mul i64 %t53, 1
  %t55 = add i64 0, %t54
  %t56 = getelementptr i32, ptr %t2, i64 %t55
  store i32 7, ptr %t56
  %t57 = sext i32 10 to i64
  %t58 = sub i64 %t57, 1
  %t59 = mul i64 %t58, 1
  %t60 = add i64 0, %t59
  %t61 = getelementptr i32, ptr %t2, i64 %t60
  store i32 5, ptr %t61
  %t62 = sext i32 1 to i64
  %t63 = sub i64 %t62, 1
  %t64 = mul i64 %t63, 1
  %t65 = add i64 0, %t64
  %t66 = getelementptr i32, ptr %t3, i64 %t65
  store i32 9, ptr %t66
  %t67 = sext i32 2 to i64
  %t68 = sub i64 %t67, 1
  %t69 = mul i64 %t68, 1
  %t70 = add i64 0, %t69
  %t71 = getelementptr i32, ptr %t3, i64 %t70
  store i32 10, ptr %t71
  %t72 = sext i32 3 to i64
  %t73 = sub i64 %t72, 1
  %t74 = mul i64 %t73, 1
  %t75 = add i64 0, %t74
  %t76 = getelementptr i32, ptr %t3, i64 %t75
  store i32 1, ptr %t76
  %t77 = sext i32 4 to i64
  %t78 = sub i64 %t77, 1
  %t79 = mul i64 %t78, 1
  %t80 = add i64 0, %t79
  %t81 = getelementptr i32, ptr %t3, i64 %t80
  store i32 3, ptr %t81
  %t82 = sext i32 5 to i64
  %t83 = sub i64 %t82, 1
  %t84 = mul i64 %t83, 1
  %t85 = add i64 0, %t84
  %t86 = getelementptr i32, ptr %t3, i64 %t85
  store i32 2, ptr %t86
  %t87 = sext i32 6 to i64
  %t88 = sub i64 %t87, 1
  %t89 = mul i64 %t88, 1
  %t90 = add i64 0, %t89
  %t91 = getelementptr i32, ptr %t3, i64 %t90
  store i32 5, ptr %t91
  %t92 = sext i32 7 to i64
  %t93 = sub i64 %t92, 1
  %t94 = mul i64 %t93, 1
  %t95 = add i64 0, %t94
  %t96 = getelementptr i32, ptr %t3, i64 %t95
  store i32 8, ptr %t96
  %t97 = sext i32 8 to i64
  %t98 = sub i64 %t97, 1
  %t99 = mul i64 %t98, 1
  %t100 = add i64 0, %t99
  %t101 = getelementptr i32, ptr %t3, i64 %t100
  store i32 4, ptr %t101
  %t102 = sext i32 9 to i64
  %t103 = sub i64 %t102, 1
  %t104 = mul i64 %t103, 1
  %t105 = add i64 0, %t104
  %t106 = getelementptr i32, ptr %t3, i64 %t105
  store i32 7, ptr %t106
  %t107 = sext i32 10 to i64
  %t108 = sub i64 %t107, 1
  %t109 = mul i64 %t108, 1
  %t110 = add i64 0, %t109
  %t111 = getelementptr i32, ptr %t3, i64 %t110
  store i32 6, ptr %t111
  %t112 = sext i32 1 to i64
  %t113 = sub i64 %t112, 1
  %t114 = mul i64 %t113, 1
  %t115 = add i64 0, %t114
  %t116 = getelementptr i32, ptr %t4, i64 %t115
  store i32 10, ptr %t116
  %t117 = sext i32 2 to i64
  %t118 = sub i64 %t117, 1
  %t119 = mul i64 %t118, 1
  %t120 = add i64 0, %t119
  %t121 = getelementptr i32, ptr %t4, i64 %t120
  store i32 1, ptr %t121
  %t122 = sext i32 3 to i64
  %t123 = sub i64 %t122, 1
  %t124 = mul i64 %t123, 1
  %t125 = add i64 0, %t124
  %t126 = getelementptr i32, ptr %t4, i64 %t125
  store i32 3, ptr %t126
  %t127 = sext i32 4 to i64
  %t128 = sub i64 %t127, 1
  %t129 = mul i64 %t128, 1
  %t130 = add i64 0, %t129
  %t131 = getelementptr i32, ptr %t4, i64 %t130
  store i32 4, ptr %t131
  %t132 = sext i32 5 to i64
  %t133 = sub i64 %t132, 1
  %t134 = mul i64 %t133, 1
  %t135 = add i64 0, %t134
  %t136 = getelementptr i32, ptr %t4, i64 %t135
  store i32 7, ptr %t136
  %t137 = sext i32 6 to i64
  %t138 = sub i64 %t137, 1
  %t139 = mul i64 %t138, 1
  %t140 = add i64 0, %t139
  %t141 = getelementptr i32, ptr %t4, i64 %t140
  store i32 6, ptr %t141
  %t142 = sext i32 7 to i64
  %t143 = sub i64 %t142, 1
  %t144 = mul i64 %t143, 1
  %t145 = add i64 0, %t144
  %t146 = getelementptr i32, ptr %t4, i64 %t145
  store i32 8, ptr %t146
  %t147 = sext i32 8 to i64
  %t148 = sub i64 %t147, 1
  %t149 = mul i64 %t148, 1
  %t150 = add i64 0, %t149
  %t151 = getelementptr i32, ptr %t4, i64 %t150
  store i32 5, ptr %t151
  %t152 = sext i32 9 to i64
  %t153 = sub i64 %t152, 1
  %t154 = mul i64 %t153, 1
  %t155 = add i64 0, %t154
  %t156 = getelementptr i32, ptr %t4, i64 %t155
  store i32 2, ptr %t156
  %t157 = sext i32 10 to i64
  %t158 = sub i64 %t157, 1
  %t159 = mul i64 %t158, 1
  %t160 = add i64 0, %t159
  %t161 = getelementptr i32, ptr %t4, i64 %t160
  store i32 9, ptr %t161
  %t162 = sext i32 1 to i64
  %t163 = sub i64 %t162, 1
  %t164 = mul i64 %t163, 1
  %t165 = add i64 0, %t164
  %t166 = getelementptr float, ptr %t5, i64 %t165
  store float 1.0e0, ptr %t166
  %t167 = sext i32 2 to i64
  %t168 = sub i64 %t167, 1
  %t169 = mul i64 %t168, 1
  %t170 = add i64 0, %t169
  %t171 = getelementptr float, ptr %t5, i64 %t170
  store float 2.0e0, ptr %t171
  %t172 = sext i32 3 to i64
  %t173 = sub i64 %t172, 1
  %t174 = mul i64 %t173, 1
  %t175 = add i64 0, %t174
  %t176 = getelementptr float, ptr %t5, i64 %t175
  store float 3.0e0, ptr %t176
  %t177 = sext i32 4 to i64
  %t178 = sub i64 %t177, 1
  %t179 = mul i64 %t178, 1
  %t180 = add i64 0, %t179
  %t181 = getelementptr float, ptr %t5, i64 %t180
  store float 4.0e0, ptr %t181
  %t182 = sext i32 5 to i64
  %t183 = sub i64 %t182, 1
  %t184 = mul i64 %t183, 1
  %t185 = add i64 0, %t184
  %t186 = getelementptr float, ptr %t5, i64 %t185
  store float 5.0e0, ptr %t186
  %t187 = sext i32 6 to i64
  %t188 = sub i64 %t187, 1
  %t189 = mul i64 %t188, 1
  %t190 = add i64 0, %t189
  %t191 = getelementptr float, ptr %t5, i64 %t190
  store float 6.5e0, ptr %t191
  %t192 = sext i32 7 to i64
  %t193 = sub i64 %t192, 1
  %t194 = mul i64 %t193, 1
  %t195 = add i64 0, %t194
  %t196 = getelementptr float, ptr %t5, i64 %t195
  store float 7.099999904632568e0, ptr %t196
  %t197 = sext i32 8 to i64
  %t198 = sub i64 %t197, 1
  %t199 = mul i64 %t198, 1
  %t200 = add i64 0, %t199
  %t201 = getelementptr float, ptr %t5, i64 %t200
  store float 8.199999809265137e0, ptr %t201
  %t202 = sext i32 9 to i64
  %t203 = sub i64 %t202, 1
  %t204 = mul i64 %t203, 1
  %t205 = add i64 0, %t204
  %t206 = getelementptr float, ptr %t5, i64 %t205
  store float 9.899999618530273e0, ptr %t206
  %t207 = sext i32 10 to i64
  %t208 = sub i64 %t207, 1
  %t209 = mul i64 %t208, 1
  %t210 = add i64 0, %t209
  %t211 = getelementptr float, ptr %t5, i64 %t210
  store float 1.0e1, ptr %t211
  %t212 = sext i32 1 to i64
  %t213 = sub i64 %t212, 1
  %t214 = mul i64 %t213, 1
  %t215 = add i64 0, %t214
  %t216 = getelementptr float, ptr %t6, i64 %t215
  store float 2.3399999141693115e0, ptr %t216
  %t217 = sext i32 2 to i64
  %t218 = sub i64 %t217, 1
  %t219 = mul i64 %t218, 1
  %t220 = add i64 0, %t219
  %t221 = getelementptr float, ptr %t6, i64 %t220
  store float 2.299999952316284e0, ptr %t221
  %t222 = sext i32 3 to i64
  %t223 = sub i64 %t222, 1
  %t224 = mul i64 %t223, 1
  %t225 = add i64 0, %t224
  %t226 = getelementptr float, ptr %t6, i64 %t225
  store float 1.899999976158142e0, ptr %t226
  %t227 = sext i32 4 to i64
  %t228 = sub i64 %t227, 1
  %t229 = mul i64 %t228, 1
  %t230 = add i64 0, %t229
  %t231 = getelementptr float, ptr %t6, i64 %t230
  store float 2.299999952316284e0, ptr %t231
  %t232 = sext i32 5 to i64
  %t233 = sub i64 %t232, 1
  %t234 = mul i64 %t233, 1
  %t235 = add i64 0, %t234
  %t236 = getelementptr float, ptr %t6, i64 %t235
  store float 9.899999618530273e0, ptr %t236
  %t237 = sext i32 6 to i64
  %t238 = sub i64 %t237, 1
  %t239 = mul i64 %t238, 1
  %t240 = add i64 0, %t239
  %t241 = getelementptr float, ptr %t6, i64 %t240
  store float 1.100000023841858e0, ptr %t241
  %t242 = sext i32 7 to i64
  %t243 = sub i64 %t242, 1
  %t244 = mul i64 %t243, 1
  %t245 = add i64 0, %t244
  %t246 = getelementptr float, ptr %t6, i64 %t245
  store float 8.800000190734863e0, ptr %t246
  %t247 = sext i32 8 to i64
  %t248 = sub i64 %t247, 1
  %t249 = mul i64 %t248, 1
  %t250 = add i64 0, %t249
  %t251 = getelementptr float, ptr %t6, i64 %t250
  store float 7.599999904632568e0, ptr %t251
  %t252 = sext i32 9 to i64
  %t253 = sub i64 %t252, 1
  %t254 = mul i64 %t253, 1
  %t255 = add i64 0, %t254
  %t256 = getelementptr float, ptr %t6, i64 %t255
  store float 2.299999952316284e0, ptr %t256
  %t257 = sext i32 10 to i64
  %t258 = sub i64 %t257, 1
  %t259 = mul i64 %t258, 1
  %t260 = add i64 0, %t259
  %t261 = getelementptr float, ptr %t6, i64 %t260
  store float 1.0100000381469727e1, ptr %t261
  %t262 = sext i32 1 to i64
  %t263 = sub i64 %t262, 1
  %t264 = mul i64 %t263, 1
  %t265 = add i64 0, %t264
  %t266 = mul i64 %t265, 4
  %t267 = getelementptr i8, ptr %t9, i64 %t266
  %t268 = alloca i8, i32 4
  %t269 = getelementptr i8, ptr %t268, i32 0
  store i8 65, ptr %t269
  %t270 = getelementptr i8, ptr %t268, i32 1
  store i8 65, ptr %t270
  %t271 = getelementptr i8, ptr %t268, i32 2
  store i8 65, ptr %t271
  %t272 = getelementptr i8, ptr %t268, i32 3
  store i8 65, ptr %t272
  %t273 = alloca i32
  store i32 0, ptr %t273
  br label %str_loop_cond0
str_loop_cond0:
  %t274 = load i32, ptr %t273
  %t275 = icmp slt i32 %t274, 4
  br i1 %t275, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t276 = icmp slt i32 %t274, 4
  br i1 %t276, label %str_copy2, label %str_pad3
str_copy2:
  %t277 = getelementptr i8, ptr %t268, i32 %t274
  %t278 = load i8, ptr %t277
  %t279 = getelementptr i8, ptr %t267, i32 %t274
  store i8 %t278, ptr %t279
  br label %str_loop_inc4
str_pad3:
  %t280 = getelementptr i8, ptr %t267, i32 %t274
  store i8 32, ptr %t280
  br label %str_loop_inc4
str_loop_inc4:
  %t281 = add i32 %t274, 1
  store i32 %t281, ptr %t273
  br label %str_loop_cond0
str_loop_end5:
  %t282 = sext i32 2 to i64
  %t283 = sub i64 %t282, 1
  %t284 = mul i64 %t283, 1
  %t285 = add i64 0, %t284
  %t286 = mul i64 %t285, 4
  %t287 = getelementptr i8, ptr %t9, i64 %t286
  %t288 = alloca i8, i32 4
  %t289 = getelementptr i8, ptr %t288, i32 0
  store i8 66, ptr %t289
  %t290 = getelementptr i8, ptr %t288, i32 1
  store i8 66, ptr %t290
  %t291 = getelementptr i8, ptr %t288, i32 2
  store i8 66, ptr %t291
  %t292 = getelementptr i8, ptr %t288, i32 3
  store i8 66, ptr %t292
  %t293 = alloca i32
  store i32 0, ptr %t293
  br label %str_loop_cond6
str_loop_cond6:
  %t294 = load i32, ptr %t293
  %t295 = icmp slt i32 %t294, 4
  br i1 %t295, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t296 = icmp slt i32 %t294, 4
  br i1 %t296, label %str_copy8, label %str_pad9
str_copy8:
  %t297 = getelementptr i8, ptr %t288, i32 %t294
  %t298 = load i8, ptr %t297
  %t299 = getelementptr i8, ptr %t287, i32 %t294
  store i8 %t298, ptr %t299
  br label %str_loop_inc10
str_pad9:
  %t300 = getelementptr i8, ptr %t287, i32 %t294
  store i8 32, ptr %t300
  br label %str_loop_inc10
str_loop_inc10:
  %t301 = add i32 %t294, 1
  store i32 %t301, ptr %t293
  br label %str_loop_cond6
str_loop_end11:
  %t302 = sext i32 3 to i64
  %t303 = sub i64 %t302, 1
  %t304 = mul i64 %t303, 1
  %t305 = add i64 0, %t304
  %t306 = mul i64 %t305, 4
  %t307 = getelementptr i8, ptr %t9, i64 %t306
  %t308 = alloca i8, i32 4
  %t309 = getelementptr i8, ptr %t308, i32 0
  store i8 67, ptr %t309
  %t310 = getelementptr i8, ptr %t308, i32 1
  store i8 67, ptr %t310
  %t311 = getelementptr i8, ptr %t308, i32 2
  store i8 67, ptr %t311
  %t312 = getelementptr i8, ptr %t308, i32 3
  store i8 67, ptr %t312
  %t313 = alloca i32
  store i32 0, ptr %t313
  br label %str_loop_cond12
str_loop_cond12:
  %t314 = load i32, ptr %t313
  %t315 = icmp slt i32 %t314, 4
  br i1 %t315, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t316 = icmp slt i32 %t314, 4
  br i1 %t316, label %str_copy14, label %str_pad15
str_copy14:
  %t317 = getelementptr i8, ptr %t308, i32 %t314
  %t318 = load i8, ptr %t317
  %t319 = getelementptr i8, ptr %t307, i32 %t314
  store i8 %t318, ptr %t319
  br label %str_loop_inc16
str_pad15:
  %t320 = getelementptr i8, ptr %t307, i32 %t314
  store i8 32, ptr %t320
  br label %str_loop_inc16
str_loop_inc16:
  %t321 = add i32 %t314, 1
  store i32 %t321, ptr %t313
  br label %str_loop_cond12
str_loop_end17:
  %t322 = sext i32 4 to i64
  %t323 = sub i64 %t322, 1
  %t324 = mul i64 %t323, 1
  %t325 = add i64 0, %t324
  %t326 = mul i64 %t325, 4
  %t327 = getelementptr i8, ptr %t9, i64 %t326
  %t328 = alloca i8, i32 4
  %t329 = getelementptr i8, ptr %t328, i32 0
  store i8 68, ptr %t329
  %t330 = getelementptr i8, ptr %t328, i32 1
  store i8 68, ptr %t330
  %t331 = getelementptr i8, ptr %t328, i32 2
  store i8 68, ptr %t331
  %t332 = getelementptr i8, ptr %t328, i32 3
  store i8 68, ptr %t332
  %t333 = alloca i32
  store i32 0, ptr %t333
  br label %str_loop_cond18
str_loop_cond18:
  %t334 = load i32, ptr %t333
  %t335 = icmp slt i32 %t334, 4
  br i1 %t335, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t336 = icmp slt i32 %t334, 4
  br i1 %t336, label %str_copy20, label %str_pad21
str_copy20:
  %t337 = getelementptr i8, ptr %t328, i32 %t334
  %t338 = load i8, ptr %t337
  %t339 = getelementptr i8, ptr %t327, i32 %t334
  store i8 %t338, ptr %t339
  br label %str_loop_inc22
str_pad21:
  %t340 = getelementptr i8, ptr %t327, i32 %t334
  store i8 32, ptr %t340
  br label %str_loop_inc22
str_loop_inc22:
  %t341 = add i32 %t334, 1
  store i32 %t341, ptr %t333
  br label %str_loop_cond18
str_loop_end23:
  %t342 = sext i32 5 to i64
  %t343 = sub i64 %t342, 1
  %t344 = mul i64 %t343, 1
  %t345 = add i64 0, %t344
  %t346 = mul i64 %t345, 4
  %t347 = getelementptr i8, ptr %t9, i64 %t346
  %t348 = alloca i8, i32 4
  %t349 = getelementptr i8, ptr %t348, i32 0
  store i8 69, ptr %t349
  %t350 = getelementptr i8, ptr %t348, i32 1
  store i8 68, ptr %t350
  %t351 = getelementptr i8, ptr %t348, i32 2
  store i8 70, ptr %t351
  %t352 = getelementptr i8, ptr %t348, i32 3
  store i8 71, ptr %t352
  %t353 = alloca i32
  store i32 0, ptr %t353
  br label %str_loop_cond24
str_loop_cond24:
  %t354 = load i32, ptr %t353
  %t355 = icmp slt i32 %t354, 4
  br i1 %t355, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t356 = icmp slt i32 %t354, 4
  br i1 %t356, label %str_copy26, label %str_pad27
str_copy26:
  %t357 = getelementptr i8, ptr %t348, i32 %t354
  %t358 = load i8, ptr %t357
  %t359 = getelementptr i8, ptr %t347, i32 %t354
  store i8 %t358, ptr %t359
  br label %str_loop_inc28
str_pad27:
  %t360 = getelementptr i8, ptr %t347, i32 %t354
  store i8 32, ptr %t360
  br label %str_loop_inc28
str_loop_inc28:
  %t361 = add i32 %t354, 1
  store i32 %t361, ptr %t353
  br label %str_loop_cond24
str_loop_end29:
  %t362 = sext i32 6 to i64
  %t363 = sub i64 %t362, 1
  %t364 = mul i64 %t363, 1
  %t365 = add i64 0, %t364
  %t366 = mul i64 %t365, 4
  %t367 = getelementptr i8, ptr %t9, i64 %t366
  %t368 = alloca i8, i32 4
  %t369 = getelementptr i8, ptr %t368, i32 0
  store i8 74, ptr %t369
  %t370 = getelementptr i8, ptr %t368, i32 1
  store i8 76, ptr %t370
  %t371 = getelementptr i8, ptr %t368, i32 2
  store i8 75, ptr %t371
  %t372 = getelementptr i8, ptr %t368, i32 3
  store i8 68, ptr %t372
  %t373 = alloca i32
  store i32 0, ptr %t373
  br label %str_loop_cond30
str_loop_cond30:
  %t374 = load i32, ptr %t373
  %t375 = icmp slt i32 %t374, 4
  br i1 %t375, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t376 = icmp slt i32 %t374, 4
  br i1 %t376, label %str_copy32, label %str_pad33
str_copy32:
  %t377 = getelementptr i8, ptr %t368, i32 %t374
  %t378 = load i8, ptr %t377
  %t379 = getelementptr i8, ptr %t367, i32 %t374
  store i8 %t378, ptr %t379
  br label %str_loop_inc34
str_pad33:
  %t380 = getelementptr i8, ptr %t367, i32 %t374
  store i8 32, ptr %t380
  br label %str_loop_inc34
str_loop_inc34:
  %t381 = add i32 %t374, 1
  store i32 %t381, ptr %t373
  br label %str_loop_cond30
str_loop_end35:
  %t382 = sext i32 7 to i64
  %t383 = sub i64 %t382, 1
  %t384 = mul i64 %t383, 1
  %t385 = add i64 0, %t384
  %t386 = mul i64 %t385, 4
  %t387 = getelementptr i8, ptr %t9, i64 %t386
  %t388 = alloca i8, i32 4
  %t389 = getelementptr i8, ptr %t388, i32 0
  store i8 67, ptr %t389
  %t390 = getelementptr i8, ptr %t388, i32 1
  store i8 68, ptr %t390
  %t391 = getelementptr i8, ptr %t388, i32 2
  store i8 70, ptr %t391
  %t392 = getelementptr i8, ptr %t388, i32 3
  store i8 69, ptr %t392
  %t393 = alloca i32
  store i32 0, ptr %t393
  br label %str_loop_cond36
str_loop_cond36:
  %t394 = load i32, ptr %t393
  %t395 = icmp slt i32 %t394, 4
  br i1 %t395, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t396 = icmp slt i32 %t394, 4
  br i1 %t396, label %str_copy38, label %str_pad39
str_copy38:
  %t397 = getelementptr i8, ptr %t388, i32 %t394
  %t398 = load i8, ptr %t397
  %t399 = getelementptr i8, ptr %t387, i32 %t394
  store i8 %t398, ptr %t399
  br label %str_loop_inc40
str_pad39:
  %t400 = getelementptr i8, ptr %t387, i32 %t394
  store i8 32, ptr %t400
  br label %str_loop_inc40
str_loop_inc40:
  %t401 = add i32 %t394, 1
  store i32 %t401, ptr %t393
  br label %str_loop_cond36
str_loop_end41:
  %t402 = sext i32 8 to i64
  %t403 = sub i64 %t402, 1
  %t404 = mul i64 %t403, 1
  %t405 = add i64 0, %t404
  %t406 = mul i64 %t405, 4
  %t407 = getelementptr i8, ptr %t9, i64 %t406
  %t408 = alloca i8, i32 4
  %t409 = getelementptr i8, ptr %t408, i32 0
  store i8 76, ptr %t409
  %t410 = getelementptr i8, ptr %t408, i32 1
  store i8 75, ptr %t410
  %t411 = getelementptr i8, ptr %t408, i32 2
  store i8 74, ptr %t411
  %t412 = getelementptr i8, ptr %t408, i32 3
  store i8 72, ptr %t412
  %t413 = alloca i32
  store i32 0, ptr %t413
  br label %str_loop_cond42
str_loop_cond42:
  %t414 = load i32, ptr %t413
  %t415 = icmp slt i32 %t414, 4
  br i1 %t415, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t416 = icmp slt i32 %t414, 4
  br i1 %t416, label %str_copy44, label %str_pad45
str_copy44:
  %t417 = getelementptr i8, ptr %t408, i32 %t414
  %t418 = load i8, ptr %t417
  %t419 = getelementptr i8, ptr %t407, i32 %t414
  store i8 %t418, ptr %t419
  br label %str_loop_inc46
str_pad45:
  %t420 = getelementptr i8, ptr %t407, i32 %t414
  store i8 32, ptr %t420
  br label %str_loop_inc46
str_loop_inc46:
  %t421 = add i32 %t414, 1
  store i32 %t421, ptr %t413
  br label %str_loop_cond42
str_loop_end47:
  %t422 = sext i32 9 to i64
  %t423 = sub i64 %t422, 1
  %t424 = mul i64 %t423, 1
  %t425 = add i64 0, %t424
  %t426 = mul i64 %t425, 4
  %t427 = getelementptr i8, ptr %t9, i64 %t426
  %t428 = alloca i8, i32 4
  %t429 = getelementptr i8, ptr %t428, i32 0
  store i8 74, ptr %t429
  %t430 = getelementptr i8, ptr %t428, i32 1
  store i8 72, ptr %t430
  %t431 = getelementptr i8, ptr %t428, i32 2
  store i8 71, ptr %t431
  %t432 = getelementptr i8, ptr %t428, i32 3
  store i8 70, ptr %t432
  %t433 = alloca i32
  store i32 0, ptr %t433
  br label %str_loop_cond48
str_loop_cond48:
  %t434 = load i32, ptr %t433
  %t435 = icmp slt i32 %t434, 4
  br i1 %t435, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t436 = icmp slt i32 %t434, 4
  br i1 %t436, label %str_copy50, label %str_pad51
str_copy50:
  %t437 = getelementptr i8, ptr %t428, i32 %t434
  %t438 = load i8, ptr %t437
  %t439 = getelementptr i8, ptr %t427, i32 %t434
  store i8 %t438, ptr %t439
  br label %str_loop_inc52
str_pad51:
  %t440 = getelementptr i8, ptr %t427, i32 %t434
  store i8 32, ptr %t440
  br label %str_loop_inc52
str_loop_inc52:
  %t441 = add i32 %t434, 1
  store i32 %t441, ptr %t433
  br label %str_loop_cond48
str_loop_end53:
  %t442 = sext i32 10 to i64
  %t443 = sub i64 %t442, 1
  %t444 = mul i64 %t443, 1
  %t445 = add i64 0, %t444
  %t446 = mul i64 %t445, 4
  %t447 = getelementptr i8, ptr %t9, i64 %t446
  %t448 = alloca i8, i32 4
  %t449 = getelementptr i8, ptr %t448, i32 0
  store i8 76, ptr %t449
  %t450 = getelementptr i8, ptr %t448, i32 1
  store i8 76, ptr %t450
  %t451 = getelementptr i8, ptr %t448, i32 2
  store i8 76, ptr %t451
  %t452 = getelementptr i8, ptr %t448, i32 3
  store i8 76, ptr %t452
  %t453 = alloca i32
  store i32 0, ptr %t453
  br label %str_loop_cond54
str_loop_cond54:
  %t454 = load i32, ptr %t453
  %t455 = icmp slt i32 %t454, 4
  br i1 %t455, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t456 = icmp slt i32 %t454, 4
  br i1 %t456, label %str_copy56, label %str_pad57
str_copy56:
  %t457 = getelementptr i8, ptr %t448, i32 %t454
  %t458 = load i8, ptr %t457
  %t459 = getelementptr i8, ptr %t447, i32 %t454
  store i8 %t458, ptr %t459
  br label %str_loop_inc58
str_pad57:
  %t460 = getelementptr i8, ptr %t447, i32 %t454
  store i8 32, ptr %t460
  br label %str_loop_inc58
str_loop_inc58:
  %t461 = add i32 %t454, 1
  store i32 %t461, ptr %t453
  br label %str_loop_cond54
str_loop_end59:
  %t462 = sext i32 1 to i64
  %t463 = sub i64 %t462, 1
  %t464 = mul i64 %t463, 1
  %t465 = add i64 0, %t464
  %t466 = mul i64 %t465, 4
  %t467 = getelementptr i8, ptr %t10, i64 %t466
  %t468 = alloca i8, i32 4
  %t469 = getelementptr i8, ptr %t468, i32 0
  store i8 72, ptr %t469
  %t470 = getelementptr i8, ptr %t468, i32 1
  store i8 68, ptr %t470
  %t471 = getelementptr i8, ptr %t468, i32 2
  store i8 70, ptr %t471
  %t472 = getelementptr i8, ptr %t468, i32 3
  store i8 75, ptr %t472
  %t473 = alloca i32
  store i32 0, ptr %t473
  br label %str_loop_cond60
str_loop_cond60:
  %t474 = load i32, ptr %t473
  %t475 = icmp slt i32 %t474, 4
  br i1 %t475, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t476 = icmp slt i32 %t474, 4
  br i1 %t476, label %str_copy62, label %str_pad63
str_copy62:
  %t477 = getelementptr i8, ptr %t468, i32 %t474
  %t478 = load i8, ptr %t477
  %t479 = getelementptr i8, ptr %t467, i32 %t474
  store i8 %t478, ptr %t479
  br label %str_loop_inc64
str_pad63:
  %t480 = getelementptr i8, ptr %t467, i32 %t474
  store i8 32, ptr %t480
  br label %str_loop_inc64
str_loop_inc64:
  %t481 = add i32 %t474, 1
  store i32 %t481, ptr %t473
  br label %str_loop_cond60
str_loop_end65:
  %t482 = sext i32 2 to i64
  %t483 = sub i64 %t482, 1
  %t484 = mul i64 %t483, 1
  %t485 = add i64 0, %t484
  %t486 = mul i64 %t485, 4
  %t487 = getelementptr i8, ptr %t10, i64 %t486
  %t488 = alloca i8, i32 4
  %t489 = getelementptr i8, ptr %t488, i32 0
  store i8 76, ptr %t489
  %t490 = getelementptr i8, ptr %t488, i32 1
  store i8 75, ptr %t490
  %t491 = getelementptr i8, ptr %t488, i32 2
  store i8 74, ptr %t491
  %t492 = getelementptr i8, ptr %t488, i32 3
  store i8 72, ptr %t492
  %t493 = alloca i32
  store i32 0, ptr %t493
  br label %str_loop_cond66
str_loop_cond66:
  %t494 = load i32, ptr %t493
  %t495 = icmp slt i32 %t494, 4
  br i1 %t495, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t496 = icmp slt i32 %t494, 4
  br i1 %t496, label %str_copy68, label %str_pad69
str_copy68:
  %t497 = getelementptr i8, ptr %t488, i32 %t494
  %t498 = load i8, ptr %t497
  %t499 = getelementptr i8, ptr %t487, i32 %t494
  store i8 %t498, ptr %t499
  br label %str_loop_inc70
str_pad69:
  %t500 = getelementptr i8, ptr %t487, i32 %t494
  store i8 32, ptr %t500
  br label %str_loop_inc70
str_loop_inc70:
  %t501 = add i32 %t494, 1
  store i32 %t501, ptr %t493
  br label %str_loop_cond66
str_loop_end71:
  %t502 = sext i32 3 to i64
  %t503 = sub i64 %t502, 1
  %t504 = mul i64 %t503, 1
  %t505 = add i64 0, %t504
  %t506 = mul i64 %t505, 4
  %t507 = getelementptr i8, ptr %t10, i64 %t506
  %t508 = alloca i8, i32 4
  %t509 = getelementptr i8, ptr %t508, i32 0
  store i8 65, ptr %t509
  %t510 = getelementptr i8, ptr %t508, i32 1
  store i8 83, ptr %t510
  %t511 = getelementptr i8, ptr %t508, i32 2
  store i8 68, ptr %t511
  %t512 = getelementptr i8, ptr %t508, i32 3
  store i8 70, ptr %t512
  %t513 = alloca i32
  store i32 0, ptr %t513
  br label %str_loop_cond72
str_loop_cond72:
  %t514 = load i32, ptr %t513
  %t515 = icmp slt i32 %t514, 4
  br i1 %t515, label %str_loop_body73, label %str_loop_end77
str_loop_body73:
  %t516 = icmp slt i32 %t514, 4
  br i1 %t516, label %str_copy74, label %str_pad75
str_copy74:
  %t517 = getelementptr i8, ptr %t508, i32 %t514
  %t518 = load i8, ptr %t517
  %t519 = getelementptr i8, ptr %t507, i32 %t514
  store i8 %t518, ptr %t519
  br label %str_loop_inc76
str_pad75:
  %t520 = getelementptr i8, ptr %t507, i32 %t514
  store i8 32, ptr %t520
  br label %str_loop_inc76
str_loop_inc76:
  %t521 = add i32 %t514, 1
  store i32 %t521, ptr %t513
  br label %str_loop_cond72
str_loop_end77:
  %t522 = sext i32 4 to i64
  %t523 = sub i64 %t522, 1
  %t524 = mul i64 %t523, 1
  %t525 = add i64 0, %t524
  %t526 = mul i64 %t525, 4
  %t527 = getelementptr i8, ptr %t10, i64 %t526
  %t528 = alloca i8, i32 4
  %t529 = getelementptr i8, ptr %t528, i32 0
  store i8 76, ptr %t529
  %t530 = getelementptr i8, ptr %t528, i32 1
  store i8 75, ptr %t530
  %t531 = getelementptr i8, ptr %t528, i32 2
  store i8 74, ptr %t531
  %t532 = getelementptr i8, ptr %t528, i32 3
  store i8 72, ptr %t532
  %t533 = alloca i32
  store i32 0, ptr %t533
  br label %str_loop_cond78
str_loop_cond78:
  %t534 = load i32, ptr %t533
  %t535 = icmp slt i32 %t534, 4
  br i1 %t535, label %str_loop_body79, label %str_loop_end83
str_loop_body79:
  %t536 = icmp slt i32 %t534, 4
  br i1 %t536, label %str_copy80, label %str_pad81
str_copy80:
  %t537 = getelementptr i8, ptr %t528, i32 %t534
  %t538 = load i8, ptr %t537
  %t539 = getelementptr i8, ptr %t527, i32 %t534
  store i8 %t538, ptr %t539
  br label %str_loop_inc82
str_pad81:
  %t540 = getelementptr i8, ptr %t527, i32 %t534
  store i8 32, ptr %t540
  br label %str_loop_inc82
str_loop_inc82:
  %t541 = add i32 %t534, 1
  store i32 %t541, ptr %t533
  br label %str_loop_cond78
str_loop_end83:
  %t542 = sext i32 5 to i64
  %t543 = sub i64 %t542, 1
  %t544 = mul i64 %t543, 1
  %t545 = add i64 0, %t544
  %t546 = mul i64 %t545, 4
  %t547 = getelementptr i8, ptr %t10, i64 %t546
  %t548 = alloca i8, i32 4
  %t549 = getelementptr i8, ptr %t548, i32 0
  store i8 88, ptr %t549
  %t550 = getelementptr i8, ptr %t548, i32 1
  store i8 77, ptr %t550
  %t551 = getelementptr i8, ptr %t548, i32 2
  store i8 78, ptr %t551
  %t552 = getelementptr i8, ptr %t548, i32 3
  store i8 67, ptr %t552
  %t553 = alloca i32
  store i32 0, ptr %t553
  br label %str_loop_cond84
str_loop_cond84:
  %t554 = load i32, ptr %t553
  %t555 = icmp slt i32 %t554, 4
  br i1 %t555, label %str_loop_body85, label %str_loop_end89
str_loop_body85:
  %t556 = icmp slt i32 %t554, 4
  br i1 %t556, label %str_copy86, label %str_pad87
str_copy86:
  %t557 = getelementptr i8, ptr %t548, i32 %t554
  %t558 = load i8, ptr %t557
  %t559 = getelementptr i8, ptr %t547, i32 %t554
  store i8 %t558, ptr %t559
  br label %str_loop_inc88
str_pad87:
  %t560 = getelementptr i8, ptr %t547, i32 %t554
  store i8 32, ptr %t560
  br label %str_loop_inc88
str_loop_inc88:
  %t561 = add i32 %t554, 1
  store i32 %t561, ptr %t553
  br label %str_loop_cond84
str_loop_end89:
  %t562 = sext i32 6 to i64
  %t563 = sub i64 %t562, 1
  %t564 = mul i64 %t563, 1
  %t565 = add i64 0, %t564
  %t566 = mul i64 %t565, 4
  %t567 = getelementptr i8, ptr %t10, i64 %t566
  %t568 = alloca i8, i32 4
  %t569 = getelementptr i8, ptr %t568, i32 0
  store i8 65, ptr %t569
  %t570 = getelementptr i8, ptr %t568, i32 1
  store i8 76, ptr %t570
  %t571 = getelementptr i8, ptr %t568, i32 2
  store i8 88, ptr %t571
  %t572 = getelementptr i8, ptr %t568, i32 3
  store i8 77, ptr %t572
  %t573 = alloca i32
  store i32 0, ptr %t573
  br label %str_loop_cond90
str_loop_cond90:
  %t574 = load i32, ptr %t573
  %t575 = icmp slt i32 %t574, 4
  br i1 %t575, label %str_loop_body91, label %str_loop_end95
str_loop_body91:
  %t576 = icmp slt i32 %t574, 4
  br i1 %t576, label %str_copy92, label %str_pad93
str_copy92:
  %t577 = getelementptr i8, ptr %t568, i32 %t574
  %t578 = load i8, ptr %t577
  %t579 = getelementptr i8, ptr %t567, i32 %t574
  store i8 %t578, ptr %t579
  br label %str_loop_inc94
str_pad93:
  %t580 = getelementptr i8, ptr %t567, i32 %t574
  store i8 32, ptr %t580
  br label %str_loop_inc94
str_loop_inc94:
  %t581 = add i32 %t574, 1
  store i32 %t581, ptr %t573
  br label %str_loop_cond90
str_loop_end95:
  %t582 = sext i32 7 to i64
  %t583 = sub i64 %t582, 1
  %t584 = mul i64 %t583, 1
  %t585 = add i64 0, %t584
  %t586 = mul i64 %t585, 4
  %t587 = getelementptr i8, ptr %t10, i64 %t586
  %t588 = alloca i8, i32 4
  %t589 = getelementptr i8, ptr %t588, i32 0
  store i8 73, ptr %t589
  %t590 = getelementptr i8, ptr %t588, i32 1
  store i8 69, ptr %t590
  %t591 = getelementptr i8, ptr %t588, i32 2
  store i8 79, ptr %t591
  %t592 = getelementptr i8, ptr %t588, i32 3
  store i8 87, ptr %t592
  %t593 = alloca i32
  store i32 0, ptr %t593
  br label %str_loop_cond96
str_loop_cond96:
  %t594 = load i32, ptr %t593
  %t595 = icmp slt i32 %t594, 4
  br i1 %t595, label %str_loop_body97, label %str_loop_end101
str_loop_body97:
  %t596 = icmp slt i32 %t594, 4
  br i1 %t596, label %str_copy98, label %str_pad99
str_copy98:
  %t597 = getelementptr i8, ptr %t588, i32 %t594
  %t598 = load i8, ptr %t597
  %t599 = getelementptr i8, ptr %t587, i32 %t594
  store i8 %t598, ptr %t599
  br label %str_loop_inc100
str_pad99:
  %t600 = getelementptr i8, ptr %t587, i32 %t594
  store i8 32, ptr %t600
  br label %str_loop_inc100
str_loop_inc100:
  %t601 = add i32 %t594, 1
  store i32 %t601, ptr %t593
  br label %str_loop_cond96
str_loop_end101:
  %t602 = sext i32 8 to i64
  %t603 = sub i64 %t602, 1
  %t604 = mul i64 %t603, 1
  %t605 = add i64 0, %t604
  %t606 = mul i64 %t605, 4
  %t607 = getelementptr i8, ptr %t10, i64 %t606
  %t608 = alloca i8, i32 4
  %t609 = getelementptr i8, ptr %t608, i32 0
  store i8 73, ptr %t609
  %t610 = getelementptr i8, ptr %t608, i32 1
  store i8 69, ptr %t610
  %t611 = getelementptr i8, ptr %t608, i32 2
  store i8 82, ptr %t611
  %t612 = getelementptr i8, ptr %t608, i32 3
  store i8 85, ptr %t612
  %t613 = alloca i32
  store i32 0, ptr %t613
  br label %str_loop_cond102
str_loop_cond102:
  %t614 = load i32, ptr %t613
  %t615 = icmp slt i32 %t614, 4
  br i1 %t615, label %str_loop_body103, label %str_loop_end107
str_loop_body103:
  %t616 = icmp slt i32 %t614, 4
  br i1 %t616, label %str_copy104, label %str_pad105
str_copy104:
  %t617 = getelementptr i8, ptr %t608, i32 %t614
  %t618 = load i8, ptr %t617
  %t619 = getelementptr i8, ptr %t607, i32 %t614
  store i8 %t618, ptr %t619
  br label %str_loop_inc106
str_pad105:
  %t620 = getelementptr i8, ptr %t607, i32 %t614
  store i8 32, ptr %t620
  br label %str_loop_inc106
str_loop_inc106:
  %t621 = add i32 %t614, 1
  store i32 %t621, ptr %t613
  br label %str_loop_cond102
str_loop_end107:
  %t622 = sext i32 9 to i64
  %t623 = sub i64 %t622, 1
  %t624 = mul i64 %t623, 1
  %t625 = add i64 0, %t624
  %t626 = mul i64 %t625, 4
  %t627 = getelementptr i8, ptr %t10, i64 %t626
  %t628 = alloca i8, i32 4
  %t629 = getelementptr i8, ptr %t628, i32 0
  store i8 68, ptr %t629
  %t630 = getelementptr i8, ptr %t628, i32 1
  store i8 74, ptr %t630
  %t631 = getelementptr i8, ptr %t628, i32 2
  store i8 78, ptr %t631
  %t632 = getelementptr i8, ptr %t628, i32 3
  store i8 67, ptr %t632
  %t633 = alloca i32
  store i32 0, ptr %t633
  br label %str_loop_cond108
str_loop_cond108:
  %t634 = load i32, ptr %t633
  %t635 = icmp slt i32 %t634, 4
  br i1 %t635, label %str_loop_body109, label %str_loop_end113
str_loop_body109:
  %t636 = icmp slt i32 %t634, 4
  br i1 %t636, label %str_copy110, label %str_pad111
str_copy110:
  %t637 = getelementptr i8, ptr %t628, i32 %t634
  %t638 = load i8, ptr %t637
  %t639 = getelementptr i8, ptr %t627, i32 %t634
  store i8 %t638, ptr %t639
  br label %str_loop_inc112
str_pad111:
  %t640 = getelementptr i8, ptr %t627, i32 %t634
  store i8 32, ptr %t640
  br label %str_loop_inc112
str_loop_inc112:
  %t641 = add i32 %t634, 1
  store i32 %t641, ptr %t633
  br label %str_loop_cond108
str_loop_end113:
  %t642 = sext i32 10 to i64
  %t643 = sub i64 %t642, 1
  %t644 = mul i64 %t643, 1
  %t645 = add i64 0, %t644
  %t646 = mul i64 %t645, 4
  %t647 = getelementptr i8, ptr %t10, i64 %t646
  %t648 = alloca i8, i32 4
  %t649 = getelementptr i8, ptr %t648, i32 0
  store i8 68, ptr %t649
  %t650 = getelementptr i8, ptr %t648, i32 1
  store i8 74, ptr %t650
  %t651 = getelementptr i8, ptr %t648, i32 2
  store i8 65, ptr %t651
  %t652 = getelementptr i8, ptr %t648, i32 3
  store i8 76, ptr %t652
  %t653 = alloca i32
  store i32 0, ptr %t653
  br label %str_loop_cond114
str_loop_cond114:
  %t654 = load i32, ptr %t653
  %t655 = icmp slt i32 %t654, 4
  br i1 %t655, label %str_loop_body115, label %str_loop_end119
str_loop_body115:
  %t656 = icmp slt i32 %t654, 4
  br i1 %t656, label %str_copy116, label %str_pad117
str_copy116:
  %t657 = getelementptr i8, ptr %t648, i32 %t654
  %t658 = load i8, ptr %t657
  %t659 = getelementptr i8, ptr %t647, i32 %t654
  store i8 %t658, ptr %t659
  br label %str_loop_inc118
str_pad117:
  %t660 = getelementptr i8, ptr %t647, i32 %t654
  store i8 32, ptr %t660
  br label %str_loop_inc118
str_loop_inc118:
  %t661 = add i32 %t654, 1
  store i32 %t661, ptr %t653
  br label %str_loop_cond114
str_loop_end119:
  %t662 = sext i32 1 to i64
  %t663 = sub i64 %t662, 1
  %t664 = mul i64 %t663, 1
  %t665 = add i64 0, %t664
  %t666 = getelementptr i32, ptr %t7, i64 %t665
  %t667 = zext i1 1 to i32
  store i32 %t667, ptr %t666
  %t668 = sext i32 2 to i64
  %t669 = sub i64 %t668, 1
  %t670 = mul i64 %t669, 1
  %t671 = add i64 0, %t670
  %t672 = getelementptr i32, ptr %t7, i64 %t671
  %t673 = zext i1 0 to i32
  store i32 %t673, ptr %t672
  %t674 = sext i32 3 to i64
  %t675 = sub i64 %t674, 1
  %t676 = mul i64 %t675, 1
  %t677 = add i64 0, %t676
  %t678 = getelementptr i32, ptr %t7, i64 %t677
  %t679 = zext i1 1 to i32
  store i32 %t679, ptr %t678
  %t680 = sext i32 4 to i64
  %t681 = sub i64 %t680, 1
  %t682 = mul i64 %t681, 1
  %t683 = add i64 0, %t682
  %t684 = getelementptr i32, ptr %t7, i64 %t683
  %t685 = zext i1 1 to i32
  store i32 %t685, ptr %t684
  %t686 = sext i32 5 to i64
  %t687 = sub i64 %t686, 1
  %t688 = mul i64 %t687, 1
  %t689 = add i64 0, %t688
  %t690 = getelementptr i32, ptr %t7, i64 %t689
  %t691 = zext i1 1 to i32
  store i32 %t691, ptr %t690
  %t692 = sext i32 6 to i64
  %t693 = sub i64 %t692, 1
  %t694 = mul i64 %t693, 1
  %t695 = add i64 0, %t694
  %t696 = getelementptr i32, ptr %t7, i64 %t695
  %t697 = zext i1 0 to i32
  store i32 %t697, ptr %t696
  %t698 = sext i32 7 to i64
  %t699 = sub i64 %t698, 1
  %t700 = mul i64 %t699, 1
  %t701 = add i64 0, %t700
  %t702 = getelementptr i32, ptr %t7, i64 %t701
  %t703 = zext i1 0 to i32
  store i32 %t703, ptr %t702
  %t704 = sext i32 8 to i64
  %t705 = sub i64 %t704, 1
  %t706 = mul i64 %t705, 1
  %t707 = add i64 0, %t706
  %t708 = getelementptr i32, ptr %t7, i64 %t707
  %t709 = zext i1 1 to i32
  store i32 %t709, ptr %t708
  %t710 = sext i32 9 to i64
  %t711 = sub i64 %t710, 1
  %t712 = mul i64 %t711, 1
  %t713 = add i64 0, %t712
  %t714 = getelementptr i32, ptr %t7, i64 %t713
  %t715 = zext i1 1 to i32
  store i32 %t715, ptr %t714
  %t716 = sext i32 10 to i64
  %t717 = sub i64 %t716, 1
  %t718 = mul i64 %t717, 1
  %t719 = add i64 0, %t718
  %t720 = getelementptr i32, ptr %t7, i64 %t719
  %t721 = zext i1 0 to i32
  store i32 %t721, ptr %t720
  %t722 = sext i32 1 to i64
  %t723 = sub i64 %t722, 1
  %t724 = mul i64 %t723, 1
  %t725 = add i64 0, %t724
  %t726 = getelementptr i32, ptr %t8, i64 %t725
  %t727 = zext i1 0 to i32
  store i32 %t727, ptr %t726
  %t728 = sext i32 2 to i64
  %t729 = sub i64 %t728, 1
  %t730 = mul i64 %t729, 1
  %t731 = add i64 0, %t730
  %t732 = getelementptr i32, ptr %t8, i64 %t731
  %t733 = zext i1 0 to i32
  store i32 %t733, ptr %t732
  %t734 = sext i32 3 to i64
  %t735 = sub i64 %t734, 1
  %t736 = mul i64 %t735, 1
  %t737 = add i64 0, %t736
  %t738 = getelementptr i32, ptr %t8, i64 %t737
  %t739 = zext i1 0 to i32
  store i32 %t739, ptr %t738
  %t740 = sext i32 4 to i64
  %t741 = sub i64 %t740, 1
  %t742 = mul i64 %t741, 1
  %t743 = add i64 0, %t742
  %t744 = getelementptr i32, ptr %t8, i64 %t743
  %t745 = zext i1 1 to i32
  store i32 %t745, ptr %t744
  %t746 = sext i32 5 to i64
  %t747 = sub i64 %t746, 1
  %t748 = mul i64 %t747, 1
  %t749 = add i64 0, %t748
  %t750 = getelementptr i32, ptr %t8, i64 %t749
  %t751 = zext i1 0 to i32
  store i32 %t751, ptr %t750
  %t752 = sext i32 6 to i64
  %t753 = sub i64 %t752, 1
  %t754 = mul i64 %t753, 1
  %t755 = add i64 0, %t754
  %t756 = getelementptr i32, ptr %t8, i64 %t755
  %t757 = zext i1 0 to i32
  store i32 %t757, ptr %t756
  %t758 = sext i32 7 to i64
  %t759 = sub i64 %t758, 1
  %t760 = mul i64 %t759, 1
  %t761 = add i64 0, %t760
  %t762 = getelementptr i32, ptr %t8, i64 %t761
  %t763 = zext i1 1 to i32
  store i32 %t763, ptr %t762
  %t764 = sext i32 8 to i64
  %t765 = sub i64 %t764, 1
  %t766 = mul i64 %t765, 1
  %t767 = add i64 0, %t766
  %t768 = getelementptr i32, ptr %t8, i64 %t767
  %t769 = zext i1 1 to i32
  store i32 %t769, ptr %t768
  %t770 = sext i32 9 to i64
  %t771 = sub i64 %t770, 1
  %t772 = mul i64 %t771, 1
  %t773 = add i64 0, %t772
  %t774 = getelementptr i32, ptr %t8, i64 %t773
  %t775 = zext i1 0 to i32
  store i32 %t775, ptr %t774
  %t776 = sext i32 10 to i64
  %t777 = sub i64 %t776, 1
  %t778 = mul i64 %t777, 1
  %t779 = add i64 0, %t778
  %t780 = getelementptr i32, ptr %t8, i64 %t779
  %t781 = zext i1 1 to i32
  store i32 %t781, ptr %t780
  br label %do_prelude120
do_prelude120:
  store i32 1, ptr %t11
  %t782 = icmp sle i32 1, 10
  %t783 = icmp ne i32 1, 0
  br i1 %t783, label %do_trip_range123, label %do_trip_zero_step124
do_trip_zero_step124:
  %t784 = getelementptr [6 x i8], ptr @str15, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t784, i32 354, i32 7)
  %t785 = getelementptr [6 x i8], ptr @str16, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t785)
  call void @llvm.trap()
  unreachable
do_trip_range123:
  br i1 %t782, label %do_trip_calc121, label %do_trip_empty122
do_trip_calc121:
  %t786 = sub i32 10, 1
  %t787 = add i32 %t786, 1
  %t788 = sdiv i32 %t787, 1
  %t789 = sext i32 %t788 to i64
  br label %do_trip_done125
do_trip_empty122:
  br label %do_trip_done125
do_trip_done125:
  %t790 = phi i64 [ %t789, %do_trip_calc121 ], [ 0, %do_trip_empty122 ]
  br label %do_test126
do_test126:
  %t791 = phi i64 [ 0, %do_trip_done125 ], [ %t792, %do_inc127 ]
  %t793 = icmp slt i64 %t791, %t790
  br i1 %t793, label %bb10, label %bb20
bb10:
  %t794 = load i32, ptr %t11
  %t795 = sext i32 %t794 to i64
  %t796 = sub i64 %t795, 1
  %t797 = mul i64 %t796, 1
  %t798 = add i64 0, %t797
  %t799 = getelementptr i32, ptr %arg0, i64 %t798
  %t800 = load i32, ptr %t11
  %t801 = sext i32 %t800 to i64
  %t802 = sub i64 %t801, 1
  %t803 = mul i64 %t802, 1
  %t804 = add i64 0, %t803
  %t805 = getelementptr i32, ptr %t2, i64 %t804
  %t806 = load i32, ptr %t805
  store i32 %t806, ptr %t799
  %t807 = load i32, ptr %t11
  %t808 = sext i32 %t807 to i64
  %t809 = sub i64 %t808, 1
  %t810 = mul i64 %t809, 1
  %t811 = add i64 0, %t810
  %t812 = getelementptr i32, ptr %arg1, i64 %t811
  %t813 = load i32, ptr %t11
  %t814 = sext i32 %t813 to i64
  %t815 = sub i64 %t814, 1
  %t816 = mul i64 %t815, 1
  %t817 = add i64 0, %t816
  %t818 = getelementptr i32, ptr %t3, i64 %t817
  %t819 = load i32, ptr %t818
  store i32 %t819, ptr %t812
  %t820 = load i32, ptr %t11
  %t821 = sext i32 %t820 to i64
  %t822 = sub i64 %t821, 1
  %t823 = mul i64 %t822, 1
  %t824 = add i64 0, %t823
  %t825 = getelementptr i32, ptr %arg2, i64 %t824
  %t826 = load i32, ptr %t11
  %t827 = sext i32 %t826 to i64
  %t828 = sub i64 %t827, 1
  %t829 = mul i64 %t828, 1
  %t830 = add i64 0, %t829
  %t831 = getelementptr i32, ptr %t4, i64 %t830
  %t832 = load i32, ptr %t831
  store i32 %t832, ptr %t825
  %t833 = load i32, ptr %t11
  %t834 = sext i32 %t833 to i64
  %t835 = sub i64 %t834, 1
  %t836 = mul i64 %t835, 1
  %t837 = add i64 0, %t836
  %t838 = getelementptr float, ptr %arg3, i64 %t837
  %t839 = load i32, ptr %t11
  %t840 = sext i32 %t839 to i64
  %t841 = sub i64 %t840, 1
  %t842 = mul i64 %t841, 1
  %t843 = add i64 0, %t842
  %t844 = getelementptr float, ptr %t5, i64 %t843
  %t845 = load float, ptr %t844
  store float %t845, ptr %t838
  %t846 = load i32, ptr %t11
  %t847 = sext i32 %t846 to i64
  %t848 = sub i64 %t847, 1
  %t849 = mul i64 %t848, 1
  %t850 = add i64 0, %t849
  %t851 = getelementptr float, ptr %arg4, i64 %t850
  %t852 = load i32, ptr %t11
  %t853 = sext i32 %t852 to i64
  %t854 = sub i64 %t853, 1
  %t855 = mul i64 %t854, 1
  %t856 = add i64 0, %t855
  %t857 = getelementptr float, ptr %t6, i64 %t856
  %t858 = load float, ptr %t857
  store float %t858, ptr %t851
  %t859 = load i32, ptr %t11
  %t860 = sext i32 %t859 to i64
  %t861 = sub i64 %t860, 1
  %t862 = mul i64 %t861, 1
  %t863 = add i64 0, %t862
  %t864 = getelementptr i32, ptr %arg5, i64 %t863
  %t865 = load i32, ptr %t11
  %t866 = sext i32 %t865 to i64
  %t867 = sub i64 %t866, 1
  %t868 = mul i64 %t867, 1
  %t869 = add i64 0, %t868
  %t870 = getelementptr i32, ptr %t7, i64 %t869
  %t871 = load i32, ptr %t870
  %t872 = trunc i32 %t871 to i1
  %t873 = zext i1 %t872 to i32
  store i32 %t873, ptr %t864
  %t874 = load i32, ptr %t11
  %t875 = sext i32 %t874 to i64
  %t876 = sub i64 %t875, 1
  %t877 = mul i64 %t876, 1
  %t878 = add i64 0, %t877
  %t879 = getelementptr i32, ptr %arg6, i64 %t878
  %t880 = load i32, ptr %t11
  %t881 = sext i32 %t880 to i64
  %t882 = sub i64 %t881, 1
  %t883 = mul i64 %t882, 1
  %t884 = add i64 0, %t883
  %t885 = getelementptr i32, ptr %t8, i64 %t884
  %t886 = load i32, ptr %t885
  %t887 = trunc i32 %t886 to i1
  %t888 = zext i1 %t887 to i32
  store i32 %t888, ptr %t879
  %t889 = load i32, ptr %t11
  %t890 = sext i32 %t889 to i64
  %t891 = sub i64 %t890, 1
  %t892 = mul i64 %t891, 1
  %t893 = add i64 0, %t892
  %t894 = sext i32 %t0 to i64
  %t895 = mul i64 %t893, %t894
  %t896 = getelementptr i8, ptr %arg7, i64 %t895
  %t897 = load i32, ptr %t11
  %t898 = sext i32 %t897 to i64
  %t899 = sub i64 %t898, 1
  %t900 = mul i64 %t899, 1
  %t901 = add i64 0, %t900
  %t902 = mul i64 %t901, 4
  %t903 = getelementptr i8, ptr %t9, i64 %t902
  %t904 = alloca i32
  store i32 0, ptr %t904
  br label %str_loop_cond128
str_loop_cond128:
  %t905 = load i32, ptr %t904
  %t906 = icmp slt i32 %t905, 4
  br i1 %t906, label %str_loop_body129, label %str_loop_end133
str_loop_body129:
  %t907 = icmp slt i32 %t905, 4
  br i1 %t907, label %str_copy130, label %str_pad131
str_copy130:
  %t908 = getelementptr i8, ptr %t903, i32 %t905
  %t909 = load i8, ptr %t908
  %t910 = getelementptr i8, ptr %t896, i32 %t905
  store i8 %t909, ptr %t910
  br label %str_loop_inc132
str_pad131:
  %t911 = getelementptr i8, ptr %t896, i32 %t905
  store i8 32, ptr %t911
  br label %str_loop_inc132
str_loop_inc132:
  %t912 = add i32 %t905, 1
  store i32 %t912, ptr %t904
  br label %str_loop_cond128
str_loop_end133:
  %t913 = load i32, ptr %t11
  %t914 = sext i32 %t913 to i64
  %t915 = sub i64 %t914, 1
  %t916 = mul i64 %t915, 1
  %t917 = add i64 0, %t916
  %t918 = sext i32 %t1 to i64
  %t919 = mul i64 %t917, %t918
  %t920 = getelementptr i8, ptr %arg8, i64 %t919
  %t921 = load i32, ptr %t11
  %t922 = sext i32 %t921 to i64
  %t923 = sub i64 %t922, 1
  %t924 = mul i64 %t923, 1
  %t925 = add i64 0, %t924
  %t926 = mul i64 %t925, 4
  %t927 = getelementptr i8, ptr %t10, i64 %t926
  %t928 = alloca i32
  store i32 0, ptr %t928
  br label %str_loop_cond134
str_loop_cond134:
  %t929 = load i32, ptr %t928
  %t930 = icmp slt i32 %t929, 4
  br i1 %t930, label %str_loop_body135, label %str_loop_end139
str_loop_body135:
  %t931 = icmp slt i32 %t929, 4
  br i1 %t931, label %str_copy136, label %str_pad137
str_copy136:
  %t932 = getelementptr i8, ptr %t927, i32 %t929
  %t933 = load i8, ptr %t932
  %t934 = getelementptr i8, ptr %t920, i32 %t929
  store i8 %t933, ptr %t934
  br label %str_loop_inc138
str_pad137:
  %t935 = getelementptr i8, ptr %t920, i32 %t929
  store i8 32, ptr %t935
  br label %str_loop_inc138
str_loop_inc138:
  %t936 = add i32 %t929, 1
  store i32 %t936, ptr %t928
  br label %str_loop_cond134
str_loop_end139:
  br label %L1
L1:
  br label %do_inc127
do_inc127:
  %t937 = load i32, ptr %t11
  %t938 = add i32 %t937, 1
  store i32 %t938, ptr %t11
  %t792 = add i64 %t791, 1
  br label %do_test126
bb20:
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
@str7 = private unnamed_addr constant [74 x i8] c" \0A DIRAF1 - (410) DIRECT ACCESS UNFORMATTED FILE\0A\0A SUBSET REF. - 12.10.1\0A\00", align 1
@str8 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str9 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str10 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str11 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [325 x i8] c"                                                 EACH TEST READS 10 RECORDS AND \0A                                                 EACH RECORD IS CHECKED, I.E.,  \0A                                                 THERE ARE 10 SUBTESTS MADE FOR \0A                                                 EACH TEST                      \0A\00", align 1
@str14 = private unnamed_addr constant [7 x i8] c"DIRECT\00", align 1
@str15 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM407.f\00", align 1
@str16 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str17 = private unnamed_addr constant [5 x i8] c"ifsl\00", align 1
@str18 = private unnamed_addr constant [28 x i8] c"   %3d     FAIL ON REC %2d\0A\00", align 1
@str19 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str20 = private unnamed_addr constant [89 x i8] c"                 COMPUTED: %2d %s %*.*s %1c\0A                 CORRECT:  %2d %s %*.*s %1c\0A\00", align 1
@str21 = private unnamed_addr constant [13 x i8] c"isiisiisiisi\00", align 1
@str22 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str23 = private unnamed_addr constant [5 x i8] c"lsif\00", align 1
@str24 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@str25 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@str26 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@str27 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@str28 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
@str29 = private unnamed_addr constant [49 x i8] c" \0A *%*.*sEND*              END OF TEST - %*.*s\0A\0A\00", align 1
@str30 = private unnamed_addr constant [44 x i8] c" %*.*s             %*.*s   *   %*.*s/%*.*s\0A\00", align 1
@str31 = private unnamed_addr constant [13 x i8] c"iisiisiisiis\00", align 1
@str32 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
define i32 @main() {
entry:
  call void @fm407_()
  ret i32 0
}
declare void @llvm.trap()
declare i32 @col6forge_read_direct_typed(i32, i32, ptr, ptr, ptr, i32)
declare i32 @col6forge_open_ex(i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, i32, i32)
declare i32 @col6forge_stream_rec_guard(i32)
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare void @col6forge_write_direct_typed(i32, i32, ptr, ptr, ptr, i32)
declare void @col6forge_clear_runtime_source_context()
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare ptr @col6forge_fmt_f(i32, i32, i32, double)
