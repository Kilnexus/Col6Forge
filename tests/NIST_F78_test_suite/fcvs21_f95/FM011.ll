; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM011.f"
@__BLNK__ = common global [12 x i8] zeroinitializer, align 4
@fmt_fm011_90000 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm011_90002 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm011_90001 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm011_90003 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm011_90004 = private unnamed_addr constant [51 x i8] c"           FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm011_90005 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm011_90006 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm011_90011 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm011_90008 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@fmt_fm011_90009 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@fmt_fm011_90010 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
@fmt_fm011_80001 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm011_80002 = private unnamed_addr constant [21 x i8] c"     %5d       FAIL\0A\00", align 1
@fmt_fm011_80003 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@fmt_fm011_80004 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm011_80005 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm011_90007 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM011\0A\00", align 1
define void @fm011_() {
entry:
  %t0 = alloca i32, i32 3
  %t1 = alloca i32, i32 3
  %t2 = alloca i32
  %t3 = alloca float
  %t4 = alloca i32
  %t5 = alloca i32
  %t6 = alloca i32
  %t7 = alloca i32
  %t8 = alloca i32
  %t9 = alloca i32
  %t10 = alloca i32
  %t11 = alloca i32
  %t12 = alloca i32
  %t13 = alloca i32
  %t14 = alloca i32
  %t15 = alloca i32
  %t16 = alloca float
  %t17 = alloca i32
  %t18 = alloca float
  %t19 = alloca i32
  %t20 = alloca i32
  %t21 = getelementptr i8, ptr @__BLNK__, i32 0
  br label %bb0
bb0:
  %t22 = sext i32 1 to i64
  %t23 = sub i64 %t22, 1
  %t24 = mul i64 %t23, 1
  %t25 = add i64 0, %t24
  %t26 = getelementptr i32, ptr %t1, i64 %t25
  store i32 3, ptr %t26
  %t27 = sext i32 2 to i64
  %t28 = sub i64 %t27, 1
  %t29 = mul i64 %t28, 1
  %t30 = add i64 0, %t29
  %t31 = getelementptr i32, ptr %t1, i64 %t30
  store i32 3, ptr %t31
  %t32 = sext i32 3 to i64
  %t33 = sub i64 %t32, 1
  %t34 = mul i64 %t33, 1
  %t35 = add i64 0, %t34
  %t36 = getelementptr i32, ptr %t1, i64 %t35
  store i32 3, ptr %t36
  store i32 5, ptr %t6
  store i32 6, ptr %t7
  store i32 0, ptr %t8
  store i32 0, ptr %t9
  store i32 0, ptr %t10
  store i32 0, ptr %t11
  %t37 = load i32, ptr %t7
  %t38 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t37, ptr %t38, ptr null, ptr null, i32 0, i32 0)
  br label %bb8
bb8:
  %t39 = load i32, ptr %t7
  %t40 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t39, ptr %t40, ptr null, ptr null, i32 0, i32 0)
  br label %bb9
bb9:
  %t41 = load i32, ptr %t7
  %t42 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t41, ptr %t42, ptr null, ptr null, i32 0, i32 0)
  br label %bb10
bb10:
  %t43 = load i32, ptr %t7
  %t44 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t43, ptr %t44, ptr null, ptr null, i32 0, i32 0)
  br label %bb11
bb11:
  %t45 = load i32, ptr %t7
  %t46 = getelementptr [35 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t45, ptr %t46, ptr null, ptr null, i32 0, i32 0)
  br label %bb12
bb12:
  %t47 = load i32, ptr %t7
  %t48 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t47, ptr %t48, ptr null, ptr null, i32 0, i32 0)
  br label %bb13
bb13:
  %t49 = load i32, ptr %t7
  %t50 = getelementptr [51 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t49, ptr %t50, ptr null, ptr null, i32 0, i32 0)
  br label %bb14
bb14:
  %t51 = load i32, ptr %t7
  %t52 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t51, ptr %t52, ptr null, ptr null, i32 0, i32 0)
  br label %bb15
bb15:
  %t53 = load i32, ptr %t7
  %t54 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t53, ptr %t54, ptr null, ptr null, i32 0, i32 0)
  br label %bb16
bb16:
  %t55 = load i32, ptr %t7
  %t56 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t55, ptr %t56, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t57 = load i32, ptr %t7
  %t58 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t57, ptr %t58, ptr null, ptr null, i32 0, i32 0)
  br label %bb18
bb18:
  %t59 = load i32, ptr %t7
  %t60 = getelementptr [54 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t59, ptr %t60, ptr null, ptr null, i32 0, i32 0)
  br label %bb19
bb19:
  %t61 = load i32, ptr %t7
  %t62 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t61, ptr %t62, ptr null, ptr null, i32 0, i32 0)
  br label %bb20
bb20:
  %t63 = load i32, ptr %t7
  %t64 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t63, ptr %t64, ptr null, ptr null, i32 0, i32 0)
  br label %bb21
bb21:
  store i32 103, ptr %t12
  %t65 = load i32, ptr %t11
  %t66 = icmp slt i32 %t65, 0
  br i1 %t66, label %L31030, label %arith_if_zero0
arith_if_zero0:
  %t67 = icmp eq i32 %t65, 0
  br i1 %t67, label %L1030, label %L31030
L1030:
  br label %bb24
bb24:
  br label %do_prelude1
do_prelude1:
  store i32 1, ptr %t13
  %t68 = icmp sle i32 1, 3
  %t69 = icmp ne i32 1, 0
  br i1 %t69, label %do_trip_range4, label %do_trip_zero_step5
do_trip_zero_step5:
  %t70 = getelementptr [5 x i8], ptr @str8, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t70, i32 102, i32 7)
  %t71 = getelementptr [5 x i8], ptr @str9, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t71)
  call void @llvm.trap()
  unreachable
do_trip_range4:
  br i1 %t68, label %do_trip_calc2, label %do_trip_empty3
do_trip_calc2:
  %t72 = sub i32 3, 1
  %t73 = add i32 %t72, 1
  %t74 = sdiv i32 %t73, 1
  %t75 = sext i32 %t74 to i64
  br label %do_trip_done6
do_trip_empty3:
  br label %do_trip_done6
do_trip_done6:
  %t76 = phi i64 [ %t75, %do_trip_calc2 ], [ 0, %do_trip_empty3 ]
  br label %do_test7
do_test7:
  %t77 = phi i64 [ 0, %do_trip_done6 ], [ %t78, %do_inc8 ]
  %t79 = icmp slt i64 %t77, %t76
  br i1 %t79, label %bb25, label %bb27
bb25:
  %t80 = load i32, ptr %t13
  %t81 = sext i32 %t80 to i64
  %t82 = sub i64 %t81, 1
  %t83 = mul i64 %t82, 1
  %t84 = add i64 0, %t83
  %t85 = getelementptr i32, ptr %t21, i64 %t84
  %t86 = load i32, ptr %t13
  store i32 %t86, ptr %t85
  br label %L1
L1:
  br label %do_inc8
do_inc8:
  %t87 = load i32, ptr %t13
  %t88 = add i32 %t87, 1
  store i32 %t88, ptr %t13
  %t78 = add i64 %t77, 1
  br label %do_test7
bb27:
  br label %L41030
L31030:
  %t89 = load i32, ptr %t10
  %t90 = add i32 %t89, 1
  store i32 %t90, ptr %t10
  br label %bb29
bb29:
  %t91 = load i32, ptr %t7
  %t92 = load i32, ptr %t12
  %t93 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t94 = alloca i32, i32 1
  %t95 = getelementptr i32, ptr %t94, i32 0
  store i32 %t92, ptr %t95
  %t96 = alloca ptr, i32 1
  %t97 = getelementptr ptr, ptr %t96, i32 0
  store ptr %t95, ptr %t97
  %t98 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t91, ptr %t93, ptr %t96, ptr %t98, i32 1, i32 0)
  br label %bb30
bb30:
  %t99 = load i32, ptr %t11
  %t100 = icmp slt i32 %t99, 0
  br i1 %t100, label %L41030, label %arith_if_zero9
arith_if_zero9:
  %t101 = icmp eq i32 %t99, 0
  br i1 %t101, label %L1041, label %L41030
L41030:
  %t102 = sext i32 2 to i64
  %t103 = sub i64 %t102, 1
  %t104 = mul i64 %t103, 1
  %t105 = add i64 0, %t104
  %t106 = getelementptr i32, ptr %t21, i64 %t105
  %t107 = load i32, ptr %t106
  %t108 = sub i32 %t107, 2
  %t109 = icmp slt i32 %t108, 0
  br i1 %t109, label %L21030, label %arith_if_zero10
arith_if_zero10:
  %t110 = icmp eq i32 %t108, 0
  br i1 %t110, label %L11030, label %L21030
L11030:
  %t111 = load i32, ptr %t8
  %t112 = add i32 %t111, 1
  store i32 %t112, ptr %t8
  br label %bb33
bb33:
  %t113 = load i32, ptr %t7
  %t114 = load i32, ptr %t12
  %t115 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t116 = alloca i32, i32 1
  %t117 = getelementptr i32, ptr %t116, i32 0
  store i32 %t114, ptr %t117
  %t118 = alloca ptr, i32 1
  %t119 = getelementptr ptr, ptr %t118, i32 0
  store ptr %t117, ptr %t119
  %t120 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t113, ptr %t115, ptr %t118, ptr %t120, i32 1, i32 0)
  br label %bb34
bb34:
  br label %L1041
L21030:
  %t121 = load i32, ptr %t9
  %t122 = add i32 %t121, 1
  store i32 %t122, ptr %t9
  br label %bb36
bb36:
  %t123 = sext i32 2 to i64
  %t124 = sub i64 %t123, 1
  %t125 = mul i64 %t124, 1
  %t126 = add i64 0, %t125
  %t127 = getelementptr i32, ptr %t21, i64 %t126
  %t128 = load i32, ptr %t127
  store i32 %t128, ptr %t14
  store i32 2, ptr %t15
  %t129 = load i32, ptr %t7
  %t130 = load i32, ptr %t12
  %t131 = load i32, ptr %t14
  %t132 = load i32, ptr %t15
  %t133 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t134 = alloca i32, i32 3
  %t135 = getelementptr i32, ptr %t134, i32 0
  store i32 %t130, ptr %t135
  %t136 = getelementptr i32, ptr %t134, i32 1
  store i32 %t131, ptr %t136
  %t137 = getelementptr i32, ptr %t134, i32 2
  store i32 %t132, ptr %t137
  %t138 = alloca ptr, i32 3
  %t139 = getelementptr ptr, ptr %t138, i32 0
  store ptr %t135, ptr %t139
  %t140 = getelementptr ptr, ptr %t138, i32 1
  store ptr %t136, ptr %t140
  %t141 = getelementptr ptr, ptr %t138, i32 2
  store ptr %t137, ptr %t141
  %t142 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t129, ptr %t133, ptr %t138, ptr %t142, i32 3, i32 0)
  br label %L1041
L1041:
  br label %bb40
bb40:
  store i32 104, ptr %t12
  %t143 = load i32, ptr %t11
  %t144 = icmp slt i32 %t143, 0
  br i1 %t144, label %L31040, label %arith_if_zero11
arith_if_zero11:
  %t145 = icmp eq i32 %t143, 0
  br i1 %t145, label %L1040, label %L31040
L1040:
  br label %bb43
bb43:
  store i32 2, ptr %t2
  %t146 = load i32, ptr %t2
  %t147 = sdiv i32 1, %t146
  %t148 = sitofp i32 %t147 to float
  store float %t148, ptr %t16
  %t149 = load float, ptr %t16
  %t150 = fmul float %t149, 2.0e0
  %t151 = fptosi float %t150 to i32
  store i32 %t151, ptr %t17
  br label %L41040
L31040:
  %t152 = load i32, ptr %t10
  %t153 = add i32 %t152, 1
  store i32 %t153, ptr %t10
  br label %bb48
bb48:
  %t154 = load i32, ptr %t7
  %t155 = load i32, ptr %t12
  %t156 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t157 = alloca i32, i32 1
  %t158 = getelementptr i32, ptr %t157, i32 0
  store i32 %t155, ptr %t158
  %t159 = alloca ptr, i32 1
  %t160 = getelementptr ptr, ptr %t159, i32 0
  store ptr %t158, ptr %t160
  %t161 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t154, ptr %t156, ptr %t159, ptr %t161, i32 1, i32 0)
  br label %bb49
bb49:
  %t162 = load i32, ptr %t11
  %t163 = icmp slt i32 %t162, 0
  br i1 %t163, label %L41040, label %arith_if_zero12
arith_if_zero12:
  %t164 = icmp eq i32 %t162, 0
  br i1 %t164, label %L1051, label %L41040
L41040:
  %t165 = load i32, ptr %t17
  %t166 = sub i32 %t165, 0
  %t167 = icmp slt i32 %t166, 0
  br i1 %t167, label %L21040, label %arith_if_zero13
arith_if_zero13:
  %t168 = icmp eq i32 %t166, 0
  br i1 %t168, label %L11040, label %L21040
L11040:
  %t169 = load i32, ptr %t8
  %t170 = add i32 %t169, 1
  store i32 %t170, ptr %t8
  br label %bb52
bb52:
  %t171 = load i32, ptr %t7
  %t172 = load i32, ptr %t12
  %t173 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t174 = alloca i32, i32 1
  %t175 = getelementptr i32, ptr %t174, i32 0
  store i32 %t172, ptr %t175
  %t176 = alloca ptr, i32 1
  %t177 = getelementptr ptr, ptr %t176, i32 0
  store ptr %t175, ptr %t177
  %t178 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t171, ptr %t173, ptr %t176, ptr %t178, i32 1, i32 0)
  br label %bb53
bb53:
  br label %L1051
L21040:
  %t179 = load i32, ptr %t9
  %t180 = add i32 %t179, 1
  store i32 %t180, ptr %t9
  br label %bb55
bb55:
  %t181 = load i32, ptr %t17
  store i32 %t181, ptr %t14
  store i32 0, ptr %t15
  %t182 = load i32, ptr %t7
  %t183 = load i32, ptr %t12
  %t184 = load i32, ptr %t14
  %t185 = load i32, ptr %t15
  %t186 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t187 = alloca i32, i32 3
  %t188 = getelementptr i32, ptr %t187, i32 0
  store i32 %t183, ptr %t188
  %t189 = getelementptr i32, ptr %t187, i32 1
  store i32 %t184, ptr %t189
  %t190 = getelementptr i32, ptr %t187, i32 2
  store i32 %t185, ptr %t190
  %t191 = alloca ptr, i32 3
  %t192 = getelementptr ptr, ptr %t191, i32 0
  store ptr %t188, ptr %t192
  %t193 = getelementptr ptr, ptr %t191, i32 1
  store ptr %t189, ptr %t193
  %t194 = getelementptr ptr, ptr %t191, i32 2
  store ptr %t190, ptr %t194
  %t195 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t182, ptr %t186, ptr %t191, ptr %t195, i32 3, i32 0)
  br label %L1051
L1051:
  br label %bb59
bb59:
  store i32 105, ptr %t12
  %t196 = load i32, ptr %t11
  %t197 = icmp slt i32 %t196, 0
  br i1 %t197, label %L31050, label %arith_if_zero14
arith_if_zero14:
  %t198 = icmp eq i32 %t196, 0
  br i1 %t198, label %L1050, label %L31050
L1050:
  br label %bb62
bb62:
  store float 5.0e-1, ptr %t3
  %t199 = load float, ptr %t3
  %t200 = fmul float %t199, 2.0e0
  store float %t200, ptr %t18
  %t201 = load float, ptr %t18
  %t202 = fadd float %t201, 3.0000001192092896e-1
  %t203 = fptosi float %t202 to i32
  store i32 %t203, ptr %t19
  br label %L41050
L31050:
  %t204 = load i32, ptr %t10
  %t205 = add i32 %t204, 1
  store i32 %t205, ptr %t10
  br label %bb67
bb67:
  %t206 = load i32, ptr %t7
  %t207 = load i32, ptr %t12
  %t208 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t209 = alloca i32, i32 1
  %t210 = getelementptr i32, ptr %t209, i32 0
  store i32 %t207, ptr %t210
  %t211 = alloca ptr, i32 1
  %t212 = getelementptr ptr, ptr %t211, i32 0
  store ptr %t210, ptr %t212
  %t213 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t206, ptr %t208, ptr %t211, ptr %t213, i32 1, i32 0)
  br label %bb68
bb68:
  %t214 = load i32, ptr %t11
  %t215 = icmp slt i32 %t214, 0
  br i1 %t215, label %L41050, label %arith_if_zero15
arith_if_zero15:
  %t216 = icmp eq i32 %t214, 0
  br i1 %t216, label %L1061, label %L41050
L41050:
  %t217 = load i32, ptr %t19
  %t218 = sub i32 %t217, 1
  %t219 = icmp slt i32 %t218, 0
  br i1 %t219, label %L21050, label %arith_if_zero16
arith_if_zero16:
  %t220 = icmp eq i32 %t218, 0
  br i1 %t220, label %L11050, label %L21050
L11050:
  %t221 = load i32, ptr %t8
  %t222 = add i32 %t221, 1
  store i32 %t222, ptr %t8
  br label %bb71
bb71:
  %t223 = load i32, ptr %t7
  %t224 = load i32, ptr %t12
  %t225 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t226 = alloca i32, i32 1
  %t227 = getelementptr i32, ptr %t226, i32 0
  store i32 %t224, ptr %t227
  %t228 = alloca ptr, i32 1
  %t229 = getelementptr ptr, ptr %t228, i32 0
  store ptr %t227, ptr %t229
  %t230 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t223, ptr %t225, ptr %t228, ptr %t230, i32 1, i32 0)
  br label %bb72
bb72:
  br label %L1061
L21050:
  %t231 = load i32, ptr %t9
  %t232 = add i32 %t231, 1
  store i32 %t232, ptr %t9
  br label %bb74
bb74:
  %t233 = load i32, ptr %t19
  store i32 %t233, ptr %t14
  store i32 1, ptr %t15
  %t234 = load i32, ptr %t7
  %t235 = load i32, ptr %t12
  %t236 = load i32, ptr %t14
  %t237 = load i32, ptr %t15
  %t238 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t239 = alloca i32, i32 3
  %t240 = getelementptr i32, ptr %t239, i32 0
  store i32 %t235, ptr %t240
  %t241 = getelementptr i32, ptr %t239, i32 1
  store i32 %t236, ptr %t241
  %t242 = getelementptr i32, ptr %t239, i32 2
  store i32 %t237, ptr %t242
  %t243 = alloca ptr, i32 3
  %t244 = getelementptr ptr, ptr %t243, i32 0
  store ptr %t240, ptr %t244
  %t245 = getelementptr ptr, ptr %t243, i32 1
  store ptr %t241, ptr %t245
  %t246 = getelementptr ptr, ptr %t243, i32 2
  store ptr %t242, ptr %t246
  %t247 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t234, ptr %t238, ptr %t243, ptr %t247, i32 3, i32 0)
  br label %L1061
L1061:
  br label %bb78
bb78:
  store i32 106, ptr %t12
  %t248 = load i32, ptr %t11
  %t249 = icmp slt i32 %t248, 0
  br i1 %t249, label %L31060, label %arith_if_zero17
arith_if_zero17:
  %t250 = icmp eq i32 %t248, 0
  br i1 %t250, label %L1060, label %L31060
L1060:
  br label %bb81
bb81:
  %t251 = zext i1 1 to i32
  store i32 %t251, ptr %t4
  br label %L41060
L31060:
  %t252 = load i32, ptr %t10
  %t253 = add i32 %t252, 1
  store i32 %t253, ptr %t10
  br label %bb84
bb84:
  %t254 = load i32, ptr %t7
  %t255 = load i32, ptr %t12
  %t256 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t257 = alloca i32, i32 1
  %t258 = getelementptr i32, ptr %t257, i32 0
  store i32 %t255, ptr %t258
  %t259 = alloca ptr, i32 1
  %t260 = getelementptr ptr, ptr %t259, i32 0
  store ptr %t258, ptr %t260
  %t261 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t254, ptr %t256, ptr %t259, ptr %t261, i32 1, i32 0)
  br label %bb85
bb85:
  %t262 = load i32, ptr %t11
  %t263 = icmp slt i32 %t262, 0
  br i1 %t263, label %L41060, label %arith_if_zero18
arith_if_zero18:
  %t264 = icmp eq i32 %t262, 0
  br i1 %t264, label %L1071, label %L41060
L41060:
  %t265 = load i32, ptr %t11
  %t266 = icmp slt i32 %t265, 0
  br i1 %t266, label %L21060, label %arith_if_zero19
arith_if_zero19:
  %t267 = icmp eq i32 %t265, 0
  br i1 %t267, label %L11060, label %L21060
L11060:
  %t268 = load i32, ptr %t8
  %t269 = add i32 %t268, 1
  store i32 %t269, ptr %t8
  br label %bb88
bb88:
  %t270 = load i32, ptr %t7
  %t271 = load i32, ptr %t12
  %t272 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t273 = alloca i32, i32 1
  %t274 = getelementptr i32, ptr %t273, i32 0
  store i32 %t271, ptr %t274
  %t275 = alloca ptr, i32 1
  %t276 = getelementptr ptr, ptr %t275, i32 0
  store ptr %t274, ptr %t276
  %t277 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t270, ptr %t272, ptr %t275, ptr %t277, i32 1, i32 0)
  br label %bb89
bb89:
  br label %L1071
L21060:
  %t278 = load i32, ptr %t9
  %t279 = add i32 %t278, 1
  store i32 %t279, ptr %t9
  br label %bb91
bb91:
  %t280 = load i32, ptr %t7
  %t281 = load i32, ptr %t12
  %t282 = load i32, ptr %t14
  %t283 = load i32, ptr %t15
  %t284 = getelementptr [61 x i8], ptr @str15, i32 0, i32 0
  %t285 = alloca i32, i32 3
  %t286 = getelementptr i32, ptr %t285, i32 0
  store i32 %t281, ptr %t286
  %t287 = getelementptr i32, ptr %t285, i32 1
  store i32 %t282, ptr %t287
  %t288 = getelementptr i32, ptr %t285, i32 2
  store i32 %t283, ptr %t288
  %t289 = alloca ptr, i32 3
  %t290 = getelementptr ptr, ptr %t289, i32 0
  store ptr %t286, ptr %t290
  %t291 = getelementptr ptr, ptr %t289, i32 1
  store ptr %t287, ptr %t291
  %t292 = getelementptr ptr, ptr %t289, i32 2
  store ptr %t288, ptr %t292
  %t293 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t280, ptr %t284, ptr %t289, ptr %t293, i32 3, i32 0)
  br label %L1071
L1071:
  br label %bb93
bb93:
  store i32 107, ptr %t12
  %t294 = load i32, ptr %t11
  %t295 = icmp slt i32 %t294, 0
  br i1 %t295, label %L31070, label %arith_if_zero20
arith_if_zero20:
  %t296 = icmp eq i32 %t294, 0
  br i1 %t296, label %L1070, label %L31070
L1070:
  br label %bb96
bb96:
  %t297 = zext i1 0 to i32
  store i32 %t297, ptr %t5
  br label %L41070
L31070:
  %t298 = load i32, ptr %t10
  %t299 = add i32 %t298, 1
  store i32 %t299, ptr %t10
  br label %bb99
bb99:
  %t300 = load i32, ptr %t7
  %t301 = load i32, ptr %t12
  %t302 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t303 = alloca i32, i32 1
  %t304 = getelementptr i32, ptr %t303, i32 0
  store i32 %t301, ptr %t304
  %t305 = alloca ptr, i32 1
  %t306 = getelementptr ptr, ptr %t305, i32 0
  store ptr %t304, ptr %t306
  %t307 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t300, ptr %t302, ptr %t305, ptr %t307, i32 1, i32 0)
  br label %bb100
bb100:
  %t308 = load i32, ptr %t11
  %t309 = icmp slt i32 %t308, 0
  br i1 %t309, label %L41070, label %arith_if_zero21
arith_if_zero21:
  %t310 = icmp eq i32 %t308, 0
  br i1 %t310, label %L1081, label %L41070
L41070:
  %t311 = load i32, ptr %t11
  %t312 = icmp slt i32 %t311, 0
  br i1 %t312, label %L21070, label %arith_if_zero22
arith_if_zero22:
  %t313 = icmp eq i32 %t311, 0
  br i1 %t313, label %L11070, label %L21070
L11070:
  %t314 = load i32, ptr %t8
  %t315 = add i32 %t314, 1
  store i32 %t315, ptr %t8
  br label %bb103
bb103:
  %t316 = load i32, ptr %t7
  %t317 = load i32, ptr %t12
  %t318 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t319 = alloca i32, i32 1
  %t320 = getelementptr i32, ptr %t319, i32 0
  store i32 %t317, ptr %t320
  %t321 = alloca ptr, i32 1
  %t322 = getelementptr ptr, ptr %t321, i32 0
  store ptr %t320, ptr %t322
  %t323 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t316, ptr %t318, ptr %t321, ptr %t323, i32 1, i32 0)
  br label %bb104
bb104:
  br label %L1081
L21070:
  %t324 = load i32, ptr %t9
  %t325 = add i32 %t324, 1
  store i32 %t325, ptr %t9
  br label %bb106
bb106:
  %t326 = load i32, ptr %t7
  %t327 = load i32, ptr %t12
  %t328 = load i32, ptr %t14
  %t329 = load i32, ptr %t15
  %t330 = getelementptr [61 x i8], ptr @str15, i32 0, i32 0
  %t331 = alloca i32, i32 3
  %t332 = getelementptr i32, ptr %t331, i32 0
  store i32 %t327, ptr %t332
  %t333 = getelementptr i32, ptr %t331, i32 1
  store i32 %t328, ptr %t333
  %t334 = getelementptr i32, ptr %t331, i32 2
  store i32 %t329, ptr %t334
  %t335 = alloca ptr, i32 3
  %t336 = getelementptr ptr, ptr %t335, i32 0
  store ptr %t332, ptr %t336
  %t337 = getelementptr ptr, ptr %t335, i32 1
  store ptr %t333, ptr %t337
  %t338 = getelementptr ptr, ptr %t335, i32 2
  store ptr %t334, ptr %t338
  %t339 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t326, ptr %t330, ptr %t335, ptr %t339, i32 3, i32 0)
  br label %L1081
L1081:
  br label %bb108
bb108:
  store i32 108, ptr %t12
  %t340 = load i32, ptr %t11
  %t341 = icmp slt i32 %t340, 0
  br i1 %t341, label %L31080, label %arith_if_zero23
arith_if_zero23:
  %t342 = icmp eq i32 %t340, 0
  br i1 %t342, label %L1080, label %L31080
L1080:
  br label %bb111
bb111:
  %t343 = sext i32 3 to i64
  %t344 = sub i64 %t343, 1
  %t345 = mul i64 %t344, 1
  %t346 = add i64 0, %t345
  %t347 = getelementptr i32, ptr %t21, i64 %t346
  store i32 4, ptr %t347
  br label %L41080
L31080:
  %t348 = load i32, ptr %t10
  %t349 = add i32 %t348, 1
  store i32 %t349, ptr %t10
  br label %bb114
bb114:
  %t350 = load i32, ptr %t7
  %t351 = load i32, ptr %t12
  %t352 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t353 = alloca i32, i32 1
  %t354 = getelementptr i32, ptr %t353, i32 0
  store i32 %t351, ptr %t354
  %t355 = alloca ptr, i32 1
  %t356 = getelementptr ptr, ptr %t355, i32 0
  store ptr %t354, ptr %t356
  %t357 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t350, ptr %t352, ptr %t355, ptr %t357, i32 1, i32 0)
  br label %bb115
bb115:
  %t358 = load i32, ptr %t11
  %t359 = icmp slt i32 %t358, 0
  br i1 %t359, label %L41080, label %arith_if_zero24
arith_if_zero24:
  %t360 = icmp eq i32 %t358, 0
  br i1 %t360, label %L1091, label %L41080
L41080:
  %t361 = sext i32 3 to i64
  %t362 = sub i64 %t361, 1
  %t363 = mul i64 %t362, 1
  %t364 = add i64 0, %t363
  %t365 = getelementptr i32, ptr %t21, i64 %t364
  %t366 = load i32, ptr %t365
  %t367 = sub i32 %t366, 4
  %t368 = icmp slt i32 %t367, 0
  br i1 %t368, label %L21080, label %arith_if_zero25
arith_if_zero25:
  %t369 = icmp eq i32 %t367, 0
  br i1 %t369, label %L11080, label %L21080
L11080:
  %t370 = load i32, ptr %t8
  %t371 = add i32 %t370, 1
  store i32 %t371, ptr %t8
  br label %bb118
bb118:
  %t372 = load i32, ptr %t7
  %t373 = load i32, ptr %t12
  %t374 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t375 = alloca i32, i32 1
  %t376 = getelementptr i32, ptr %t375, i32 0
  store i32 %t373, ptr %t376
  %t377 = alloca ptr, i32 1
  %t378 = getelementptr ptr, ptr %t377, i32 0
  store ptr %t376, ptr %t378
  %t379 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t372, ptr %t374, ptr %t377, ptr %t379, i32 1, i32 0)
  br label %bb119
bb119:
  br label %L1091
L21080:
  %t380 = load i32, ptr %t9
  %t381 = add i32 %t380, 1
  store i32 %t381, ptr %t9
  br label %bb121
bb121:
  %t382 = sext i32 3 to i64
  %t383 = sub i64 %t382, 1
  %t384 = mul i64 %t383, 1
  %t385 = add i64 0, %t384
  %t386 = getelementptr i32, ptr %t21, i64 %t385
  %t387 = load i32, ptr %t386
  store i32 %t387, ptr %t14
  store i32 4, ptr %t15
  %t388 = load i32, ptr %t7
  %t389 = load i32, ptr %t12
  %t390 = load i32, ptr %t14
  %t391 = load i32, ptr %t15
  %t392 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t393 = alloca i32, i32 3
  %t394 = getelementptr i32, ptr %t393, i32 0
  store i32 %t389, ptr %t394
  %t395 = getelementptr i32, ptr %t393, i32 1
  store i32 %t390, ptr %t395
  %t396 = getelementptr i32, ptr %t393, i32 2
  store i32 %t391, ptr %t396
  %t397 = alloca ptr, i32 3
  %t398 = getelementptr ptr, ptr %t397, i32 0
  store ptr %t394, ptr %t398
  %t399 = getelementptr ptr, ptr %t397, i32 1
  store ptr %t395, ptr %t399
  %t400 = getelementptr ptr, ptr %t397, i32 2
  store ptr %t396, ptr %t400
  %t401 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t388, ptr %t392, ptr %t397, ptr %t401, i32 3, i32 0)
  br label %L1091
L1091:
  br label %bb125
bb125:
  store i32 109, ptr %t12
  %t402 = load i32, ptr %t11
  %t403 = icmp slt i32 %t402, 0
  br i1 %t403, label %L31090, label %arith_if_zero26
arith_if_zero26:
  %t404 = icmp eq i32 %t402, 0
  br i1 %t404, label %L1090, label %L31090
L1090:
  br label %bb128
bb128:
  %t405 = sext i32 1 to i64
  %t406 = sub i64 %t405, 1
  %t407 = mul i64 %t406, 1
  %t408 = add i64 0, %t407
  %t409 = getelementptr i32, ptr %t1, i64 %t408
  %t410 = load i32, ptr %t409
  %t411 = sext i32 2 to i64
  %t412 = sub i64 %t411, 1
  %t413 = mul i64 %t412, 1
  %t414 = add i64 0, %t413
  %t415 = getelementptr i32, ptr %t1, i64 %t414
  %t416 = load i32, ptr %t415
  %t417 = add i32 %t410, %t416
  %t418 = sext i32 3 to i64
  %t419 = sub i64 %t418, 1
  %t420 = mul i64 %t419, 1
  %t421 = add i64 0, %t420
  %t422 = getelementptr i32, ptr %t1, i64 %t421
  %t423 = load i32, ptr %t422
  %t424 = add i32 %t417, %t423
  store i32 %t424, ptr %t20
  br label %L41090
L31090:
  %t425 = load i32, ptr %t10
  %t426 = add i32 %t425, 1
  store i32 %t426, ptr %t10
  br label %bb131
bb131:
  %t427 = load i32, ptr %t7
  %t428 = load i32, ptr %t12
  %t429 = getelementptr [24 x i8], ptr @str10, i32 0, i32 0
  %t430 = alloca i32, i32 1
  %t431 = getelementptr i32, ptr %t430, i32 0
  store i32 %t428, ptr %t431
  %t432 = alloca ptr, i32 1
  %t433 = getelementptr ptr, ptr %t432, i32 0
  store ptr %t431, ptr %t433
  %t434 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t427, ptr %t429, ptr %t432, ptr %t434, i32 1, i32 0)
  br label %bb132
bb132:
  %t435 = load i32, ptr %t11
  %t436 = icmp slt i32 %t435, 0
  br i1 %t436, label %L41090, label %arith_if_zero27
arith_if_zero27:
  %t437 = icmp eq i32 %t435, 0
  br i1 %t437, label %L1101, label %L41090
L41090:
  %t438 = load i32, ptr %t20
  %t439 = sub i32 %t438, 9
  %t440 = icmp slt i32 %t439, 0
  br i1 %t440, label %L21090, label %arith_if_zero28
arith_if_zero28:
  %t441 = icmp eq i32 %t439, 0
  br i1 %t441, label %L11090, label %L21090
L11090:
  %t442 = load i32, ptr %t8
  %t443 = add i32 %t442, 1
  store i32 %t443, ptr %t8
  br label %bb135
bb135:
  %t444 = load i32, ptr %t7
  %t445 = load i32, ptr %t12
  %t446 = getelementptr [21 x i8], ptr @str12, i32 0, i32 0
  %t447 = alloca i32, i32 1
  %t448 = getelementptr i32, ptr %t447, i32 0
  store i32 %t445, ptr %t448
  %t449 = alloca ptr, i32 1
  %t450 = getelementptr ptr, ptr %t449, i32 0
  store ptr %t448, ptr %t450
  %t451 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t444, ptr %t446, ptr %t449, ptr %t451, i32 1, i32 0)
  br label %bb136
bb136:
  br label %L1101
L21090:
  %t452 = load i32, ptr %t9
  %t453 = add i32 %t452, 1
  store i32 %t453, ptr %t9
  br label %bb138
bb138:
  %t454 = load i32, ptr %t20
  store i32 %t454, ptr %t14
  store i32 9, ptr %t15
  %t455 = load i32, ptr %t7
  %t456 = load i32, ptr %t12
  %t457 = load i32, ptr %t14
  %t458 = load i32, ptr %t15
  %t459 = getelementptr [46 x i8], ptr @str13, i32 0, i32 0
  %t460 = alloca i32, i32 3
  %t461 = getelementptr i32, ptr %t460, i32 0
  store i32 %t456, ptr %t461
  %t462 = getelementptr i32, ptr %t460, i32 1
  store i32 %t457, ptr %t462
  %t463 = getelementptr i32, ptr %t460, i32 2
  store i32 %t458, ptr %t463
  %t464 = alloca ptr, i32 3
  %t465 = getelementptr ptr, ptr %t464, i32 0
  store ptr %t461, ptr %t465
  %t466 = getelementptr ptr, ptr %t464, i32 1
  store ptr %t462, ptr %t466
  %t467 = getelementptr ptr, ptr %t464, i32 2
  store ptr %t463, ptr %t467
  %t468 = getelementptr [4 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t455, ptr %t459, ptr %t464, ptr %t468, i32 3, i32 0)
  br label %L1101
L1101:
  br label %L99999
L99999:
  br label %bb143
bb143:
  %t469 = load i32, ptr %t7
  %t470 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t469, ptr %t470, ptr null, ptr null, i32 0, i32 0)
  br label %bb144
bb144:
  %t471 = load i32, ptr %t7
  %t472 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t471, ptr %t472, ptr null, ptr null, i32 0, i32 0)
  br label %bb145
bb145:
  %t473 = load i32, ptr %t7
  %t474 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t473, ptr %t474, ptr null, ptr null, i32 0, i32 0)
  br label %bb146
bb146:
  %t475 = load i32, ptr %t7
  %t476 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t475, ptr %t476, ptr null, ptr null, i32 0, i32 0)
  br label %bb147
bb147:
  %t477 = load i32, ptr %t7
  %t478 = getelementptr [43 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t477, ptr %t478, ptr null, ptr null, i32 0, i32 0)
  br label %bb148
bb148:
  %t479 = load i32, ptr %t7
  %t480 = getelementptr [3 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t479, ptr %t480, ptr null, ptr null, i32 0, i32 0)
  br label %bb149
bb149:
  %t481 = load i32, ptr %t7
  %t482 = load i32, ptr %t9
  %t483 = getelementptr [40 x i8], ptr @str17, i32 0, i32 0
  %t484 = alloca i32, i32 1
  %t485 = getelementptr i32, ptr %t484, i32 0
  store i32 %t482, ptr %t485
  %t486 = alloca ptr, i32 1
  %t487 = getelementptr ptr, ptr %t486, i32 0
  store ptr %t485, ptr %t487
  %t488 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t481, ptr %t483, ptr %t486, ptr %t488, i32 1, i32 0)
  br label %bb150
bb150:
  %t489 = load i32, ptr %t7
  %t490 = load i32, ptr %t8
  %t491 = getelementptr [34 x i8], ptr @str18, i32 0, i32 0
  %t492 = alloca i32, i32 1
  %t493 = getelementptr i32, ptr %t492, i32 0
  store i32 %t490, ptr %t493
  %t494 = alloca ptr, i32 1
  %t495 = getelementptr ptr, ptr %t494, i32 0
  store ptr %t493, ptr %t495
  %t496 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t489, ptr %t491, ptr %t494, ptr %t496, i32 1, i32 0)
  br label %bb151
bb151:
  %t497 = load i32, ptr %t7
  %t498 = load i32, ptr %t10
  %t499 = getelementptr [35 x i8], ptr @str19, i32 0, i32 0
  %t500 = alloca i32, i32 1
  %t501 = getelementptr i32, ptr %t500, i32 0
  store i32 %t498, ptr %t501
  %t502 = alloca ptr, i32 1
  %t503 = getelementptr ptr, ptr %t502, i32 0
  store ptr %t501, ptr %t503
  %t504 = getelementptr [2 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t497, ptr %t499, ptr %t502, ptr %t504, i32 1, i32 0)
  br label %bb152
bb152:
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
@str8 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM011.f\00", align 1
@str9 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str10 = private unnamed_addr constant [24 x i8] c"     %5d       DELETED\0A\00", align 1
@str11 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str12 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str13 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str14 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str15 = private unnamed_addr constant [61 x i8] c"     %5d       FAIL\0A     %5d       FAIL\0A     %5d       FAIL\0A\00", align 1
@str16 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM011\0A\00", align 1
@str17 = private unnamed_addr constant [40 x i8] c"                %5d ERRORS ENCOUNTERED\0A\00", align 1
@str18 = private unnamed_addr constant [34 x i8] c"                %5d TESTS PASSED\0A\00", align 1
@str19 = private unnamed_addr constant [35 x i8] c"                %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm011_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @llvm.trap()
declare void @col6forge_stop_report(i32, i32, ptr, i32)
