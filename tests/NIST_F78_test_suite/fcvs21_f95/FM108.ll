; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM108.f"
@fmt_fm108_77701 = private unnamed_addr constant [242 x i8] c"%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm108_77702 = private unnamed_addr constant [69 x i8] c"          PREMATURE EOF ONLY %3d RECORDS LUN %2d OUT OF %3d RECORDS\0A\00", align 1
@fmt_fm108_77703 = private unnamed_addr constant [45 x i8] c"          FILE ON LUN %2d OK... %3d RECORDS\0A\00", align 1
@fmt_fm108_77704 = private unnamed_addr constant [58 x i8] c"          FILE ON LUN %2d NO EOF.. MORE THAN %3d RECORDS\0A\00", align 1
@fmt_fm108_77705 = private unnamed_addr constant [243 x i8] c" %1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s%1s\0A\00", align 1
@fmt_fm108_77706 = private unnamed_addr constant [55 x i8] c"          FILE I08 CREATED WITH 31 SEQUENTIAL RECORDS\0A\00", align 1
@fmt_fm108_77751 = private unnamed_addr constant [89 x i8] c"%3d%2d%2d%3d%3d%3d%4d    %6d    %6.2f     %1s%1s%1s%1s%1s    %6d    %6.4f     %2s%2s%1s\0A\00", align 1
@fmt_fm108_77752 = private unnamed_addr constant [84 x i8] c"%3d%2d%2d%3d%3d%3d%4d%6d    %6.2f    %1s%1s%1s%1s%1s     %6d    %6.4f    %1s%2s%2s\0A\00", align 1
@fmt_fm108_77753 = private unnamed_addr constant [78 x i8] c"       %3d      %4d    %6d               %1s        %6d    %6.4f         %1s\0A\00", align 1
@fmt_fm108_77754 = private unnamed_addr constant [72 x i8] c"       %3d      %4d%6d              %1s         %6d    %6.4f       %2s\0A\00", align 1
@fmt_fm108_90000 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm108_90002 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm108_90001 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm108_90003 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm108_90004 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm108_90005 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm108_90006 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm108_90011 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm108_90008 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@fmt_fm108_90009 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@fmt_fm108_90010 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
@fmt_fm108_80001 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm108_80002 = private unnamed_addr constant [21 x i8] c"     %5d       FAIL\0A\00", align 1
@fmt_fm108_80003 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@fmt_fm108_80004 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm108_80005 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm108_90007 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM108\0A\00", align 1
define void @fm108_() {
entry:
  %t0 = alloca i8, i32 136
  %t1 = alloca i8, i32 5
  %t2 = alloca i8, i32 6
  %t3 = alloca i8, i32 9
  %t4 = alloca i8
  %t5 = alloca i8
  %t6 = alloca i8, i32 2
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
  %t35 = alloca i32
  br label %bb0
bb0:
  %t36 = alloca i8
  %t37 = getelementptr i8, ptr %t36, i32 0
  store i8 57, ptr %t37
  %t38 = alloca i32
  store i32 0, ptr %t38
  br label %str_loop_cond0
str_loop_cond0:
  %t39 = load i32, ptr %t38
  %t40 = icmp slt i32 %t39, 1
  br i1 %t40, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t41 = icmp slt i32 %t39, 1
  br i1 %t41, label %str_copy2, label %str_pad3
str_copy2:
  %t42 = getelementptr i8, ptr %t36, i32 %t39
  %t43 = load i8, ptr %t42
  %t44 = getelementptr i8, ptr %t4, i32 %t39
  store i8 %t43, ptr %t44
  br label %str_loop_inc4
str_pad3:
  %t45 = getelementptr i8, ptr %t4, i32 %t39
  store i8 32, ptr %t45
  br label %str_loop_inc4
str_loop_inc4:
  %t46 = add i32 %t39, 1
  store i32 %t46, ptr %t38
  br label %str_loop_cond0
str_loop_end5:
  %t47 = sext i32 1 to i64
  %t48 = sub i64 %t47, 1
  %t49 = mul i64 %t48, 1
  %t50 = add i64 0, %t49
  %t51 = getelementptr i8, ptr %t1, i64 %t50
  %t52 = alloca i8
  %t53 = getelementptr i8, ptr %t52, i32 0
  store i8 45, ptr %t53
  %t54 = alloca i32
  store i32 0, ptr %t54
  br label %str_loop_cond6
str_loop_cond6:
  %t55 = load i32, ptr %t54
  %t56 = icmp slt i32 %t55, 1
  br i1 %t56, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t57 = icmp slt i32 %t55, 1
  br i1 %t57, label %str_copy8, label %str_pad9
str_copy8:
  %t58 = getelementptr i8, ptr %t52, i32 %t55
  %t59 = load i8, ptr %t58
  %t60 = getelementptr i8, ptr %t51, i32 %t55
  store i8 %t59, ptr %t60
  br label %str_loop_inc10
str_pad9:
  %t61 = getelementptr i8, ptr %t51, i32 %t55
  store i8 32, ptr %t61
  br label %str_loop_inc10
str_loop_inc10:
  %t62 = add i32 %t55, 1
  store i32 %t62, ptr %t54
  br label %str_loop_cond6
str_loop_end11:
  %t63 = sext i32 2 to i64
  %t64 = sub i64 %t63, 1
  %t65 = mul i64 %t64, 1
  %t66 = add i64 0, %t65
  %t67 = getelementptr i8, ptr %t1, i64 %t66
  %t68 = alloca i8
  %t69 = getelementptr i8, ptr %t68, i32 0
  store i8 87, ptr %t69
  %t70 = alloca i32
  store i32 0, ptr %t70
  br label %str_loop_cond12
str_loop_cond12:
  %t71 = load i32, ptr %t70
  %t72 = icmp slt i32 %t71, 1
  br i1 %t72, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t73 = icmp slt i32 %t71, 1
  br i1 %t73, label %str_copy14, label %str_pad15
str_copy14:
  %t74 = getelementptr i8, ptr %t68, i32 %t71
  %t75 = load i8, ptr %t74
  %t76 = getelementptr i8, ptr %t67, i32 %t71
  store i8 %t75, ptr %t76
  br label %str_loop_inc16
str_pad15:
  %t77 = getelementptr i8, ptr %t67, i32 %t71
  store i8 32, ptr %t77
  br label %str_loop_inc16
str_loop_inc16:
  %t78 = add i32 %t71, 1
  store i32 %t78, ptr %t70
  br label %str_loop_cond12
str_loop_end17:
  %t79 = sext i32 3 to i64
  %t80 = sub i64 %t79, 1
  %t81 = mul i64 %t80, 1
  %t82 = add i64 0, %t81
  %t83 = getelementptr i8, ptr %t1, i64 %t82
  %t84 = alloca i8
  %t85 = getelementptr i8, ptr %t84, i32 0
  store i8 72, ptr %t85
  %t86 = alloca i32
  store i32 0, ptr %t86
  br label %str_loop_cond18
str_loop_cond18:
  %t87 = load i32, ptr %t86
  %t88 = icmp slt i32 %t87, 1
  br i1 %t88, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t89 = icmp slt i32 %t87, 1
  br i1 %t89, label %str_copy20, label %str_pad21
str_copy20:
  %t90 = getelementptr i8, ptr %t84, i32 %t87
  %t91 = load i8, ptr %t90
  %t92 = getelementptr i8, ptr %t83, i32 %t87
  store i8 %t91, ptr %t92
  br label %str_loop_inc22
str_pad21:
  %t93 = getelementptr i8, ptr %t83, i32 %t87
  store i8 32, ptr %t93
  br label %str_loop_inc22
str_loop_inc22:
  %t94 = add i32 %t87, 1
  store i32 %t94, ptr %t86
  br label %str_loop_cond18
str_loop_end23:
  %t95 = sext i32 4 to i64
  %t96 = sub i64 %t95, 1
  %t97 = mul i64 %t96, 1
  %t98 = add i64 0, %t97
  %t99 = getelementptr i8, ptr %t1, i64 %t98
  %t100 = alloca i8
  %t101 = getelementptr i8, ptr %t100, i32 0
  store i8 69, ptr %t101
  %t102 = alloca i32
  store i32 0, ptr %t102
  br label %str_loop_cond24
str_loop_cond24:
  %t103 = load i32, ptr %t102
  %t104 = icmp slt i32 %t103, 1
  br i1 %t104, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t105 = icmp slt i32 %t103, 1
  br i1 %t105, label %str_copy26, label %str_pad27
str_copy26:
  %t106 = getelementptr i8, ptr %t100, i32 %t103
  %t107 = load i8, ptr %t106
  %t108 = getelementptr i8, ptr %t99, i32 %t103
  store i8 %t107, ptr %t108
  br label %str_loop_inc28
str_pad27:
  %t109 = getelementptr i8, ptr %t99, i32 %t103
  store i8 32, ptr %t109
  br label %str_loop_inc28
str_loop_inc28:
  %t110 = add i32 %t103, 1
  store i32 %t110, ptr %t102
  br label %str_loop_cond24
str_loop_end29:
  %t111 = sext i32 5 to i64
  %t112 = sub i64 %t111, 1
  %t113 = mul i64 %t112, 1
  %t114 = add i64 0, %t113
  %t115 = getelementptr i8, ptr %t1, i64 %t114
  %t116 = alloca i8
  %t117 = getelementptr i8, ptr %t116, i32 0
  store i8 69, ptr %t117
  %t118 = alloca i32
  store i32 0, ptr %t118
  br label %str_loop_cond30
str_loop_cond30:
  %t119 = load i32, ptr %t118
  %t120 = icmp slt i32 %t119, 1
  br i1 %t120, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t121 = icmp slt i32 %t119, 1
  br i1 %t121, label %str_copy32, label %str_pad33
str_copy32:
  %t122 = getelementptr i8, ptr %t116, i32 %t119
  %t123 = load i8, ptr %t122
  %t124 = getelementptr i8, ptr %t115, i32 %t119
  store i8 %t123, ptr %t124
  br label %str_loop_inc34
str_pad33:
  %t125 = getelementptr i8, ptr %t115, i32 %t119
  store i8 32, ptr %t125
  br label %str_loop_inc34
str_loop_inc34:
  %t126 = add i32 %t119, 1
  store i32 %t126, ptr %t118
  br label %str_loop_cond30
str_loop_end35:
  %t127 = sext i32 1 to i64
  %t128 = sub i64 %t127, 1
  %t129 = mul i64 %t128, 1
  %t130 = add i64 0, %t129
  %t131 = mul i64 %t130, 2
  %t132 = getelementptr i8, ptr %t2, i64 %t131
  %t133 = alloca i8, i32 2
  %t134 = getelementptr i8, ptr %t133, i32 0
  store i8 45, ptr %t134
  %t135 = getelementptr i8, ptr %t133, i32 1
  store i8 72, ptr %t135
  %t136 = alloca i32
  store i32 0, ptr %t136
  br label %str_loop_cond36
str_loop_cond36:
  %t137 = load i32, ptr %t136
  %t138 = icmp slt i32 %t137, 2
  br i1 %t138, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t139 = icmp slt i32 %t137, 2
  br i1 %t139, label %str_copy38, label %str_pad39
str_copy38:
  %t140 = getelementptr i8, ptr %t133, i32 %t137
  %t141 = load i8, ptr %t140
  %t142 = getelementptr i8, ptr %t132, i32 %t137
  store i8 %t141, ptr %t142
  br label %str_loop_inc40
str_pad39:
  %t143 = getelementptr i8, ptr %t132, i32 %t137
  store i8 32, ptr %t143
  br label %str_loop_inc40
str_loop_inc40:
  %t144 = add i32 %t137, 1
  store i32 %t144, ptr %t136
  br label %str_loop_cond36
str_loop_end41:
  %t145 = sext i32 2 to i64
  %t146 = sub i64 %t145, 1
  %t147 = mul i64 %t146, 1
  %t148 = add i64 0, %t147
  %t149 = mul i64 %t148, 2
  %t150 = getelementptr i8, ptr %t2, i64 %t149
  %t151 = alloca i8, i32 2
  %t152 = getelementptr i8, ptr %t151, i32 0
  store i8 69, ptr %t152
  %t153 = getelementptr i8, ptr %t151, i32 1
  store i8 76, ptr %t153
  %t154 = alloca i32
  store i32 0, ptr %t154
  br label %str_loop_cond42
str_loop_cond42:
  %t155 = load i32, ptr %t154
  %t156 = icmp slt i32 %t155, 2
  br i1 %t156, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t157 = icmp slt i32 %t155, 2
  br i1 %t157, label %str_copy44, label %str_pad45
str_copy44:
  %t158 = getelementptr i8, ptr %t151, i32 %t155
  %t159 = load i8, ptr %t158
  %t160 = getelementptr i8, ptr %t150, i32 %t155
  store i8 %t159, ptr %t160
  br label %str_loop_inc46
str_pad45:
  %t161 = getelementptr i8, ptr %t150, i32 %t155
  store i8 32, ptr %t161
  br label %str_loop_inc46
str_loop_inc46:
  %t162 = add i32 %t155, 1
  store i32 %t162, ptr %t154
  br label %str_loop_cond42
str_loop_end47:
  %t163 = sext i32 3 to i64
  %t164 = sub i64 %t163, 1
  %t165 = mul i64 %t164, 1
  %t166 = add i64 0, %t165
  %t167 = mul i64 %t166, 2
  %t168 = getelementptr i8, ptr %t2, i64 %t167
  %t169 = alloca i8
  %t170 = getelementptr i8, ptr %t169, i32 0
  store i8 76, ptr %t170
  %t171 = alloca i32
  store i32 0, ptr %t171
  br label %str_loop_cond48
str_loop_cond48:
  %t172 = load i32, ptr %t171
  %t173 = icmp slt i32 %t172, 2
  br i1 %t173, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t174 = icmp slt i32 %t172, 1
  br i1 %t174, label %str_copy50, label %str_pad51
str_copy50:
  %t175 = getelementptr i8, ptr %t169, i32 %t172
  %t176 = load i8, ptr %t175
  %t177 = getelementptr i8, ptr %t168, i32 %t172
  store i8 %t176, ptr %t177
  br label %str_loop_inc52
str_pad51:
  %t178 = getelementptr i8, ptr %t168, i32 %t172
  store i8 32, ptr %t178
  br label %str_loop_inc52
str_loop_inc52:
  %t179 = add i32 %t172, 1
  store i32 %t179, ptr %t171
  br label %str_loop_cond48
str_loop_end53:
  %t180 = sext i32 1 to i64
  %t181 = sub i64 %t180, 1
  %t182 = mul i64 %t181, 1
  %t183 = add i64 0, %t182
  %t184 = mul i64 %t183, 3
  %t185 = getelementptr i8, ptr %t3, i64 %t184
  %t186 = alloca i8
  %t187 = getelementptr i8, ptr %t186, i32 0
  store i8 45, ptr %t187
  %t188 = alloca i32
  store i32 0, ptr %t188
  br label %str_loop_cond54
str_loop_cond54:
  %t189 = load i32, ptr %t188
  %t190 = icmp slt i32 %t189, 3
  br i1 %t190, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t191 = icmp slt i32 %t189, 1
  br i1 %t191, label %str_copy56, label %str_pad57
str_copy56:
  %t192 = getelementptr i8, ptr %t186, i32 %t189
  %t193 = load i8, ptr %t192
  %t194 = getelementptr i8, ptr %t185, i32 %t189
  store i8 %t193, ptr %t194
  br label %str_loop_inc58
str_pad57:
  %t195 = getelementptr i8, ptr %t185, i32 %t189
  store i8 32, ptr %t195
  br label %str_loop_inc58
str_loop_inc58:
  %t196 = add i32 %t189, 1
  store i32 %t196, ptr %t188
  br label %str_loop_cond54
str_loop_end59:
  %t197 = sext i32 2 to i64
  %t198 = sub i64 %t197, 1
  %t199 = mul i64 %t198, 1
  %t200 = add i64 0, %t199
  %t201 = mul i64 %t200, 3
  %t202 = getelementptr i8, ptr %t3, i64 %t201
  %t203 = alloca i8, i32 2
  %t204 = getelementptr i8, ptr %t203, i32 0
  store i8 72, ptr %t204
  %t205 = getelementptr i8, ptr %t203, i32 1
  store i8 69, ptr %t205
  %t206 = alloca i32
  store i32 0, ptr %t206
  br label %str_loop_cond60
str_loop_cond60:
  %t207 = load i32, ptr %t206
  %t208 = icmp slt i32 %t207, 3
  br i1 %t208, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t209 = icmp slt i32 %t207, 2
  br i1 %t209, label %str_copy62, label %str_pad63
str_copy62:
  %t210 = getelementptr i8, ptr %t203, i32 %t207
  %t211 = load i8, ptr %t210
  %t212 = getelementptr i8, ptr %t202, i32 %t207
  store i8 %t211, ptr %t212
  br label %str_loop_inc64
str_pad63:
  %t213 = getelementptr i8, ptr %t202, i32 %t207
  store i8 32, ptr %t213
  br label %str_loop_inc64
str_loop_inc64:
  %t214 = add i32 %t207, 1
  store i32 %t214, ptr %t206
  br label %str_loop_cond60
str_loop_end65:
  %t215 = sext i32 3 to i64
  %t216 = sub i64 %t215, 1
  %t217 = mul i64 %t216, 1
  %t218 = add i64 0, %t217
  %t219 = mul i64 %t218, 3
  %t220 = getelementptr i8, ptr %t3, i64 %t219
  %t221 = alloca i8, i32 2
  %t222 = getelementptr i8, ptr %t221, i32 0
  store i8 76, ptr %t222
  %t223 = getelementptr i8, ptr %t221, i32 1
  store i8 76, ptr %t223
  %t224 = alloca i32
  store i32 0, ptr %t224
  br label %str_loop_cond66
str_loop_cond66:
  %t225 = load i32, ptr %t224
  %t226 = icmp slt i32 %t225, 3
  br i1 %t226, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t227 = icmp slt i32 %t225, 2
  br i1 %t227, label %str_copy68, label %str_pad69
str_copy68:
  %t228 = getelementptr i8, ptr %t221, i32 %t225
  %t229 = load i8, ptr %t228
  %t230 = getelementptr i8, ptr %t220, i32 %t225
  store i8 %t229, ptr %t230
  br label %str_loop_inc70
str_pad69:
  %t231 = getelementptr i8, ptr %t220, i32 %t225
  store i8 32, ptr %t231
  br label %str_loop_inc70
str_loop_inc70:
  %t232 = add i32 %t225, 1
  store i32 %t232, ptr %t224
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
  %t233 = load i32, ptr %t8
  %t234 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t233, ptr %t234, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t235 = load i32, ptr %t8
  %t236 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t235, ptr %t236, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t237 = load i32, ptr %t8
  %t238 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t237, ptr %t238, ptr null, ptr null, i32 0, i32 0)
  br label %bb21
bb21:
  %t239 = load i32, ptr %t8
  %t240 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t239, ptr %t240, ptr null, ptr null, i32 0, i32 0)
  br label %bb22
bb22:
  %t241 = load i32, ptr %t8
  %t242 = getelementptr [35 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t241, ptr %t242, ptr null, ptr null, i32 0, i32 0)
  br label %bb23
bb23:
  %t243 = load i32, ptr %t8
  %t244 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t243, ptr %t244, ptr null, ptr null, i32 0, i32 0)
  br label %bb24
bb24:
  %t245 = load i32, ptr %t8
  %t246 = getelementptr [51 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t245, ptr %t246, ptr null, ptr null, i32 0, i32 0)
  br label %bb25
bb25:
  %t247 = load i32, ptr %t8
  %t248 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t247, ptr %t248, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t249 = load i32, ptr %t8
  %t250 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t249, ptr %t250, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t251 = load i32, ptr %t8
  %t252 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t251, ptr %t252, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t253 = load i32, ptr %t8
  %t254 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t253, ptr %t254, ptr null, ptr null, i32 0, i32 0)
  br label %bb29
bb29:
  %t255 = load i32, ptr %t8
  %t256 = getelementptr [54 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t255, ptr %t256, ptr null, ptr null, i32 0, i32 0)
  br label %bb30
bb30:
  %t257 = load i32, ptr %t8
  %t258 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t257, ptr %t258, ptr null, ptr null, i32 0, i32 0)
  br label %bb31
bb31:
  %t259 = load i32, ptr %t8
  %t260 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t259, ptr %t260, ptr null, ptr null, i32 0, i32 0)
  br label %bb32
bb32:
  store i32 7, ptr %t13
  store i32 108, ptr %t14
  store i32 09, ptr %t15
  %t261 = load i32, ptr %t13
  store i32 %t261, ptr %t16
  store i32 31, ptr %t17
  store i32 80, ptr %t18
  store i32 0000, ptr %t19
  %t262 = sub i32 0, 32766
  store i32 %t262, ptr %t20
  %t263 = fsub float 0.0, 1.234000015258789e1
  store float %t263, ptr %t21
  %t264 = sub i32 0, 12345
  store i32 %t264, ptr %t22
  %t265 = fsub float 0.0, 9.998999834060669e-1
  store float %t265, ptr %t23
  store i32 1, ptr %t24
  br label %do_prelude72
do_prelude72:
  store i32 1, ptr %t25
  %t266 = icmp sle i32 1, 31
  %t267 = icmp ne i32 1, 0
  br i1 %t267, label %do_trip_range75, label %do_trip_zero_step76
do_trip_zero_step76:
  %t268 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t268, i32 171, i32 7)
  %t269 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t269)
  call void @llvm.trap()
  unreachable
do_trip_range75:
  br i1 %t266, label %do_trip_calc73, label %do_trip_empty74
do_trip_calc73:
  %t270 = sub i32 31, 1
  %t271 = add i32 %t270, 1
  %t272 = sdiv i32 %t271, 1
  %t273 = sext i32 %t272 to i64
  br label %do_trip_done77
do_trip_empty74:
  br label %do_trip_done77
do_trip_done77:
  %t274 = phi i64 [ %t273, %do_trip_calc73 ], [ 0, %do_trip_empty74 ]
  br label %do_test78
do_test78:
  %t275 = phi i64 [ 0, %do_trip_done77 ], [ %t276, %do_inc79 ]
  %t277 = icmp slt i64 %t275, %t274
  br i1 %t277, label %bb45, label %bb53
bb45:
  %t278 = load i32, ptr %t25
  %t279 = icmp eq i32 %t278, 31
  br i1 %t279, label %if_then80, label %bb46
if_then80:
  store i32 9999, ptr %t19
  br label %bb46
bb46:
  %t280 = load i32, ptr %t24
  %t281 = sub i32 %t280, 1
  %t282 = icmp slt i32 %t281, 0
  br i1 %t282, label %L1252, label %arith_if_zero81
arith_if_zero81:
  %t283 = icmp eq i32 %t281, 0
  br i1 %t283, label %L1252, label %L1253
L1252:
  %t284 = load i32, ptr %t13
  %t285 = getelementptr [148 x i8], ptr @str10, i32 0, i32 0
  %t286 = call ptr @col6forge_formatted_write_stream_begin(i32 %t284, ptr %t285, i32 0)
  %t287 = sext i32 5 to i64
  %t288 = sext i32 5 to i64
  %t289 = mul i64 1, %t288
  %t290 = load i32, ptr %t14
  %t291 = load i32, ptr %t15
  %t292 = load i32, ptr %t16
  %t293 = load i32, ptr %t25
  %t294 = load i32, ptr %t17
  %t295 = load i32, ptr %t18
  %t296 = load i32, ptr %t19
  %t297 = load i32, ptr %t20
  %t298 = load float, ptr %t21
  %t299 = alloca i32
  store i32 %t290, ptr %t299
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t299, i32 105, i32 0)
  %t300 = alloca i32
  store i32 %t291, ptr %t300
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t300, i32 105, i32 0)
  %t301 = alloca i32
  store i32 %t292, ptr %t301
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t301, i32 105, i32 0)
  %t302 = alloca i32
  store i32 %t293, ptr %t302
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t302, i32 105, i32 0)
  %t303 = alloca i32
  store i32 %t294, ptr %t303
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t303, i32 105, i32 0)
  %t304 = alloca i32
  store i32 %t295, ptr %t304
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t304, i32 105, i32 0)
  %t305 = alloca i32
  store i32 %t296, ptr %t305
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t305, i32 105, i32 0)
  %t306 = alloca i32
  store i32 %t297, ptr %t306
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t306, i32 105, i32 0)
  %t307 = fpext float %t298 to double
  %t308 = alloca double
  store double %t307, ptr %t308
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t308, i32 68, i32 0)
  %t309 = alloca i64
  store i64 0, ptr %t309
  %t310 = mul i64 1, %t287
  br label %fmt_write_arr_head82
fmt_write_arr_head82:
  %t311 = load i64, ptr %t309
  %t312 = icmp slt i64 %t311, %t310
  br i1 %t312, label %fmt_write_arr_body83, label %fmt_write_arr_exit84
fmt_write_arr_body83:
  %t313 = getelementptr i8, ptr %t1, i64 %t311
  %t314 = icmp slt i64 1, -2147483648
  %t315 = icmp sgt i64 1, 2147483647
  %t316 = or i1 %t314, %t315
  br i1 %t316, label %i32_narrow_fail85, label %i32_narrow_ok86
i32_narrow_fail85:
  call void @llvm.trap()
  unreachable
i32_narrow_ok86:
  %t317 = trunc i64 1 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t313, i32 115, i32 %t317)
  %t318 = add i64 %t311, 1
  store i64 %t318, ptr %t309
  br label %fmt_write_arr_head82
fmt_write_arr_exit84:
  %t319 = sext i32 3 to i64
  %t320 = sext i32 3 to i64
  %t321 = mul i64 1, %t320
  %t322 = load i32, ptr %t22
  %t323 = load float, ptr %t23
  %t324 = alloca i32
  store i32 %t322, ptr %t324
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t324, i32 105, i32 0)
  %t325 = fpext float %t323 to double
  %t326 = alloca double
  store double %t325, ptr %t326
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t326, i32 68, i32 0)
  %t327 = alloca i64
  store i64 0, ptr %t327
  %t328 = mul i64 1, %t319
  br label %fmt_write_arr_head87
fmt_write_arr_head87:
  %t329 = load i64, ptr %t327
  %t330 = icmp slt i64 %t329, %t328
  br i1 %t330, label %fmt_write_arr_body88, label %fmt_write_arr_exit89
fmt_write_arr_body88:
  %t331 = mul i64 %t329, 1
  %t332 = add i64 0, %t331
  %t333 = mul i64 %t332, 2
  %t334 = getelementptr i8, ptr %t2, i64 %t333
  %t335 = icmp slt i64 2, -2147483648
  %t336 = icmp sgt i64 2, 2147483647
  %t337 = or i1 %t335, %t336
  br i1 %t337, label %i32_narrow_fail90, label %i32_narrow_ok91
i32_narrow_fail90:
  call void @llvm.trap()
  unreachable
i32_narrow_ok91:
  %t338 = trunc i64 2 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t286, ptr %t334, i32 115, i32 %t338)
  %t339 = add i64 %t329, 1
  store i64 %t339, ptr %t327
  br label %fmt_write_arr_head87
fmt_write_arr_exit89:
  %t340 = call i32 @col6forge_formatted_write_stream_finish(ptr %t286)
  br label %bb48
bb48:
  store i32 2, ptr %t24
  br label %L1254
L1253:
  %t341 = load i32, ptr %t13
  %t342 = getelementptr [148 x i8], ptr @str11, i32 0, i32 0
  %t343 = call ptr @col6forge_formatted_write_stream_begin(i32 %t341, ptr %t342, i32 0)
  %t344 = sext i32 5 to i64
  %t345 = sext i32 5 to i64
  %t346 = mul i64 1, %t345
  %t347 = load i32, ptr %t14
  %t348 = load i32, ptr %t15
  %t349 = load i32, ptr %t16
  %t350 = load i32, ptr %t25
  %t351 = load i32, ptr %t17
  %t352 = load i32, ptr %t18
  %t353 = load i32, ptr %t19
  %t354 = load i32, ptr %t20
  %t355 = load float, ptr %t21
  %t356 = alloca i32
  store i32 %t347, ptr %t356
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t356, i32 105, i32 0)
  %t357 = alloca i32
  store i32 %t348, ptr %t357
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t357, i32 105, i32 0)
  %t358 = alloca i32
  store i32 %t349, ptr %t358
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t358, i32 105, i32 0)
  %t359 = alloca i32
  store i32 %t350, ptr %t359
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t359, i32 105, i32 0)
  %t360 = alloca i32
  store i32 %t351, ptr %t360
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t360, i32 105, i32 0)
  %t361 = alloca i32
  store i32 %t352, ptr %t361
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t361, i32 105, i32 0)
  %t362 = alloca i32
  store i32 %t353, ptr %t362
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t362, i32 105, i32 0)
  %t363 = alloca i32
  store i32 %t354, ptr %t363
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t363, i32 105, i32 0)
  %t364 = fpext float %t355 to double
  %t365 = alloca double
  store double %t364, ptr %t365
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t365, i32 68, i32 0)
  %t366 = alloca i64
  store i64 0, ptr %t366
  %t367 = mul i64 1, %t344
  br label %fmt_write_arr_head92
fmt_write_arr_head92:
  %t368 = load i64, ptr %t366
  %t369 = icmp slt i64 %t368, %t367
  br i1 %t369, label %fmt_write_arr_body93, label %fmt_write_arr_exit94
fmt_write_arr_body93:
  %t370 = getelementptr i8, ptr %t1, i64 %t368
  %t371 = icmp slt i64 1, -2147483648
  %t372 = icmp sgt i64 1, 2147483647
  %t373 = or i1 %t371, %t372
  br i1 %t373, label %i32_narrow_fail95, label %i32_narrow_ok96
i32_narrow_fail95:
  call void @llvm.trap()
  unreachable
i32_narrow_ok96:
  %t374 = trunc i64 1 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t370, i32 115, i32 %t374)
  %t375 = add i64 %t368, 1
  store i64 %t375, ptr %t366
  br label %fmt_write_arr_head92
fmt_write_arr_exit94:
  %t376 = sext i32 3 to i64
  %t377 = sext i32 3 to i64
  %t378 = mul i64 1, %t377
  %t379 = load i32, ptr %t22
  %t380 = load float, ptr %t23
  %t381 = alloca i32
  store i32 %t379, ptr %t381
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t381, i32 105, i32 0)
  %t382 = fpext float %t380 to double
  %t383 = alloca double
  store double %t382, ptr %t383
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t383, i32 68, i32 0)
  %t384 = alloca i64
  store i64 0, ptr %t384
  %t385 = mul i64 1, %t376
  br label %fmt_write_arr_head97
fmt_write_arr_head97:
  %t386 = load i64, ptr %t384
  %t387 = icmp slt i64 %t386, %t385
  br i1 %t387, label %fmt_write_arr_body98, label %fmt_write_arr_exit99
fmt_write_arr_body98:
  %t388 = mul i64 %t386, 1
  %t389 = add i64 0, %t388
  %t390 = mul i64 %t389, 3
  %t391 = getelementptr i8, ptr %t3, i64 %t390
  %t392 = icmp slt i64 3, -2147483648
  %t393 = icmp sgt i64 3, 2147483647
  %t394 = or i1 %t392, %t393
  br i1 %t394, label %i32_narrow_fail100, label %i32_narrow_ok101
i32_narrow_fail100:
  call void @llvm.trap()
  unreachable
i32_narrow_ok101:
  %t395 = trunc i64 3 to i32
  call i32 @col6forge_formatted_write_stream_next(ptr %t343, ptr %t391, i32 115, i32 %t395)
  %t396 = add i64 %t386, 1
  store i64 %t396, ptr %t384
  br label %fmt_write_arr_head97
fmt_write_arr_exit99:
  %t397 = call i32 @col6forge_formatted_write_stream_finish(ptr %t343)
  br label %bb51
bb51:
  store i32 1, ptr %t24
  br label %L1254
L1254:
  br label %do_inc79
do_inc79:
  %t398 = load i32, ptr %t25
  %t399 = add i32 %t398, 1
  store i32 %t399, ptr %t25
  %t276 = add i64 %t275, 1
  br label %do_test78
bb53:
  %t400 = load i32, ptr %t8
  %t401 = getelementptr [55 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t400, ptr %t401, ptr null, ptr null, i32 0, i32 0)
  br label %bb54
bb54:
  %t402 = load i32, ptr %t13
  %t403 = call i32 @col6forge_endfile(i32 %t402)
  br label %bb55
bb55:
  %t404 = load i32, ptr %t13
  %t405 = call i32 @col6forge_rewind(i32 %t404)
  br label %bb56
bb56:
  store i32 125, ptr %t26
  br label %do_prelude102
do_prelude102:
  store i32 1, ptr %t25
  %t406 = icmp sle i32 1, 31
  %t407 = icmp ne i32 2, 0
  br i1 %t407, label %do_trip_range105, label %do_trip_zero_step106
do_trip_zero_step106:
  %t408 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t408, i32 201, i32 7)
  %t409 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t409)
  call void @llvm.trap()
  unreachable
do_trip_range105:
  br i1 %t406, label %do_trip_calc103, label %do_trip_empty104
do_trip_calc103:
  %t410 = sub i32 31, 1
  %t411 = add i32 %t410, 2
  %t412 = sdiv i32 %t411, 2
  %t413 = sext i32 %t412 to i64
  br label %do_trip_done107
do_trip_empty104:
  br label %do_trip_done107
do_trip_done107:
  %t414 = phi i64 [ %t413, %do_trip_calc103 ], [ 0, %do_trip_empty104 ]
  br label %do_test108
do_test108:
  %t415 = phi i64 [ 0, %do_trip_done107 ], [ %t416, %do_inc109 ]
  %t417 = icmp slt i64 %t415, %t414
  br i1 %t417, label %bb58, label %bb79
bb58:
  store i32 0, ptr %t27
  %t418 = load i32, ptr %t13
  %t419 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t419, i32 204, i32 7)
  %t420 = getelementptr [77 x i8], ptr @str13, i32 0, i32 0
  %t421 = alloca ptr, i32 7
  %t422 = getelementptr ptr, ptr %t421, i32 0
  store ptr %t28, ptr %t422
  %t423 = getelementptr ptr, ptr %t421, i32 1
  store ptr %t29, ptr %t423
  %t424 = getelementptr ptr, ptr %t421, i32 2
  store ptr %t30, ptr %t424
  %t425 = getelementptr ptr, ptr %t421, i32 3
  store ptr %t5, ptr %t425
  %t426 = getelementptr ptr, ptr %t421, i32 4
  store ptr %t31, ptr %t426
  %t427 = getelementptr ptr, ptr %t421, i32 5
  store ptr %t32, ptr %t427
  %t428 = getelementptr ptr, ptr %t421, i32 6
  store ptr %t6, ptr %t428
  %t429 = getelementptr [8 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t418, ptr %t420, ptr %t421, ptr %t429, i32 7, i32 0)
  %t430 = getelementptr i8, ptr %t6, i32 1
  call void @llvm.memset.p0.i32(ptr %t430, i8 32, i32 1, i1 false)
  call void @col6forge_clear_runtime_source_context()
  br label %bb60
bb60:
  %t431 = load i32, ptr %t28
  %t432 = load i32, ptr %t25
  %t433 = icmp eq i32 %t431, %t432
  br i1 %t433, label %if_then110, label %bb61
if_then110:
  %t434 = load i32, ptr %t27
  %t435 = add i32 %t434, 1
  store i32 %t435, ptr %t27
  br label %bb61
bb61:
  %t436 = load i32, ptr %t30
  %t437 = load i32, ptr %t20
  %t438 = icmp eq i32 %t436, %t437
  br i1 %t438, label %if_then111, label %bb62
if_then111:
  %t439 = load i32, ptr %t27
  %t440 = add i32 %t439, 1
  store i32 %t440, ptr %t27
  br label %bb62
bb62:
  %t441 = sext i32 1 to i64
  %t442 = sub i64 %t441, 1
  %t443 = mul i64 %t442, 1
  %t444 = add i64 0, %t443
  %t445 = getelementptr i8, ptr %t1, i64 %t444
  %t446 = call i32 @col6forge_char_compare(ptr %t5, i32 1, ptr %t445, i32 1)
  %t447 = icmp eq i32 %t446, 0
  br i1 %t447, label %if_then112, label %bb63
if_then112:
  %t448 = load i32, ptr %t27
  %t449 = add i32 %t448, 1
  store i32 %t449, ptr %t27
  br label %bb63
bb63:
  %t450 = load i32, ptr %t31
  %t451 = load i32, ptr %t22
  %t452 = icmp eq i32 %t450, %t451
  br i1 %t452, label %if_then113, label %bb64
if_then113:
  %t453 = load i32, ptr %t27
  %t454 = add i32 %t453, 1
  store i32 %t454, ptr %t27
  br label %bb64
bb64:
  %t455 = load float, ptr %t32
  %t456 = fsub float 0.0, 9.999499917030334e-1
  %t457 = fcmp oge float %t455, %t456
  %t458 = load float, ptr %t32
  %t459 = fsub float 0.0, 9.998499751091003e-1
  %t460 = fcmp ole float %t458, %t459
  %t461 = or i1 %t457, %t460
  br i1 %t461, label %if_then114, label %bb65
if_then114:
  %t462 = load i32, ptr %t27
  %t463 = add i32 %t462, 1
  store i32 %t463, ptr %t27
  br label %bb65
bb65:
  %t464 = sext i32 3 to i64
  %t465 = sub i64 %t464, 1
  %t466 = mul i64 %t465, 1
  %t467 = add i64 0, %t466
  %t468 = mul i64 %t467, 2
  %t469 = getelementptr i8, ptr %t2, i64 %t468
  %t470 = call i32 @col6forge_char_compare(ptr %t6, i32 2, ptr %t469, i32 2)
  %t471 = icmp eq i32 %t470, 0
  br i1 %t471, label %if_then115, label %bb66
if_then115:
  %t472 = load i32, ptr %t27
  %t473 = add i32 %t472, 1
  store i32 %t473, ptr %t27
  br label %bb66
bb66:
  %t474 = load i32, ptr %t27
  %t475 = sub i32 %t474, 6
  %t476 = icmp slt i32 %t475, 0
  br i1 %t476, label %L21250, label %arith_if_zero116
arith_if_zero116:
  %t477 = icmp eq i32 %t475, 0
  br i1 %t477, label %L11250, label %L21250
L11250:
  %t478 = load i32, ptr %t9
  %t479 = add i32 %t478, 1
  store i32 %t479, ptr %t9
  br label %bb68
bb68:
  %t480 = load i32, ptr %t8
  %t481 = load i32, ptr %t26
  %t482 = getelementptr [21 x i8], ptr @str15, i32 0, i32 0
  %t483 = alloca i32, i32 1
  %t484 = getelementptr i32, ptr %t483, i32 0
  store i32 %t481, ptr %t484
  %t485 = alloca ptr, i32 1
  %t486 = getelementptr ptr, ptr %t485, i32 0
  store ptr %t484, ptr %t486
  %t487 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t480, ptr %t482, ptr %t485, ptr %t487, i32 1, i32 0)
  br label %bb69
bb69:
  br label %L1261
L21250:
  %t488 = load i32, ptr %t10
  %t489 = add i32 %t488, 1
  store i32 %t489, ptr %t10
  br label %bb71
bb71:
  %t490 = load i32, ptr %t27
  store i32 %t490, ptr %t33
  store i32 6, ptr %t34
  %t491 = load i32, ptr %t8
  %t492 = load i32, ptr %t26
  %t493 = load i32, ptr %t33
  %t494 = load i32, ptr %t34
  %t495 = getelementptr [46 x i8], ptr @str17, i32 0, i32 0
  %t496 = alloca i32, i32 3
  %t497 = getelementptr i32, ptr %t496, i32 0
  store i32 %t492, ptr %t497
  %t498 = getelementptr i32, ptr %t496, i32 1
  store i32 %t493, ptr %t498
  %t499 = getelementptr i32, ptr %t496, i32 2
  store i32 %t494, ptr %t499
  %t500 = alloca ptr, i32 3
  %t501 = getelementptr ptr, ptr %t500, i32 0
  store ptr %t497, ptr %t501
  %t502 = getelementptr ptr, ptr %t500, i32 1
  store ptr %t498, ptr %t502
  %t503 = getelementptr ptr, ptr %t500, i32 2
  store ptr %t499, ptr %t503
  %t504 = getelementptr [4 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t491, ptr %t495, ptr %t500, ptr %t504, i32 3, i32 0)
  br label %L1261
L1261:
  br label %bb75
bb75:
  %t505 = load i32, ptr %t25
  %t506 = icmp eq i32 %t505, 31
  br i1 %t506, label %if_then117, label %bb76
if_then117:
  br label %L1255
bb76:
  %t507 = load i32, ptr %t13
  %t508 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t508, i32 229, i32 7)
  %t509 = getelementptr [76 x i8], ptr @str19, i32 0, i32 0
  %t510 = alloca ptr, i32 7
  %t511 = getelementptr ptr, ptr %t510, i32 0
  store ptr %t28, ptr %t511
  %t512 = getelementptr ptr, ptr %t510, i32 1
  store ptr %t29, ptr %t512
  %t513 = getelementptr ptr, ptr %t510, i32 2
  store ptr %t30, ptr %t513
  %t514 = getelementptr ptr, ptr %t510, i32 3
  store ptr %t5, ptr %t514
  %t515 = getelementptr ptr, ptr %t510, i32 4
  store ptr %t31, ptr %t515
  %t516 = getelementptr ptr, ptr %t510, i32 5
  store ptr %t32, ptr %t516
  %t517 = getelementptr ptr, ptr %t510, i32 6
  store ptr %t6, ptr %t517
  %t518 = getelementptr [8 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t507, ptr %t509, ptr %t510, ptr %t518, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb77
bb77:
  %t519 = load i32, ptr %t26
  %t520 = add i32 %t519, 1
  store i32 %t520, ptr %t26
  br label %L1255
L1255:
  br label %do_inc109
do_inc109:
  %t521 = load i32, ptr %t25
  %t522 = add i32 %t521, 2
  store i32 %t522, ptr %t25
  %t416 = add i64 %t415, 1
  br label %do_test108
bb79:
  %t523 = load i32, ptr %t12
  %t524 = icmp slt i32 %t523, 0
  br i1 %t524, label %L31250, label %arith_if_zero118
arith_if_zero118:
  %t525 = icmp eq i32 %t523, 0
  br i1 %t525, label %L1411, label %L31250
L31250:
  %t526 = load i32, ptr %t11
  %t527 = add i32 %t526, 1
  store i32 %t527, ptr %t11
  br label %bb81
bb81:
  %t528 = load i32, ptr %t8
  %t529 = load i32, ptr %t26
  %t530 = getelementptr [24 x i8], ptr @str20, i32 0, i32 0
  %t531 = alloca i32, i32 1
  %t532 = getelementptr i32, ptr %t531, i32 0
  store i32 %t529, ptr %t532
  %t533 = alloca ptr, i32 1
  %t534 = getelementptr ptr, ptr %t533, i32 0
  store ptr %t532, ptr %t534
  %t535 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t528, ptr %t530, ptr %t533, ptr %t535, i32 1, i32 0)
  br label %L1411
L1411:
  br label %bb83
bb83:
  store i32 141, ptr %t26
  %t536 = load i32, ptr %t13
  %t537 = call i32 @col6forge_backspace(i32 %t536)
  br label %bb85
bb85:
  %t538 = load i32, ptr %t13
  %t539 = call i32 @col6forge_backspace(i32 %t538)
  br label %bb86
bb86:
  store i32 30, ptr %t25
  br label %do_prelude119
do_prelude119:
  store i32 1, ptr %t35
  %t540 = icmp sle i32 1, 15
  %t541 = icmp ne i32 1, 0
  br i1 %t541, label %do_trip_range122, label %do_trip_zero_step123
do_trip_zero_step123:
  %t542 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t542, i32 250, i32 7)
  %t543 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t543)
  call void @llvm.trap()
  unreachable
do_trip_range122:
  br i1 %t540, label %do_trip_calc120, label %do_trip_empty121
do_trip_calc120:
  %t544 = sub i32 15, 1
  %t545 = add i32 %t544, 1
  %t546 = sdiv i32 %t545, 1
  %t547 = sext i32 %t546 to i64
  br label %do_trip_done124
do_trip_empty121:
  br label %do_trip_done124
do_trip_done124:
  %t548 = phi i64 [ %t547, %do_trip_calc120 ], [ 0, %do_trip_empty121 ]
  br label %do_test125
do_test125:
  %t549 = phi i64 [ 0, %do_trip_done124 ], [ %t550, %do_inc126 ]
  %t551 = icmp slt i64 %t549, %t548
  br i1 %t551, label %bb88, label %bb112
bb88:
  store i32 0, ptr %t27
  %t552 = load i32, ptr %t13
  %t553 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t553, i32 253, i32 7)
  %t554 = getelementptr [76 x i8], ptr @str19, i32 0, i32 0
  %t555 = alloca ptr, i32 7
  %t556 = getelementptr ptr, ptr %t555, i32 0
  store ptr %t28, ptr %t556
  %t557 = getelementptr ptr, ptr %t555, i32 1
  store ptr %t29, ptr %t557
  %t558 = getelementptr ptr, ptr %t555, i32 2
  store ptr %t30, ptr %t558
  %t559 = getelementptr ptr, ptr %t555, i32 3
  store ptr %t5, ptr %t559
  %t560 = getelementptr ptr, ptr %t555, i32 4
  store ptr %t31, ptr %t560
  %t561 = getelementptr ptr, ptr %t555, i32 5
  store ptr %t32, ptr %t561
  %t562 = getelementptr ptr, ptr %t555, i32 6
  store ptr %t6, ptr %t562
  %t563 = getelementptr [8 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t552, ptr %t554, ptr %t555, ptr %t563, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb90
bb90:
  %t564 = load i32, ptr %t28
  %t565 = load i32, ptr %t25
  %t566 = icmp eq i32 %t564, %t565
  br i1 %t566, label %if_then127, label %bb91
if_then127:
  %t567 = load i32, ptr %t27
  %t568 = add i32 %t567, 1
  store i32 %t568, ptr %t27
  br label %bb91
bb91:
  %t569 = load i32, ptr %t30
  %t570 = load i32, ptr %t20
  %t571 = icmp eq i32 %t569, %t570
  br i1 %t571, label %if_then128, label %bb92
if_then128:
  %t572 = load i32, ptr %t27
  %t573 = add i32 %t572, 1
  store i32 %t573, ptr %t27
  br label %bb92
bb92:
  %t574 = sext i32 1 to i64
  %t575 = sub i64 %t574, 1
  %t576 = mul i64 %t575, 1
  %t577 = add i64 0, %t576
  %t578 = getelementptr i8, ptr %t1, i64 %t577
  %t579 = call i32 @col6forge_char_compare(ptr %t5, i32 1, ptr %t578, i32 1)
  %t580 = icmp eq i32 %t579, 0
  br i1 %t580, label %if_then129, label %bb93
if_then129:
  %t581 = load i32, ptr %t27
  %t582 = add i32 %t581, 1
  store i32 %t582, ptr %t27
  br label %bb93
bb93:
  %t583 = load i32, ptr %t31
  %t584 = load i32, ptr %t22
  %t585 = icmp eq i32 %t583, %t584
  br i1 %t585, label %if_then130, label %bb94
if_then130:
  %t586 = load i32, ptr %t27
  %t587 = add i32 %t586, 1
  store i32 %t587, ptr %t27
  br label %bb94
bb94:
  %t588 = load float, ptr %t32
  %t589 = fsub float 0.0, 9.999499917030334e-1
  %t590 = fcmp oge float %t588, %t589
  %t591 = load float, ptr %t32
  %t592 = fsub float 0.0, 9.998499751091003e-1
  %t593 = fcmp ole float %t591, %t592
  %t594 = or i1 %t590, %t593
  br i1 %t594, label %if_then131, label %bb95
if_then131:
  %t595 = load i32, ptr %t27
  %t596 = add i32 %t595, 1
  store i32 %t596, ptr %t27
  br label %bb95
bb95:
  %t597 = sext i32 3 to i64
  %t598 = sub i64 %t597, 1
  %t599 = mul i64 %t598, 1
  %t600 = add i64 0, %t599
  %t601 = mul i64 %t600, 3
  %t602 = getelementptr i8, ptr %t3, i64 %t601
  %t603 = call i32 @col6forge_char_compare(ptr %t6, i32 2, ptr %t602, i32 3)
  %t604 = icmp eq i32 %t603, 0
  br i1 %t604, label %if_then132, label %bb96
if_then132:
  %t605 = load i32, ptr %t27
  %t606 = add i32 %t605, 1
  store i32 %t606, ptr %t27
  br label %bb96
bb96:
  %t607 = load i32, ptr %t27
  %t608 = sub i32 %t607, 6
  %t609 = icmp slt i32 %t608, 0
  br i1 %t609, label %L21410, label %arith_if_zero133
arith_if_zero133:
  %t610 = icmp eq i32 %t608, 0
  br i1 %t610, label %L11410, label %L21410
L11410:
  %t611 = load i32, ptr %t9
  %t612 = add i32 %t611, 1
  store i32 %t612, ptr %t9
  br label %bb98
bb98:
  %t613 = load i32, ptr %t8
  %t614 = load i32, ptr %t26
  %t615 = getelementptr [21 x i8], ptr @str15, i32 0, i32 0
  %t616 = alloca i32, i32 1
  %t617 = getelementptr i32, ptr %t616, i32 0
  store i32 %t614, ptr %t617
  %t618 = alloca ptr, i32 1
  %t619 = getelementptr ptr, ptr %t618, i32 0
  store ptr %t617, ptr %t619
  %t620 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t613, ptr %t615, ptr %t618, ptr %t620, i32 1, i32 0)
  br label %bb99
bb99:
  br label %L1421
L21410:
  %t621 = load i32, ptr %t10
  %t622 = add i32 %t621, 1
  store i32 %t622, ptr %t10
  br label %bb101
bb101:
  %t623 = load i32, ptr %t27
  store i32 %t623, ptr %t33
  store i32 6, ptr %t34
  %t624 = load i32, ptr %t8
  %t625 = load i32, ptr %t26
  %t626 = load i32, ptr %t33
  %t627 = load i32, ptr %t34
  %t628 = getelementptr [46 x i8], ptr @str17, i32 0, i32 0
  %t629 = alloca i32, i32 3
  %t630 = getelementptr i32, ptr %t629, i32 0
  store i32 %t625, ptr %t630
  %t631 = getelementptr i32, ptr %t629, i32 1
  store i32 %t626, ptr %t631
  %t632 = getelementptr i32, ptr %t629, i32 2
  store i32 %t627, ptr %t632
  %t633 = alloca ptr, i32 3
  %t634 = getelementptr ptr, ptr %t633, i32 0
  store ptr %t630, ptr %t634
  %t635 = getelementptr ptr, ptr %t633, i32 1
  store ptr %t631, ptr %t635
  %t636 = getelementptr ptr, ptr %t633, i32 2
  store ptr %t632, ptr %t636
  %t637 = getelementptr [4 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t624, ptr %t628, ptr %t633, ptr %t637, i32 3, i32 0)
  br label %L1421
L1421:
  br label %bb105
bb105:
  %t638 = load i32, ptr %t35
  %t639 = icmp eq i32 %t638, 15
  br i1 %t639, label %if_then134, label %bb106
if_then134:
  br label %L1552
bb106:
  %t640 = load i32, ptr %t13
  %t641 = call i32 @col6forge_backspace(i32 %t640)
  br label %bb107
bb107:
  %t642 = load i32, ptr %t13
  %t643 = call i32 @col6forge_backspace(i32 %t642)
  br label %bb108
bb108:
  %t644 = load i32, ptr %t13
  %t645 = call i32 @col6forge_backspace(i32 %t644)
  br label %bb109
bb109:
  %t646 = load i32, ptr %t26
  %t647 = add i32 %t646, 1
  store i32 %t647, ptr %t26
  %t648 = load i32, ptr %t25
  %t649 = sub i32 %t648, 2
  store i32 %t649, ptr %t25
  br label %L1552
L1552:
  br label %do_inc126
do_inc126:
  %t650 = load i32, ptr %t35
  %t651 = add i32 %t650, 1
  store i32 %t651, ptr %t35
  %t550 = add i64 %t549, 1
  br label %do_test125
bb112:
  %t652 = load i32, ptr %t12
  %t653 = icmp slt i32 %t652, 0
  br i1 %t653, label %L31410, label %arith_if_zero135
arith_if_zero135:
  %t654 = icmp eq i32 %t652, 0
  br i1 %t654, label %L1561, label %L31410
L31410:
  %t655 = load i32, ptr %t11
  %t656 = add i32 %t655, 1
  store i32 %t656, ptr %t11
  br label %bb114
bb114:
  %t657 = load i32, ptr %t8
  %t658 = load i32, ptr %t26
  %t659 = getelementptr [24 x i8], ptr @str20, i32 0, i32 0
  %t660 = alloca i32, i32 1
  %t661 = getelementptr i32, ptr %t660, i32 0
  store i32 %t658, ptr %t661
  %t662 = alloca ptr, i32 1
  %t663 = getelementptr ptr, ptr %t662, i32 0
  store ptr %t661, ptr %t663
  %t664 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t657, ptr %t659, ptr %t662, ptr %t664, i32 1, i32 0)
  br label %L1561
L1561:
  br label %L99999
L99999:
  br label %bb117
bb117:
  %t665 = load i32, ptr %t8
  %t666 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t665, ptr %t666, ptr null, ptr null, i32 0, i32 0)
  br label %bb118
bb118:
  %t667 = load i32, ptr %t8
  %t668 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t667, ptr %t668, ptr null, ptr null, i32 0, i32 0)
  br label %bb119
bb119:
  %t669 = load i32, ptr %t8
  %t670 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t669, ptr %t670, ptr null, ptr null, i32 0, i32 0)
  br label %bb120
bb120:
  %t671 = load i32, ptr %t8
  %t672 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t671, ptr %t672, ptr null, ptr null, i32 0, i32 0)
  br label %bb121
bb121:
  %t673 = load i32, ptr %t8
  %t674 = getelementptr [43 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t673, ptr %t674, ptr null, ptr null, i32 0, i32 0)
  br label %bb122
bb122:
  %t675 = load i32, ptr %t8
  %t676 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t675, ptr %t676, ptr null, ptr null, i32 0, i32 0)
  br label %bb123
bb123:
  %t677 = load i32, ptr %t8
  %t678 = load i32, ptr %t10
  %t679 = getelementptr [40 x i8], ptr @str22, i32 0, i32 0
  %t680 = alloca i32, i32 1
  %t681 = getelementptr i32, ptr %t680, i32 0
  store i32 %t678, ptr %t681
  %t682 = alloca ptr, i32 1
  %t683 = getelementptr ptr, ptr %t682, i32 0
  store ptr %t681, ptr %t683
  %t684 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t677, ptr %t679, ptr %t682, ptr %t684, i32 1, i32 0)
  br label %bb124
bb124:
  %t685 = load i32, ptr %t8
  %t686 = load i32, ptr %t9
  %t687 = getelementptr [34 x i8], ptr @str23, i32 0, i32 0
  %t688 = alloca i32, i32 1
  %t689 = getelementptr i32, ptr %t688, i32 0
  store i32 %t686, ptr %t689
  %t690 = alloca ptr, i32 1
  %t691 = getelementptr ptr, ptr %t690, i32 0
  store ptr %t689, ptr %t691
  %t692 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t685, ptr %t687, ptr %t690, ptr %t692, i32 1, i32 0)
  br label %bb125
bb125:
  %t693 = load i32, ptr %t8
  %t694 = load i32, ptr %t11
  %t695 = getelementptr [35 x i8], ptr @str24, i32 0, i32 0
  %t696 = alloca i32, i32 1
  %t697 = getelementptr i32, ptr %t696, i32 0
  store i32 %t694, ptr %t697
  %t698 = alloca ptr, i32 1
  %t699 = getelementptr ptr, ptr %t698, i32 0
  store ptr %t697, ptr %t699
  %t700 = getelementptr [2 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t693, ptr %t695, ptr %t698, ptr %t700, i32 1, i32 0)
  br label %bb126
bb126:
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
@str8 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM108.f\00", align 1
@str9 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str10 = private unnamed_addr constant [148 x i8] c"\03%I3,0,0;%I2,0,0;%I2,0,0;%I3,0,0;%I3,0,0;%I3,0,0;%I4,0,0;    %I6,0,0;    %F6,2,0;     %S1;%S1;%S1;%S1;%S1;    %I6,0,0;    %F6,4,0;     %S2;%S2;%S1;\00", align 1
@str11 = private unnamed_addr constant [148 x i8] c"\03%I3,0,0;%I2,0,0;%I2,0,0;%I3,0,0;%I3,0,0;%I3,0,0;%I4,0,0;%I6,0,0;    %F6,2,0;    %S1;%S1;%S1;%S1;%S1;     %I6,0,0;    %F6,4,0;    %S1;%S2;%S2;     \00", align 1
@str12 = private unnamed_addr constant [55 x i8] c"          FILE I08 CREATED WITH 31 SEQUENTIAL RECORDS\0A\00", align 1
@str13 = private unnamed_addr constant [77 x i8] c"       %3d      %4d    %6d               %1c        %6d    %6.4f         %1c\00", align 1
@str14 = private unnamed_addr constant [8 x i8] c"dddcdfc\00", align 1
@str15 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str16 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str17 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str18 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str19 = private unnamed_addr constant [76 x i8] c"       %3d      %4d%6d              %1c         %6d    %6.4f       %2c     \00", align 1
@str20 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@str21 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM108\0A\00", align 1
@str22 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@str23 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@str24 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm108_()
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
declare i32 @col6forge_backspace(i32)
declare i32 @col6forge_endfile(i32)
declare void @llvm.memset.p0.i32(ptr, i8, i32, i1)
declare void @col6forge_clear_runtime_source_context()
declare void @col6forge_report_runtime_check_failure(ptr)
declare i32 @col6forge_formatted_write_stream_finish(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
