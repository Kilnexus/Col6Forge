; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM103.f"
@fmt_fm103_77701 = private unnamed_addr constant [242 x i8] c"%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm103_77702 = private unnamed_addr constant [69 x i8] c"          PREMATURE EOF ONLY %3d RECORDS LUN %2d OUT OF %3d RECORDS\0A\00", align 1
@fmt_fm103_77703 = private unnamed_addr constant [45 x i8] c"          FILE ON LUN %2d OK... %3d RECORDS\0A\00", align 1
@fmt_fm103_77704 = private unnamed_addr constant [58 x i8] c"          FILE ON LUN %2d TOO LONG MORE THAN %3d RECORDS\0A\00", align 1
@fmt_fm103_77705 = private unnamed_addr constant [243 x i8] c" %1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm103_77706 = private unnamed_addr constant [55 x i8] c"          FILE I09 CREATED WITH 31 SEQUENTIAL RECORDS\0A\00", align 1
@fmt_fm103_77751 = private unnamed_addr constant [93 x i8] c"%3d%2d%2d%3d%3d%3d%4d     %5d     %5.2f     %1s%1s%1s%1s%1s     %5d     %5.4f     %2s%2s%1s\0A\00", align 1
@fmt_fm103_77752 = private unnamed_addr constant [88 x i8] c"%3d%2d%2d%3d%3d%3d%4d%5d     %5.2f     %1s%1s%1s%1s%1s     %5d     %5.4f     %1s%2s%2s\0A\00", align 1
@fmt_fm103_77753 = private unnamed_addr constant [81 x i8] c"       %3d      %4d     %5d               %1s         %5d     %5.4f         %1s\0A\00", align 1
@fmt_fm103_77754 = private unnamed_addr constant [76 x i8] c"       %3d      %4d%5d               %1s         %5d     %5.4f         %1s\0A\00", align 1
@fmt_fm103_90000 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm103_90002 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm103_90001 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm103_90003 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm103_90004 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm103_90005 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm103_90006 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm103_90011 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm103_90008 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@fmt_fm103_90009 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@fmt_fm103_90010 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
@fmt_fm103_80001 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm103_80002 = private unnamed_addr constant [21 x i8] c"     %5d       FAIL\0A\00", align 1
@fmt_fm103_80003 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@fmt_fm103_80004 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm103_80005 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm103_90007 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM103\0A\00", align 1
define void @fm103_() {
entry:
  %t0 = alloca i8, i32 136
  %t1 = alloca i8, i32 5
  %t2 = alloca i8, i32 6
  %t3 = alloca i8, i32 9
  %t4 = alloca i8
  %t5 = alloca i8
  %t6 = alloca i8
  %t7 = alloca i32
  %t8 = alloca i32
  %t9 = alloca i32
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
  %t22 = alloca i32
  %t23 = alloca float
  %t24 = alloca i32
  %t25 = alloca i32
  %t26 = alloca i32
  %t27 = alloca i32
  %t28 = alloca i32
  %t29 = alloca i32
  %t30 = alloca i32
  %t31 = alloca i32
  %t32 = alloca float
  %t33 = alloca i32
  %t34 = alloca i32
  br label %bb0
bb0:
  %t35 = alloca i8
  %t36 = getelementptr i8, ptr %t35, i32 0
  store i8 57, ptr %t36
  %t37 = alloca i32
  store i32 0, ptr %t37
  br label %str_loop_cond0
str_loop_cond0:
  %t38 = load i32, ptr %t37
  %t39 = icmp slt i32 %t38, 1
  br i1 %t39, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t40 = icmp slt i32 %t38, 1
  br i1 %t40, label %str_copy2, label %str_pad3
str_copy2:
  %t41 = getelementptr i8, ptr %t35, i32 %t38
  %t42 = load i8, ptr %t41
  %t43 = getelementptr i8, ptr %t4, i32 %t38
  store i8 %t42, ptr %t43
  br label %str_loop_inc4
str_pad3:
  %t44 = getelementptr i8, ptr %t4, i32 %t38
  store i8 32, ptr %t44
  br label %str_loop_inc4
str_loop_inc4:
  %t45 = add i32 %t38, 1
  store i32 %t45, ptr %t37
  br label %str_loop_cond0
str_loop_end5:
  %t46 = sext i32 1 to i64
  %t47 = sub i64 %t46, 1
  %t48 = mul i64 %t47, 1
  %t49 = add i64 0, %t48
  %t50 = getelementptr i8, ptr %t1, i64 %t49
  %t51 = alloca i8
  %t52 = getelementptr i8, ptr %t51, i32 0
  store i8 65, ptr %t52
  %t53 = alloca i32
  store i32 0, ptr %t53
  br label %str_loop_cond6
str_loop_cond6:
  %t54 = load i32, ptr %t53
  %t55 = icmp slt i32 %t54, 1
  br i1 %t55, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t56 = icmp slt i32 %t54, 1
  br i1 %t56, label %str_copy8, label %str_pad9
str_copy8:
  %t57 = getelementptr i8, ptr %t51, i32 %t54
  %t58 = load i8, ptr %t57
  %t59 = getelementptr i8, ptr %t50, i32 %t54
  store i8 %t58, ptr %t59
  br label %str_loop_inc10
str_pad9:
  %t60 = getelementptr i8, ptr %t50, i32 %t54
  store i8 32, ptr %t60
  br label %str_loop_inc10
str_loop_inc10:
  %t61 = add i32 %t54, 1
  store i32 %t61, ptr %t53
  br label %str_loop_cond6
str_loop_end11:
  %t62 = sext i32 2 to i64
  %t63 = sub i64 %t62, 1
  %t64 = mul i64 %t63, 1
  %t65 = add i64 0, %t64
  %t66 = getelementptr i8, ptr %t1, i64 %t65
  %t67 = alloca i8
  %t68 = getelementptr i8, ptr %t67, i32 0
  store i8 66, ptr %t68
  %t69 = alloca i32
  store i32 0, ptr %t69
  br label %str_loop_cond12
str_loop_cond12:
  %t70 = load i32, ptr %t69
  %t71 = icmp slt i32 %t70, 1
  br i1 %t71, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t72 = icmp slt i32 %t70, 1
  br i1 %t72, label %str_copy14, label %str_pad15
str_copy14:
  %t73 = getelementptr i8, ptr %t67, i32 %t70
  %t74 = load i8, ptr %t73
  %t75 = getelementptr i8, ptr %t66, i32 %t70
  store i8 %t74, ptr %t75
  br label %str_loop_inc16
str_pad15:
  %t76 = getelementptr i8, ptr %t66, i32 %t70
  store i8 32, ptr %t76
  br label %str_loop_inc16
str_loop_inc16:
  %t77 = add i32 %t70, 1
  store i32 %t77, ptr %t69
  br label %str_loop_cond12
str_loop_end17:
  %t78 = sext i32 3 to i64
  %t79 = sub i64 %t78, 1
  %t80 = mul i64 %t79, 1
  %t81 = add i64 0, %t80
  %t82 = getelementptr i8, ptr %t1, i64 %t81
  %t83 = alloca i8
  %t84 = getelementptr i8, ptr %t83, i32 0
  store i8 67, ptr %t84
  %t85 = alloca i32
  store i32 0, ptr %t85
  br label %str_loop_cond18
str_loop_cond18:
  %t86 = load i32, ptr %t85
  %t87 = icmp slt i32 %t86, 1
  br i1 %t87, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t88 = icmp slt i32 %t86, 1
  br i1 %t88, label %str_copy20, label %str_pad21
str_copy20:
  %t89 = getelementptr i8, ptr %t83, i32 %t86
  %t90 = load i8, ptr %t89
  %t91 = getelementptr i8, ptr %t82, i32 %t86
  store i8 %t90, ptr %t91
  br label %str_loop_inc22
str_pad21:
  %t92 = getelementptr i8, ptr %t82, i32 %t86
  store i8 32, ptr %t92
  br label %str_loop_inc22
str_loop_inc22:
  %t93 = add i32 %t86, 1
  store i32 %t93, ptr %t85
  br label %str_loop_cond18
str_loop_end23:
  %t94 = sext i32 4 to i64
  %t95 = sub i64 %t94, 1
  %t96 = mul i64 %t95, 1
  %t97 = add i64 0, %t96
  %t98 = getelementptr i8, ptr %t1, i64 %t97
  %t99 = alloca i8
  %t100 = getelementptr i8, ptr %t99, i32 0
  store i8 68, ptr %t100
  %t101 = alloca i32
  store i32 0, ptr %t101
  br label %str_loop_cond24
str_loop_cond24:
  %t102 = load i32, ptr %t101
  %t103 = icmp slt i32 %t102, 1
  br i1 %t103, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t104 = icmp slt i32 %t102, 1
  br i1 %t104, label %str_copy26, label %str_pad27
str_copy26:
  %t105 = getelementptr i8, ptr %t99, i32 %t102
  %t106 = load i8, ptr %t105
  %t107 = getelementptr i8, ptr %t98, i32 %t102
  store i8 %t106, ptr %t107
  br label %str_loop_inc28
str_pad27:
  %t108 = getelementptr i8, ptr %t98, i32 %t102
  store i8 32, ptr %t108
  br label %str_loop_inc28
str_loop_inc28:
  %t109 = add i32 %t102, 1
  store i32 %t109, ptr %t101
  br label %str_loop_cond24
str_loop_end29:
  %t110 = sext i32 5 to i64
  %t111 = sub i64 %t110, 1
  %t112 = mul i64 %t111, 1
  %t113 = add i64 0, %t112
  %t114 = getelementptr i8, ptr %t1, i64 %t113
  %t115 = alloca i8
  %t116 = getelementptr i8, ptr %t115, i32 0
  store i8 69, ptr %t116
  %t117 = alloca i32
  store i32 0, ptr %t117
  br label %str_loop_cond30
str_loop_cond30:
  %t118 = load i32, ptr %t117
  %t119 = icmp slt i32 %t118, 1
  br i1 %t119, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t120 = icmp slt i32 %t118, 1
  br i1 %t120, label %str_copy32, label %str_pad33
str_copy32:
  %t121 = getelementptr i8, ptr %t115, i32 %t118
  %t122 = load i8, ptr %t121
  %t123 = getelementptr i8, ptr %t114, i32 %t118
  store i8 %t122, ptr %t123
  br label %str_loop_inc34
str_pad33:
  %t124 = getelementptr i8, ptr %t114, i32 %t118
  store i8 32, ptr %t124
  br label %str_loop_inc34
str_loop_inc34:
  %t125 = add i32 %t118, 1
  store i32 %t125, ptr %t117
  br label %str_loop_cond30
str_loop_end35:
  %t126 = sext i32 1 to i64
  %t127 = sub i64 %t126, 1
  %t128 = mul i64 %t127, 1
  %t129 = add i64 0, %t128
  %t130 = mul i64 %t129, 2
  %t131 = getelementptr i8, ptr %t2, i64 %t130
  %t132 = alloca i8, i32 2
  %t133 = getelementptr i8, ptr %t132, i32 0
  store i8 72, ptr %t133
  %t134 = getelementptr i8, ptr %t132, i32 1
  store i8 69, ptr %t134
  %t135 = alloca i32
  store i32 0, ptr %t135
  br label %str_loop_cond36
str_loop_cond36:
  %t136 = load i32, ptr %t135
  %t137 = icmp slt i32 %t136, 2
  br i1 %t137, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t138 = icmp slt i32 %t136, 2
  br i1 %t138, label %str_copy38, label %str_pad39
str_copy38:
  %t139 = getelementptr i8, ptr %t132, i32 %t136
  %t140 = load i8, ptr %t139
  %t141 = getelementptr i8, ptr %t131, i32 %t136
  store i8 %t140, ptr %t141
  br label %str_loop_inc40
str_pad39:
  %t142 = getelementptr i8, ptr %t131, i32 %t136
  store i8 32, ptr %t142
  br label %str_loop_inc40
str_loop_inc40:
  %t143 = add i32 %t136, 1
  store i32 %t143, ptr %t135
  br label %str_loop_cond36
str_loop_end41:
  %t144 = sext i32 2 to i64
  %t145 = sub i64 %t144, 1
  %t146 = mul i64 %t145, 1
  %t147 = add i64 0, %t146
  %t148 = mul i64 %t147, 2
  %t149 = getelementptr i8, ptr %t2, i64 %t148
  %t150 = alloca i8, i32 2
  %t151 = getelementptr i8, ptr %t150, i32 0
  store i8 76, ptr %t151
  %t152 = getelementptr i8, ptr %t150, i32 1
  store i8 76, ptr %t152
  %t153 = alloca i32
  store i32 0, ptr %t153
  br label %str_loop_cond42
str_loop_cond42:
  %t154 = load i32, ptr %t153
  %t155 = icmp slt i32 %t154, 2
  br i1 %t155, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t156 = icmp slt i32 %t154, 2
  br i1 %t156, label %str_copy44, label %str_pad45
str_copy44:
  %t157 = getelementptr i8, ptr %t150, i32 %t154
  %t158 = load i8, ptr %t157
  %t159 = getelementptr i8, ptr %t149, i32 %t154
  store i8 %t158, ptr %t159
  br label %str_loop_inc46
str_pad45:
  %t160 = getelementptr i8, ptr %t149, i32 %t154
  store i8 32, ptr %t160
  br label %str_loop_inc46
str_loop_inc46:
  %t161 = add i32 %t154, 1
  store i32 %t161, ptr %t153
  br label %str_loop_cond42
str_loop_end47:
  %t162 = sext i32 3 to i64
  %t163 = sub i64 %t162, 1
  %t164 = mul i64 %t163, 1
  %t165 = add i64 0, %t164
  %t166 = mul i64 %t165, 2
  %t167 = getelementptr i8, ptr %t2, i64 %t166
  %t168 = alloca i8
  %t169 = getelementptr i8, ptr %t168, i32 0
  store i8 79, ptr %t169
  %t170 = alloca i32
  store i32 0, ptr %t170
  br label %str_loop_cond48
str_loop_cond48:
  %t171 = load i32, ptr %t170
  %t172 = icmp slt i32 %t171, 2
  br i1 %t172, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t173 = icmp slt i32 %t171, 1
  br i1 %t173, label %str_copy50, label %str_pad51
str_copy50:
  %t174 = getelementptr i8, ptr %t168, i32 %t171
  %t175 = load i8, ptr %t174
  %t176 = getelementptr i8, ptr %t167, i32 %t171
  store i8 %t175, ptr %t176
  br label %str_loop_inc52
str_pad51:
  %t177 = getelementptr i8, ptr %t167, i32 %t171
  store i8 32, ptr %t177
  br label %str_loop_inc52
str_loop_inc52:
  %t178 = add i32 %t171, 1
  store i32 %t178, ptr %t170
  br label %str_loop_cond48
str_loop_end53:
  %t179 = sext i32 1 to i64
  %t180 = sub i64 %t179, 1
  %t181 = mul i64 %t180, 1
  %t182 = add i64 0, %t181
  %t183 = mul i64 %t182, 3
  %t184 = getelementptr i8, ptr %t3, i64 %t183
  %t185 = alloca i8
  %t186 = getelementptr i8, ptr %t185, i32 0
  store i8 72, ptr %t186
  %t187 = alloca i32
  store i32 0, ptr %t187
  br label %str_loop_cond54
str_loop_cond54:
  %t188 = load i32, ptr %t187
  %t189 = icmp slt i32 %t188, 3
  br i1 %t189, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t190 = icmp slt i32 %t188, 1
  br i1 %t190, label %str_copy56, label %str_pad57
str_copy56:
  %t191 = getelementptr i8, ptr %t185, i32 %t188
  %t192 = load i8, ptr %t191
  %t193 = getelementptr i8, ptr %t184, i32 %t188
  store i8 %t192, ptr %t193
  br label %str_loop_inc58
str_pad57:
  %t194 = getelementptr i8, ptr %t184, i32 %t188
  store i8 32, ptr %t194
  br label %str_loop_inc58
str_loop_inc58:
  %t195 = add i32 %t188, 1
  store i32 %t195, ptr %t187
  br label %str_loop_cond54
str_loop_end59:
  %t196 = sext i32 2 to i64
  %t197 = sub i64 %t196, 1
  %t198 = mul i64 %t197, 1
  %t199 = add i64 0, %t198
  %t200 = mul i64 %t199, 3
  %t201 = getelementptr i8, ptr %t3, i64 %t200
  %t202 = alloca i8, i32 2
  %t203 = getelementptr i8, ptr %t202, i32 0
  store i8 69, ptr %t203
  %t204 = getelementptr i8, ptr %t202, i32 1
  store i8 76, ptr %t204
  %t205 = alloca i32
  store i32 0, ptr %t205
  br label %str_loop_cond60
str_loop_cond60:
  %t206 = load i32, ptr %t205
  %t207 = icmp slt i32 %t206, 3
  br i1 %t207, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t208 = icmp slt i32 %t206, 2
  br i1 %t208, label %str_copy62, label %str_pad63
str_copy62:
  %t209 = getelementptr i8, ptr %t202, i32 %t206
  %t210 = load i8, ptr %t209
  %t211 = getelementptr i8, ptr %t201, i32 %t206
  store i8 %t210, ptr %t211
  br label %str_loop_inc64
str_pad63:
  %t212 = getelementptr i8, ptr %t201, i32 %t206
  store i8 32, ptr %t212
  br label %str_loop_inc64
str_loop_inc64:
  %t213 = add i32 %t206, 1
  store i32 %t213, ptr %t205
  br label %str_loop_cond60
str_loop_end65:
  %t214 = sext i32 3 to i64
  %t215 = sub i64 %t214, 1
  %t216 = mul i64 %t215, 1
  %t217 = add i64 0, %t216
  %t218 = mul i64 %t217, 3
  %t219 = getelementptr i8, ptr %t3, i64 %t218
  %t220 = alloca i8, i32 2
  %t221 = getelementptr i8, ptr %t220, i32 0
  store i8 76, ptr %t221
  %t222 = getelementptr i8, ptr %t220, i32 1
  store i8 79, ptr %t222
  %t223 = alloca i32
  store i32 0, ptr %t223
  br label %str_loop_cond66
str_loop_cond66:
  %t224 = load i32, ptr %t223
  %t225 = icmp slt i32 %t224, 3
  br i1 %t225, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t226 = icmp slt i32 %t224, 2
  br i1 %t226, label %str_copy68, label %str_pad69
str_copy68:
  %t227 = getelementptr i8, ptr %t220, i32 %t224
  %t228 = load i8, ptr %t227
  %t229 = getelementptr i8, ptr %t219, i32 %t224
  store i8 %t228, ptr %t229
  br label %str_loop_inc70
str_pad69:
  %t230 = getelementptr i8, ptr %t219, i32 %t224
  store i8 32, ptr %t230
  br label %str_loop_inc70
str_loop_inc70:
  %t231 = add i32 %t224, 1
  store i32 %t231, ptr %t223
  br label %str_loop_cond66
str_loop_end71:
  br label %L77701
L77701:
  br label %L77702
L77702:
  br label %L77703
L77703:
  br label %L77704
L77704:
  br label %L77705
L77705:
  br label %L77706
L77706:
  br label %L77751
L77751:
  br label %L77752
L77752:
  br label %L77753
L77753:
  br label %L77754
L77754:
  br label %bb12
bb12:
  store i32 5, ptr %t7
  store i32 6, ptr %t8
  store i32 0, ptr %t9
  store i32 0, ptr %t10
  store i32 0, ptr %t11
  store i32 0, ptr %t12
  %t232 = load i32, ptr %t8
  %t233 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t232, ptr %t233, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t234 = load i32, ptr %t8
  %t235 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t234, ptr %t235, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t236 = load i32, ptr %t8
  %t237 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t236, ptr %t237, ptr null, ptr null, i32 0, i32 0)
  br label %bb21
bb21:
  %t238 = load i32, ptr %t8
  %t239 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t238, ptr %t239, ptr null, ptr null, i32 0, i32 0)
  br label %bb22
bb22:
  %t240 = load i32, ptr %t8
  %t241 = getelementptr [35 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t240, ptr %t241, ptr null, ptr null, i32 0, i32 0)
  br label %bb23
bb23:
  %t242 = load i32, ptr %t8
  %t243 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t242, ptr %t243, ptr null, ptr null, i32 0, i32 0)
  br label %bb24
bb24:
  %t244 = load i32, ptr %t8
  %t245 = getelementptr [51 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t244, ptr %t245, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t246 = load i32, ptr %t8
  %t247 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t246, ptr %t247, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t248 = load i32, ptr %t8
  %t249 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t248, ptr %t249, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t250 = load i32, ptr %t8
  %t251 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t250, ptr %t251, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t252 = load i32, ptr %t8
  %t253 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t252, ptr %t253, ptr null, ptr null, i32 0, i32 0)
  br label %bb29
bb29:
  %t254 = load i32, ptr %t8
  %t255 = getelementptr [54 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t254, ptr %t255, ptr null, ptr null, i32 0, i32 0)
  br label %bb30
bb30:
  %t256 = load i32, ptr %t8
  %t257 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t256, ptr %t257, ptr null, ptr null, i32 0, i32 0)
  br label %bb31
bb31:
  %t258 = load i32, ptr %t8
  %t259 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t258, ptr %t259, ptr null, ptr null, i32 0, i32 0)
  br label %bb32
bb32:
  store i32 7, ptr %t13
  store i32 103, ptr %t14
  store i32 04, ptr %t15
  %t260 = load i32, ptr %t13
  store i32 %t260, ptr %t16
  store i32 31, ptr %t17
  store i32 80, ptr %t18
  store i32 0000, ptr %t19
  store i32 32767, ptr %t20
  store float 1.234000015258789e1, ptr %t21
  store i32 12345, ptr %t22
  store float 9.998999834060669e-1, ptr %t23
  store i32 1, ptr %t24
  br label %do_prelude72
do_prelude72:
  store i32 1, ptr %t25
  %t261 = icmp sle i32 1, 31
  %t262 = icmp ne i32 1, 0
  br i1 %t262, label %do_trip_range75, label %do_trip_zero_step76
do_trip_zero_step76:
  %t263 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t263, i32 162, i32 7)
  %t264 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t264)
  call void @llvm.trap()
  unreachable
do_trip_range75:
  br i1 %t261, label %do_trip_calc73, label %do_trip_empty74
do_trip_calc73:
  %t265 = sub i32 31, 1
  %t266 = add i32 %t265, 1
  %t267 = sdiv i32 %t266, 1
  %t268 = sext i32 %t267 to i64
  br label %do_trip_done77
do_trip_empty74:
  br label %do_trip_done77
do_trip_done77:
  %t269 = phi i64 [ %t268, %do_trip_calc73 ], [ 0, %do_trip_empty74 ]
  br label %do_test78
do_test78:
  %t270 = phi i64 [ 0, %do_trip_done77 ], [ %t271, %do_inc79 ]
  %t272 = icmp slt i64 %t270, %t269
  br i1 %t272, label %bb45, label %bb53
bb45:
  %t273 = load i32, ptr %t25
  %t274 = icmp eq i32 %t273, 31
  br i1 %t274, label %if_then80, label %bb46
if_then80:
  store i32 9999, ptr %t19
  br label %bb46
bb46:
  %t275 = load i32, ptr %t24
  %t276 = sub i32 %t275, 1
  %t277 = icmp slt i32 %t276, 0
  br i1 %t277, label %L502, label %arith_if_zero81
arith_if_zero81:
  %t278 = icmp eq i32 %t276, 0
  br i1 %t278, label %L502, label %L503
L502:
  %t279 = load i32, ptr %t13
  %t280 = getelementptr [152 x i8], ptr @str10, i32 0, i32 0
  %t281 = call ptr @col6forge_formatted_write_stream_begin(i32 %t279, ptr %t280, i32 0)
  %t282 = sext i32 5 to i64
  %t283 = sext i32 5 to i64
  %t284 = mul i64 1, %t283
  %t285 = load i32, ptr %t14
  %t286 = load i32, ptr %t15
  %t287 = load i32, ptr %t16
  %t288 = load i32, ptr %t25
  %t289 = load i32, ptr %t17
  %t290 = load i32, ptr %t18
  %t291 = load i32, ptr %t19
  %t292 = load i32, ptr %t20
  %t293 = load float, ptr %t21
  %t294 = alloca i32
  store i32 %t285, ptr %t294
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t294, i32 105, i32 0)
  %t295 = alloca i32
  store i32 %t286, ptr %t295
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t295, i32 105, i32 0)
  %t296 = alloca i32
  store i32 %t287, ptr %t296
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t296, i32 105, i32 0)
  %t297 = alloca i32
  store i32 %t288, ptr %t297
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t297, i32 105, i32 0)
  %t298 = alloca i32
  store i32 %t289, ptr %t298
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t298, i32 105, i32 0)
  %t299 = alloca i32
  store i32 %t290, ptr %t299
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t299, i32 105, i32 0)
  %t300 = alloca i32
  store i32 %t291, ptr %t300
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t300, i32 105, i32 0)
  %t301 = alloca i32
  store i32 %t292, ptr %t301
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t301, i32 105, i32 0)
  %t302 = fpext float %t293 to double
  %t303 = alloca double
  store double %t302, ptr %t303
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t303, i32 68, i32 0)
  %t304 = alloca i64
  store i64 0, ptr %t304
  %t305 = mul i64 1, %t282
  br label %fmt_write_arr_head82
fmt_write_arr_head82:
  %t306 = load i64, ptr %t304
  %t307 = icmp slt i64 %t306, %t305
  br i1 %t307, label %fmt_write_arr_body83, label %fmt_write_arr_exit84
fmt_write_arr_body83:
  %t308 = getelementptr i8, ptr %t1, i64 %t306
  %t309 = icmp slt i64 1, -2147483648
  %t310 = icmp sgt i64 1, 2147483647
  %t311 = or i1 %t309, %t310
  br i1 %t311, label %i32_narrow_fail85, label %i32_narrow_ok86
i32_narrow_fail85:
  call void @llvm.trap()
  unreachable
i32_narrow_ok86:
  %t312 = trunc i64 1 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t308, i32 115, i32 %t312)
  %t313 = add i64 %t306, 1
  store i64 %t313, ptr %t304
  br label %fmt_write_arr_head82
fmt_write_arr_exit84:
  %t314 = sext i32 3 to i64
  %t315 = sext i32 3 to i64
  %t316 = mul i64 1, %t315
  %t317 = load i32, ptr %t22
  %t318 = load float, ptr %t23
  %t319 = alloca i32
  store i32 %t317, ptr %t319
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t319, i32 105, i32 0)
  %t320 = fpext float %t318 to double
  %t321 = alloca double
  store double %t320, ptr %t321
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t321, i32 68, i32 0)
  %t322 = alloca i64
  store i64 0, ptr %t322
  %t323 = mul i64 1, %t314
  br label %fmt_write_arr_head87
fmt_write_arr_head87:
  %t324 = load i64, ptr %t322
  %t325 = icmp slt i64 %t324, %t323
  br i1 %t325, label %fmt_write_arr_body88, label %fmt_write_arr_exit89
fmt_write_arr_body88:
  %t326 = mul i64 %t324, 1
  %t327 = add i64 0, %t326
  %t328 = mul i64 %t327, 2
  %t329 = getelementptr i8, ptr %t2, i64 %t328
  %t330 = icmp slt i64 2, -2147483648
  %t331 = icmp sgt i64 2, 2147483647
  %t332 = or i1 %t330, %t331
  br i1 %t332, label %i32_narrow_fail90, label %i32_narrow_ok91
i32_narrow_fail90:
  call void @llvm.trap()
  unreachable
i32_narrow_ok91:
  %t333 = trunc i64 2 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t281, ptr %t329, i32 115, i32 %t333)
  %t334 = add i64 %t324, 1
  store i64 %t334, ptr %t322
  br label %fmt_write_arr_head87
fmt_write_arr_exit89:
  %t335 = call i32 @col6forge_formatted_write_stream_finish(ptr %t281)
  br label %bb48
bb48:
  store i32 2, ptr %t24
  br label %L504
L503:
  %t336 = load i32, ptr %t13
  %t337 = getelementptr [152 x i8], ptr @str11, i32 0, i32 0
  %t338 = call ptr @col6forge_formatted_write_stream_begin(i32 %t336, ptr %t337, i32 0)
  %t339 = sext i32 5 to i64
  %t340 = sext i32 5 to i64
  %t341 = mul i64 1, %t340
  %t342 = load i32, ptr %t14
  %t343 = load i32, ptr %t15
  %t344 = load i32, ptr %t16
  %t345 = load i32, ptr %t25
  %t346 = load i32, ptr %t17
  %t347 = load i32, ptr %t18
  %t348 = load i32, ptr %t19
  %t349 = load i32, ptr %t20
  %t350 = load float, ptr %t21
  %t351 = alloca i32
  store i32 %t342, ptr %t351
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t351, i32 105, i32 0)
  %t352 = alloca i32
  store i32 %t343, ptr %t352
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t352, i32 105, i32 0)
  %t353 = alloca i32
  store i32 %t344, ptr %t353
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t353, i32 105, i32 0)
  %t354 = alloca i32
  store i32 %t345, ptr %t354
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t354, i32 105, i32 0)
  %t355 = alloca i32
  store i32 %t346, ptr %t355
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t355, i32 105, i32 0)
  %t356 = alloca i32
  store i32 %t347, ptr %t356
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t356, i32 105, i32 0)
  %t357 = alloca i32
  store i32 %t348, ptr %t357
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t357, i32 105, i32 0)
  %t358 = alloca i32
  store i32 %t349, ptr %t358
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t358, i32 105, i32 0)
  %t359 = fpext float %t350 to double
  %t360 = alloca double
  store double %t359, ptr %t360
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t360, i32 68, i32 0)
  %t361 = alloca i64
  store i64 0, ptr %t361
  %t362 = mul i64 1, %t339
  br label %fmt_write_arr_head92
fmt_write_arr_head92:
  %t363 = load i64, ptr %t361
  %t364 = icmp slt i64 %t363, %t362
  br i1 %t364, label %fmt_write_arr_body93, label %fmt_write_arr_exit94
fmt_write_arr_body93:
  %t365 = getelementptr i8, ptr %t1, i64 %t363
  %t366 = icmp slt i64 1, -2147483648
  %t367 = icmp sgt i64 1, 2147483647
  %t368 = or i1 %t366, %t367
  br i1 %t368, label %i32_narrow_fail95, label %i32_narrow_ok96
i32_narrow_fail95:
  call void @llvm.trap()
  unreachable
i32_narrow_ok96:
  %t369 = trunc i64 1 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t365, i32 115, i32 %t369)
  %t370 = add i64 %t363, 1
  store i64 %t370, ptr %t361
  br label %fmt_write_arr_head92
fmt_write_arr_exit94:
  %t371 = sext i32 3 to i64
  %t372 = sext i32 3 to i64
  %t373 = mul i64 1, %t372
  %t374 = load i32, ptr %t22
  %t375 = load float, ptr %t23
  %t376 = alloca i32
  store i32 %t374, ptr %t376
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t376, i32 105, i32 0)
  %t377 = fpext float %t375 to double
  %t378 = alloca double
  store double %t377, ptr %t378
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t378, i32 68, i32 0)
  %t379 = alloca i64
  store i64 0, ptr %t379
  %t380 = mul i64 1, %t371
  br label %fmt_write_arr_head97
fmt_write_arr_head97:
  %t381 = load i64, ptr %t379
  %t382 = icmp slt i64 %t381, %t380
  br i1 %t382, label %fmt_write_arr_body98, label %fmt_write_arr_exit99
fmt_write_arr_body98:
  %t383 = mul i64 %t381, 1
  %t384 = add i64 0, %t383
  %t385 = mul i64 %t384, 3
  %t386 = getelementptr i8, ptr %t3, i64 %t385
  %t387 = icmp slt i64 3, -2147483648
  %t388 = icmp sgt i64 3, 2147483647
  %t389 = or i1 %t387, %t388
  br i1 %t389, label %i32_narrow_fail100, label %i32_narrow_ok101
i32_narrow_fail100:
  call void @llvm.trap()
  unreachable
i32_narrow_ok101:
  %t390 = trunc i64 3 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t338, ptr %t386, i32 115, i32 %t390)
  %t391 = add i64 %t381, 1
  store i64 %t391, ptr %t379
  br label %fmt_write_arr_head97
fmt_write_arr_exit99:
  %t392 = call i32 @col6forge_formatted_write_stream_finish(ptr %t338)
  br label %bb51
bb51:
  store i32 1, ptr %t24
  br label %L504
L504:
  br label %do_inc79
do_inc79:
  %t393 = load i32, ptr %t25
  %t394 = add i32 %t393, 1
  store i32 %t394, ptr %t25
  %t271 = add i64 %t270, 1
  br label %do_test78
bb53:
  %t395 = load i32, ptr %t8
  %t396 = getelementptr [55 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t395, ptr %t396, ptr null, ptr null, i32 0, i32 0)
  br label %bb54
bb54:
  %t397 = load i32, ptr %t13
  %t398 = call i32 @col6forge_rewind(i32 %t397)
  br label %bb55
bb55:
  store i32 55, ptr %t26
  store i32 1, ptr %t24
  br label %do_prelude102
do_prelude102:
  store i32 1, ptr %t25
  %t399 = icmp sle i32 1, 31
  %t400 = icmp ne i32 1, 0
  br i1 %t400, label %do_trip_range105, label %do_trip_zero_step106
do_trip_zero_step106:
  %t401 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t401, i32 191, i32 7)
  %t402 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t402)
  call void @llvm.trap()
  unreachable
do_trip_range105:
  br i1 %t399, label %do_trip_calc103, label %do_trip_empty104
do_trip_calc103:
  %t403 = sub i32 31, 1
  %t404 = add i32 %t403, 1
  %t405 = sdiv i32 %t404, 1
  %t406 = sext i32 %t405 to i64
  br label %do_trip_done107
do_trip_empty104:
  br label %do_trip_done107
do_trip_done107:
  %t407 = phi i64 [ %t406, %do_trip_calc103 ], [ 0, %do_trip_empty104 ]
  br label %do_test108
do_test108:
  %t408 = phi i64 [ 0, %do_trip_done107 ], [ %t409, %do_inc109 ]
  %t410 = icmp slt i64 %t408, %t407
  br i1 %t410, label %bb58, label %bb83
bb58:
  store i32 0, ptr %t27
  %t411 = load i32, ptr %t24
  %t412 = sub i32 %t411, 1
  %t413 = icmp slt i32 %t412, 0
  br i1 %t413, label %L552, label %arith_if_zero110
arith_if_zero110:
  %t414 = icmp eq i32 %t412, 0
  br i1 %t414, label %L552, label %L553
L552:
  %t415 = load i32, ptr %t13
  %t416 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t416, i32 196, i32 7)
  %t417 = getelementptr [80 x i8], ptr @str13, i32 0, i32 0
  %t418 = alloca ptr, i32 7
  %t419 = getelementptr ptr, ptr %t418, i32 0
  store ptr %t28, ptr %t419
  %t420 = getelementptr ptr, ptr %t418, i32 1
  store ptr %t29, ptr %t420
  %t421 = getelementptr ptr, ptr %t418, i32 2
  store ptr %t30, ptr %t421
  %t422 = getelementptr ptr, ptr %t418, i32 3
  store ptr %t5, ptr %t422
  %t423 = getelementptr ptr, ptr %t418, i32 4
  store ptr %t31, ptr %t423
  %t424 = getelementptr ptr, ptr %t418, i32 5
  store ptr %t32, ptr %t424
  %t425 = getelementptr ptr, ptr %t418, i32 6
  store ptr %t6, ptr %t425
  %t426 = getelementptr [8 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t415, ptr %t417, ptr %t418, ptr %t426, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb61
bb61:
  store i32 2, ptr %t24
  br label %L554
L553:
  %t427 = load i32, ptr %t13
  %t428 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t428, i32 199, i32 7)
  %t429 = getelementptr [75 x i8], ptr @str15, i32 0, i32 0
  %t430 = alloca ptr, i32 7
  %t431 = getelementptr ptr, ptr %t430, i32 0
  store ptr %t28, ptr %t431
  %t432 = getelementptr ptr, ptr %t430, i32 1
  store ptr %t29, ptr %t432
  %t433 = getelementptr ptr, ptr %t430, i32 2
  store ptr %t30, ptr %t433
  %t434 = getelementptr ptr, ptr %t430, i32 3
  store ptr %t5, ptr %t434
  %t435 = getelementptr ptr, ptr %t430, i32 4
  store ptr %t31, ptr %t435
  %t436 = getelementptr ptr, ptr %t430, i32 5
  store ptr %t32, ptr %t436
  %t437 = getelementptr ptr, ptr %t430, i32 6
  store ptr %t6, ptr %t437
  %t438 = getelementptr [8 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t427, ptr %t429, ptr %t430, ptr %t438, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb64
bb64:
  store i32 1, ptr %t24
  br label %L554
L554:
  br label %bb66
bb66:
  %t439 = load i32, ptr %t28
  %t440 = load i32, ptr %t25
  %t441 = icmp eq i32 %t439, %t440
  br i1 %t441, label %if_then111, label %bb67
if_then111:
  %t442 = load i32, ptr %t27
  %t443 = add i32 %t442, 1
  store i32 %t443, ptr %t27
  br label %bb67
bb67:
  %t444 = load i32, ptr %t30
  %t445 = load i32, ptr %t20
  %t446 = icmp eq i32 %t444, %t445
  br i1 %t446, label %if_then112, label %bb68
if_then112:
  %t447 = load i32, ptr %t27
  %t448 = add i32 %t447, 1
  store i32 %t448, ptr %t27
  br label %bb68
bb68:
  %t449 = sext i32 1 to i64
  %t450 = sub i64 %t449, 1
  %t451 = mul i64 %t450, 1
  %t452 = add i64 0, %t451
  %t453 = getelementptr i8, ptr %t1, i64 %t452
  %t454 = call i32 @col6forge_char_compare(ptr %t5, i32 1, ptr %t453, i32 1)
  %t455 = icmp eq i32 %t454, 0
  br i1 %t455, label %if_then113, label %bb69
if_then113:
  %t456 = load i32, ptr %t27
  %t457 = add i32 %t456, 1
  store i32 %t457, ptr %t27
  br label %bb69
bb69:
  %t458 = load i32, ptr %t31
  %t459 = load i32, ptr %t22
  %t460 = icmp eq i32 %t458, %t459
  br i1 %t460, label %if_then114, label %bb70
if_then114:
  %t461 = load i32, ptr %t27
  %t462 = add i32 %t461, 1
  store i32 %t462, ptr %t27
  br label %bb70
bb70:
  %t463 = load float, ptr %t32
  %t464 = fcmp oge float %t463, 9.998499751091003e-1
  %t465 = load float, ptr %t32
  %t466 = fcmp ole float %t465, 9.999499917030334e-1
  %t467 = or i1 %t464, %t466
  br i1 %t467, label %if_then115, label %bb71
if_then115:
  %t468 = load i32, ptr %t27
  %t469 = add i32 %t468, 1
  store i32 %t469, ptr %t27
  br label %bb71
bb71:
  %t470 = sext i32 3 to i64
  %t471 = sub i64 %t470, 1
  %t472 = mul i64 %t471, 1
  %t473 = add i64 0, %t472
  %t474 = mul i64 %t473, 2
  %t475 = getelementptr i8, ptr %t2, i64 %t474
  %t476 = call i32 @col6forge_char_compare(ptr %t6, i32 1, ptr %t475, i32 2)
  %t477 = icmp eq i32 %t476, 0
  br i1 %t477, label %if_then116, label %bb72
if_then116:
  %t478 = load i32, ptr %t27
  %t479 = add i32 %t478, 1
  store i32 %t479, ptr %t27
  br label %bb72
bb72:
  %t480 = load i32, ptr %t27
  %t481 = sub i32 %t480, 6
  %t482 = icmp slt i32 %t481, 0
  br i1 %t482, label %L20550, label %arith_if_zero117
arith_if_zero117:
  %t483 = icmp eq i32 %t481, 0
  br i1 %t483, label %L10550, label %L20550
L10550:
  %t484 = load i32, ptr %t9
  %t485 = add i32 %t484, 1
  store i32 %t485, ptr %t9
  br label %bb74
bb74:
  %t486 = load i32, ptr %t8
  %t487 = load i32, ptr %t26
  %t488 = getelementptr [21 x i8], ptr @str16, i32 0, i32 0
  %t489 = alloca i32, i32 1
  %t490 = getelementptr i32, ptr %t489, i32 0
  store i32 %t487, ptr %t490
  %t491 = alloca ptr, i32 1
  %t492 = getelementptr ptr, ptr %t491, i32 0
  store ptr %t490, ptr %t492
  %t493 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t486, ptr %t488, ptr %t491, ptr %t493, i32 1, i32 0)
  br label %bb75
bb75:
  br label %L555
L20550:
  %t494 = load i32, ptr %t10
  %t495 = add i32 %t494, 1
  store i32 %t495, ptr %t10
  br label %bb77
bb77:
  %t496 = load i32, ptr %t27
  store i32 %t496, ptr %t33
  store i32 6, ptr %t34
  %t497 = load i32, ptr %t8
  %t498 = load i32, ptr %t26
  %t499 = load i32, ptr %t33
  %t500 = load i32, ptr %t34
  %t501 = getelementptr [46 x i8], ptr @str18, i32 0, i32 0
  %t502 = alloca i32, i32 3
  %t503 = getelementptr i32, ptr %t502, i32 0
  store i32 %t498, ptr %t503
  %t504 = getelementptr i32, ptr %t502, i32 1
  store i32 %t499, ptr %t504
  %t505 = getelementptr i32, ptr %t502, i32 2
  store i32 %t500, ptr %t505
  %t506 = alloca ptr, i32 3
  %t507 = getelementptr ptr, ptr %t506, i32 0
  store ptr %t503, ptr %t507
  %t508 = getelementptr ptr, ptr %t506, i32 1
  store ptr %t504, ptr %t508
  %t509 = getelementptr ptr, ptr %t506, i32 2
  store ptr %t505, ptr %t509
  %t510 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t497, ptr %t501, ptr %t506, ptr %t510, i32 3, i32 0)
  br label %L555
L555:
  br label %bb81
bb81:
  %t511 = load i32, ptr %t26
  %t512 = add i32 %t511, 1
  store i32 %t512, ptr %t26
  br label %L556
L556:
  br label %do_inc109
do_inc109:
  %t513 = load i32, ptr %t25
  %t514 = add i32 %t513, 1
  store i32 %t514, ptr %t25
  %t409 = add i64 %t408, 1
  br label %do_test108
bb83:
  %t515 = load i32, ptr %t12
  %t516 = icmp slt i32 %t515, 0
  br i1 %t516, label %L30550, label %arith_if_zero118
arith_if_zero118:
  %t517 = icmp eq i32 %t515, 0
  br i1 %t517, label %L861, label %L30550
L30550:
  %t518 = load i32, ptr %t11
  %t519 = add i32 %t518, 1
  store i32 %t519, ptr %t11
  br label %bb85
bb85:
  %t520 = load i32, ptr %t8
  %t521 = load i32, ptr %t26
  %t522 = getelementptr [24 x i8], ptr @str20, i32 0, i32 0
  %t523 = alloca i32, i32 1
  %t524 = getelementptr i32, ptr %t523, i32 0
  store i32 %t521, ptr %t524
  %t525 = alloca ptr, i32 1
  %t526 = getelementptr ptr, ptr %t525, i32 0
  store ptr %t524, ptr %t526
  %t527 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t520, ptr %t522, ptr %t525, ptr %t527, i32 1, i32 0)
  br label %L861
L861:
  br label %bb87
bb87:
  store i32 86, ptr %t26
  %t528 = load i32, ptr %t12
  %t529 = icmp slt i32 %t528, 0
  br i1 %t529, label %L30860, label %arith_if_zero119
arith_if_zero119:
  %t530 = icmp eq i32 %t528, 0
  br i1 %t530, label %L860, label %L30860
L860:
  br label %bb90
bb90:
  %t531 = load i32, ptr %t29
  store i32 %t531, ptr %t33
  br label %L40860
L30860:
  %t532 = load i32, ptr %t11
  %t533 = add i32 %t532, 1
  store i32 %t533, ptr %t11
  br label %bb93
bb93:
  %t534 = load i32, ptr %t8
  %t535 = load i32, ptr %t26
  %t536 = getelementptr [24 x i8], ptr @str20, i32 0, i32 0
  %t537 = alloca i32, i32 1
  %t538 = getelementptr i32, ptr %t537, i32 0
  store i32 %t535, ptr %t538
  %t539 = alloca ptr, i32 1
  %t540 = getelementptr ptr, ptr %t539, i32 0
  store ptr %t538, ptr %t540
  %t541 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t534, ptr %t536, ptr %t539, ptr %t541, i32 1, i32 0)
  br label %bb94
bb94:
  %t542 = load i32, ptr %t12
  %t543 = icmp slt i32 %t542, 0
  br i1 %t543, label %L40860, label %arith_if_zero120
arith_if_zero120:
  %t544 = icmp eq i32 %t542, 0
  br i1 %t544, label %L871, label %L40860
L40860:
  %t545 = load i32, ptr %t33
  %t546 = sub i32 %t545, 9999
  %t547 = icmp slt i32 %t546, 0
  br i1 %t547, label %L20860, label %arith_if_zero121
arith_if_zero121:
  %t548 = icmp eq i32 %t546, 0
  br i1 %t548, label %L10860, label %L20860
L10860:
  %t549 = load i32, ptr %t9
  %t550 = add i32 %t549, 1
  store i32 %t550, ptr %t9
  br label %bb97
bb97:
  %t551 = load i32, ptr %t8
  %t552 = load i32, ptr %t26
  %t553 = getelementptr [21 x i8], ptr @str16, i32 0, i32 0
  %t554 = alloca i32, i32 1
  %t555 = getelementptr i32, ptr %t554, i32 0
  store i32 %t552, ptr %t555
  %t556 = alloca ptr, i32 1
  %t557 = getelementptr ptr, ptr %t556, i32 0
  store ptr %t555, ptr %t557
  %t558 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t551, ptr %t553, ptr %t556, ptr %t558, i32 1, i32 0)
  br label %bb98
bb98:
  br label %L871
L20860:
  %t559 = load i32, ptr %t10
  %t560 = add i32 %t559, 1
  store i32 %t560, ptr %t10
  br label %bb100
bb100:
  store i32 9999, ptr %t34
  %t561 = load i32, ptr %t8
  %t562 = load i32, ptr %t26
  %t563 = load i32, ptr %t33
  %t564 = load i32, ptr %t34
  %t565 = getelementptr [46 x i8], ptr @str18, i32 0, i32 0
  %t566 = alloca i32, i32 3
  %t567 = getelementptr i32, ptr %t566, i32 0
  store i32 %t562, ptr %t567
  %t568 = getelementptr i32, ptr %t566, i32 1
  store i32 %t563, ptr %t568
  %t569 = getelementptr i32, ptr %t566, i32 2
  store i32 %t564, ptr %t569
  %t570 = alloca ptr, i32 3
  %t571 = getelementptr ptr, ptr %t570, i32 0
  store ptr %t567, ptr %t571
  %t572 = getelementptr ptr, ptr %t570, i32 1
  store ptr %t568, ptr %t572
  %t573 = getelementptr ptr, ptr %t570, i32 2
  store ptr %t569, ptr %t573
  %t574 = getelementptr [4 x i8], ptr @str19, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t561, ptr %t565, ptr %t570, ptr %t574, i32 3, i32 0)
  br label %L871
L871:
  br label %L99999
L99999:
  br label %bb104
bb104:
  %t575 = load i32, ptr %t8
  %t576 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t575, ptr %t576, ptr null, ptr null, i32 0, i32 0)
  br label %bb105
bb105:
  %t577 = load i32, ptr %t8
  %t578 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t577, ptr %t578, ptr null, ptr null, i32 0, i32 0)
  br label %bb106
bb106:
  %t579 = load i32, ptr %t8
  %t580 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t579, ptr %t580, ptr null, ptr null, i32 0, i32 0)
  br label %bb107
bb107:
  %t581 = load i32, ptr %t8
  %t582 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t581, ptr %t582, ptr null, ptr null, i32 0, i32 0)
  br label %bb108
bb108:
  %t583 = load i32, ptr %t8
  %t584 = getelementptr [43 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t583, ptr %t584, ptr null, ptr null, i32 0, i32 0)
  br label %bb109
bb109:
  %t585 = load i32, ptr %t8
  %t586 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t585, ptr %t586, ptr null, ptr null, i32 0, i32 0)
  br label %bb110
bb110:
  %t587 = load i32, ptr %t8
  %t588 = load i32, ptr %t10
  %t589 = getelementptr [40 x i8], ptr @str22, i32 0, i32 0
  %t590 = alloca i32, i32 1
  %t591 = getelementptr i32, ptr %t590, i32 0
  store i32 %t588, ptr %t591
  %t592 = alloca ptr, i32 1
  %t593 = getelementptr ptr, ptr %t592, i32 0
  store ptr %t591, ptr %t593
  %t594 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t587, ptr %t589, ptr %t592, ptr %t594, i32 1, i32 0)
  br label %bb111
bb111:
  %t595 = load i32, ptr %t8
  %t596 = load i32, ptr %t9
  %t597 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t598 = alloca i32, i32 1
  %t599 = getelementptr i32, ptr %t598, i32 0
  store i32 %t596, ptr %t599
  %t600 = alloca ptr, i32 1
  %t601 = getelementptr ptr, ptr %t600, i32 0
  store ptr %t599, ptr %t601
  %t602 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t595, ptr %t597, ptr %t600, ptr %t602, i32 1, i32 0)
  br label %bb112
bb112:
  %t603 = load i32, ptr %t8
  %t604 = load i32, ptr %t11
  %t605 = getelementptr [35 x i8], ptr @str24, i32 0, i32 0
  %t606 = alloca i32, i32 1
  %t607 = getelementptr i32, ptr %t606, i32 0
  store i32 %t604, ptr %t607
  %t608 = alloca ptr, i32 1
  %t609 = getelementptr ptr, ptr %t608, i32 0
  store ptr %t607, ptr %t609
  %t610 = getelementptr [2 x i8], ptr @str17, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t603, ptr %t605, ptr %t608, ptr %t610, i32 1, i32 0)
  br label %bb113
bb113:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
L90000:
  br label %L90002
L90002:
  br label %L90001
L90001:
  br label %L90003
L90003:
  br label %L90004
L90004:
  br label %L90005
L90005:
  br label %L90006
L90006:
  br label %L90011
L90011:
  br label %L90008
L90008:
  br label %L90009
L90009:
  br label %L90010
L90010:
  br label %L80001
L80001:
  br label %L80002
L80002:
  br label %L80003
L80003:
  br label %L80004
L80004:
  br label %L80005
L80005:
  br label %L90007
L90007:
  br label %exit
exit:
  ret void
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str2 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str3 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@str4 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@str5 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@str6 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@str7 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@str8 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM103.f\00", align 1
@str9 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str10 = private unnamed_addr constant [152 x i8] c"\03%I3,0,0;%I2,0,0;%I2,0,0;%I3,0,0;%I3,0,0;%I3,0,0;%I4,0,0;     %I5,0,0;     %F5,2,0;     %S1;%S1;%S1;%S1;%S1;     %I5,0,0;     %F5,4,0;     %S2;%S2;%S1;\00", align 1
@str11 = private unnamed_addr constant [152 x i8] c"\03%I3,0,0;%I2,0,0;%I2,0,0;%I3,0,0;%I3,0,0;%I3,0,0;%I4,0,0;%I5,0,0;     %F5,2,0;     %S1;%S1;%S1;%S1;%S1;     %I5,0,0;     %F5,4,0;     %S1;%S2;%S2;     \00", align 1
@str12 = private unnamed_addr constant [55 x i8] c"          FILE I09 CREATED WITH 31 SEQUENTIAL RECORDS\0A\00", align 1
@str13 = private unnamed_addr constant [80 x i8] c"       %3d      %4d     %5d               %1c         %5d     %5.4f         %1c\00", align 1
@str14 = private unnamed_addr constant [8 x i8] c"dddcdfc\00", align 1
@str15 = private unnamed_addr constant [75 x i8] c"       %3d      %4d%5d               %1c         %5d     %5.4f         %1c\00", align 1
@str16 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str17 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str18 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str19 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str20 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@str21 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM103\0A\00", align 1
@str22 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@str23 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@str24 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm103_()
  ret i32 0
}
declare i32 @col6forge_formatted_read_core(i32, ptr, ptr, ptr, i32, i32)
declare void @llvm.trap()
declare i32 @col6forge_rewind(i32)
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare i32 @col6forge_formatted_write_stream_next(ptr, ptr, i32, i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare void @exit(i32)
declare ptr @col6forge_formatted_write_stream_begin(i32, ptr, i32)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare void @col6forge_clear_runtime_source_context()
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare i32 @col6forge_formatted_write_stream_finish(ptr)
