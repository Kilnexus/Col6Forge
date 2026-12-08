; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM401.f"
@fmt_fm401_80052 = private unnamed_addr constant [55 x i8] c"     TESTS 001 THROUGH 007 MUST BE VISUALLY VERIFIED.\0A\00", align 1
@fmt_fm401_80054 = private unnamed_addr constant [59 x i8] c" IMMEDIATELY FOLLOWING THIS NARRATIVE IS A REFERENCE LINE\0A\00", align 1
@fmt_fm401_80056 = private unnamed_addr constant [55 x i8] c" OF THE FORM '123456 ...'.   THE REFERENCE LINE IS TO\0A\00", align 1
@fmt_fm401_80058 = private unnamed_addr constant [52 x i8] c" AID IN THE VISUAL VERIFICATION OF THE TESTS.  FOR\0A\00", align 1
@fmt_fm401_80062 = private unnamed_addr constant [53 x i8] c" THE OUTPUT TO BE CORRECT THE DATA VALUES DISPLAYED\0A\00", align 1
@fmt_fm401_80064 = private unnamed_addr constant [57 x i8] c" IN THE COMPUTED COLUMN MUST MATCH THAT IN THE CORRECT \0A\00", align 1
@fmt_fm401_80066 = private unnamed_addr constant [47 x i8] c" COLUMN IN BOTH VALUE AND CHARACTER POSITION.\0A\00", align 1
@fmt_fm401_80072 = private unnamed_addr constant [54 x i8] c" REFERENCE LINE     -      1234567890     1234567890\0A\00", align 1
@fmt_fm401_12 = private unnamed_addr constant [54 x i8] c"     %5d                          %1c              T\0A\00", align 1
@fmt_fm401_22 = private unnamed_addr constant [54 x i8] c"     %5d                          %1c              T\0A\00", align 1
@fmt_fm401_32 = private unnamed_addr constant [46 x i8] c"     %5d                 %10c              T\0A\00", align 1
@fmt_fm401_42 = private unnamed_addr constant [54 x i8] c"     %5d                          %1c              F\0A\00", align 1
@fmt_fm401_52 = private unnamed_addr constant [46 x i8] c"     %5d                 %10c              F\0A\00", align 1
@fmt_fm401_62 = private unnamed_addr constant [62 x i8] c"     %5d                      %1c%1c%1c%1c%1c          TFFFT\0A\00", align 1
@fmt_fm401_72 = private unnamed_addr constant [52 x i8] c"     %5d                  %3c%3c%3c        T  F  T\0A\00", align 1
@fmt_fm401_70001 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                          TF\0A\00", align 1
@fmt_fm401_70002 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                 T         F\0A\00", align 1
@fmt_fm401_70003 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                               .TRUE..FALSE.\0A\00", align 1
@fmt_fm401_70004 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                        .T.F\0A\00", align 1
@fmt_fm401_70005 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                    .T    .F\0A\00", align 1
@fmt_fm401_70006 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                      THIS IS ALLOWEDFINALLY\0A\00", align 1
@fmt_fm401_70007 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                TRUE  FALSE \0A\00", align 1
@fmt_fm401_70008 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                          .TIME.    .FIELD. \0A\00", align 1
@fmt_fm401_70009 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d       THIS IS VERY LARGE FIELD FOR INPUT OF LOGICAL VALUES.\0A\00", align 1
@fmt_fm401_70010 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                       TFTFT\0A\00", align 1
@fmt_fm401_70011 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                               T   T   F   F\0A\00", align 1
@fmt_fm401_70012 = private unnamed_addr constant [78 x i8] c"%3d%2d%4d%3d%4d%4d                                                       %5c\0A\00", align 1
@fmt_fm401_70013 = private unnamed_addr constant [82 x i8] c"%3d%2d%4d%3d%4d%4d                                                           %1c\0A\00", align 1
@fmt_fm401_70014 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                            \0A\00", align 1
@fmt_fm401_70015 = private unnamed_addr constant [55 x i8] c"   FILE I08 HAS BEEN CREATED AND CONTAINS 141 RECORDS\0A\00", align 1
@fmt_fm401_70016 = private unnamed_addr constant [52 x i8] c" INCORRECT NUMBER OF RECORDS IN FILE - %4d RECORDS\0A\00", align 1
@fmt_fm401_70017 = private unnamed_addr constant [52 x i8] c" WRITTEN BUT 141 RECORDS SHOULD HAVE BEEN WRITTEN.\0A\00", align 1
@fmt_fm401_82 = private unnamed_addr constant [86 x i8] c"                                                                              %1c%1c\0A\00", align 1
@fmt_fm401_102 = private unnamed_addr constant [70 x i8] c"                                                            %10c%10c\0A\00", align 1
@fmt_fm401_122 = private unnamed_addr constant [75 x i8] c"                                                                   %6c%7c\0A\00", align 1
@fmt_fm401_142 = private unnamed_addr constant [84 x i8] c"                                                                            %2c%2c\0A\00", align 1
@fmt_fm401_162 = private unnamed_addr constant [76 x i8] c"                                                                    %6c%6c\0A\00", align 1
@fmt_fm401_182 = private unnamed_addr constant [67 x i8] c"                                                          %15c%7c\0A\00", align 1
@fmt_fm401_202 = private unnamed_addr constant [76 x i8] c"                                                                    %6c%6c\0A\00", align 1
@fmt_fm401_222 = private unnamed_addr constant [70 x i8] c"                                                            %10c%10c\0A\00", align 1
@fmt_fm401_242 = private unnamed_addr constant [33 x i8] c"                           %53c\0A\00", align 1
@fmt_fm401_252 = private unnamed_addr constant [92 x i8] c"                                                                           %1c%1c%1c%1c%1c\0A\00", align 1
@fmt_fm401_262 = private unnamed_addr constant [78 x i8] c"                                                                %4c%4c%4c%4c\0A\00", align 1
@fmt_fm401_272 = private unnamed_addr constant [84 x i8] c"                                                                               %1c\0A\00", align 1
@fmt_fm401_282 = private unnamed_addr constant [84 x i8] c"                                                                               %1c\0A\00", align 1
@fmt_fm401_292 = private unnamed_addr constant [80 x i8] c"                                                                           %5c\0A\00", align 1
@fmt_fm401_90001 = private unnamed_addr constant [32 x i8] c"                         FM401\0A\00", align 1
@fmt_fm401_90000 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM401\0A\00", align 1
@fmt_fm401_80000 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@fmt_fm401_80002 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@fmt_fm401_80010 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@fmt_fm401_80012 = private unnamed_addr constant [40 x i8] c"     %5d       FAIL    %12.5E   %12.5E\0A\00", align 1
@fmt_fm401_80018 = private unnamed_addr constant [32 x i8] c"     %5d       FAIL  %14s %14s\0A\00", align 1
@fmt_fm401_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm401_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm401_90006 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm401_90008 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@fmt_fm401_90010 = private unnamed_addr constant [49 x i8] c"         FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@fmt_fm401_90012 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@fmt_fm401_90014 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@fmt_fm401_90016 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@fmt_fm401_90020 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@fmt_fm401_90022 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@fmt_fm401_90024 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define void @fm401_() {
entry:
  %t0 = alloca i32, i32 5
  %t1 = alloca i32, i32 2
  %t2 = alloca i32, i32 132
  %t3 = alloca i32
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
  %t16 = alloca i32
  %t17 = alloca i32
  %t18 = alloca i32
  %t19 = alloca i32
  %t20 = alloca i32
  %t21 = alloca i32
  %t22 = alloca i32
  %t23 = alloca i32
  %t24 = alloca i32
  br label %bb0
bb0:
  store i32 5, ptr %t3
  store i32 6, ptr %t4
  store i32 0, ptr %t5
  store i32 0, ptr %t6
  store i32 0, ptr %t7
  store i32 0, ptr %t8
  %t25 = load i32, ptr %t4
  %t26 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t25, ptr %t26, ptr null, ptr null, i32 0, i32 0)
  br label %bb7
bb7:
  %t27 = load i32, ptr %t4
  %t28 = getelementptr [47 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t27, ptr %t28, ptr null, ptr null, i32 0, i32 0)
  br label %bb8
bb8:
  %t29 = load i32, ptr %t4
  %t30 = getelementptr [35 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t29, ptr %t30, ptr null, ptr null, i32 0, i32 0)
  br label %bb9
bb9:
  %t31 = load i32, ptr %t4
  %t32 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t31, ptr %t32, ptr null, ptr null, i32 0, i32 0)
  br label %bb10
bb10:
  %t33 = load i32, ptr %t4
  %t34 = getelementptr [49 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t33, ptr %t34, ptr null, ptr null, i32 0, i32 0)
  br label %bb11
bb11:
  %t35 = load i32, ptr %t4
  %t36 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t35, ptr %t36, ptr null, ptr null, i32 0, i32 0)
  br label %bb12
bb12:
  %t37 = load i32, ptr %t4
  %t38 = getelementptr [38 x i8], ptr @str5, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t37, ptr %t38, ptr null, ptr null, i32 0, i32 0)
  br label %bb13
bb13:
  %t39 = load i32, ptr %t4
  %t40 = getelementptr [32 x i8], ptr @str6, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t39, ptr %t40, ptr null, ptr null, i32 0, i32 0)
  br label %bb14
bb14:
  %t41 = load i32, ptr %t4
  %t42 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t41, ptr %t42, ptr null, ptr null, i32 0, i32 0)
  br label %bb15
bb15:
  %t43 = load i32, ptr %t4
  %t44 = getelementptr [54 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t43, ptr %t44, ptr null, ptr null, i32 0, i32 0)
  br label %bb16
bb16:
  %t45 = load i32, ptr %t4
  %t46 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t45, ptr %t46, ptr null, ptr null, i32 0, i32 0)
  br label %bb17
bb17:
  %t47 = load i32, ptr %t4
  %t48 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t47, ptr %t48, ptr null, ptr null, i32 0, i32 0)
  br label %L80052
L80052:
  br label %L80054
L80054:
  br label %L80056
L80056:
  br label %L80058
L80058:
  br label %L80062
L80062:
  br label %L80064
L80064:
  br label %L80066
L80066:
  br label %L80072
L80072:
  br label %bb26
bb26:
  %t49 = load i32, ptr %t4
  %t50 = getelementptr [55 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t49, ptr %t50, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t51 = load i32, ptr %t4
  %t52 = getelementptr [59 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t51, ptr %t52, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t53 = load i32, ptr %t4
  %t54 = getelementptr [55 x i8], ptr @str11, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t53, ptr %t54, ptr null, ptr null, i32 0, i32 0)
  br label %bb29
bb29:
  %t55 = load i32, ptr %t4
  %t56 = getelementptr [52 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t55, ptr %t56, ptr null, ptr null, i32 0, i32 0)
  br label %bb30
bb30:
  %t57 = load i32, ptr %t4
  %t58 = getelementptr [53 x i8], ptr @str13, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t57, ptr %t58, ptr null, ptr null, i32 0, i32 0)
  br label %bb31
bb31:
  %t59 = load i32, ptr %t4
  %t60 = getelementptr [57 x i8], ptr @str14, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t59, ptr %t60, ptr null, ptr null, i32 0, i32 0)
  br label %bb32
bb32:
  %t61 = load i32, ptr %t4
  %t62 = getelementptr [47 x i8], ptr @str15, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t61, ptr %t62, ptr null, ptr null, i32 0, i32 0)
  br label %bb33
bb33:
  %t63 = load i32, ptr %t4
  %t64 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t63, ptr %t64, ptr null, ptr null, i32 0, i32 0)
  br label %bb34
bb34:
  %t65 = load i32, ptr %t4
  %t66 = getelementptr [54 x i8], ptr @str16, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t65, ptr %t66, ptr null, ptr null, i32 0, i32 0)
  br label %bb35
bb35:
  store i32 001, ptr %t9
  %t67 = load i32, ptr %t8
  %t68 = icmp slt i32 %t67, 0
  br i1 %t68, label %L30010, label %arith_if_zero0
arith_if_zero0:
  %t69 = icmp eq i32 %t67, 0
  br i1 %t69, label %L10, label %L30010
L10:
  br label %bb38
bb38:
  %t70 = zext i1 1 to i32
  store i32 %t70, ptr %t10
  br label %L12
L12:
  br label %bb40
bb40:
  %t71 = load i32, ptr %t4
  %t72 = load i32, ptr %t9
  %t73 = load i32, ptr %t9
  %t74 = load i32, ptr %t10
  %t75 = trunc i32 %t74 to i1
  %t76 = select i1 %t75, i32 84, i32 70
  %t77 = getelementptr [54 x i8], ptr @str17, i32 0, i32 0
  %t78 = alloca i32, i32 2
  %t79 = getelementptr i32, ptr %t78, i32 0
  store i32 %t73, ptr %t79
  %t80 = getelementptr i32, ptr %t78, i32 1
  store i32 %t76, ptr %t80
  %t81 = alloca ptr, i32 2
  %t82 = getelementptr ptr, ptr %t81, i32 0
  store ptr %t79, ptr %t82
  %t83 = getelementptr ptr, ptr %t81, i32 1
  store ptr %t80, ptr %t83
  %t84 = getelementptr [3 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t71, ptr %t77, ptr %t81, ptr %t84, i32 2, i32 0)
  br label %bb41
bb41:
  br label %L21
L30010:
  %t85 = load i32, ptr %t7
  %t86 = add i32 %t85, 1
  store i32 %t86, ptr %t7
  br label %bb43
bb43:
  %t87 = load i32, ptr %t4
  %t88 = load i32, ptr %t9
  %t89 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t90 = alloca i32, i32 1
  %t91 = getelementptr i32, ptr %t90, i32 0
  store i32 %t88, ptr %t91
  %t92 = alloca ptr, i32 1
  %t93 = getelementptr ptr, ptr %t92, i32 0
  store ptr %t91, ptr %t93
  %t94 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t87, ptr %t89, ptr %t92, ptr %t94, i32 1, i32 0)
  br label %L21
L21:
  br label %bb45
bb45:
  store i32 002, ptr %t9
  %t95 = load i32, ptr %t8
  %t96 = icmp slt i32 %t95, 0
  br i1 %t96, label %L30020, label %arith_if_zero1
arith_if_zero1:
  %t97 = icmp eq i32 %t95, 0
  br i1 %t97, label %L20, label %L30020
L20:
  br label %bb48
bb48:
  %t98 = sext i32 2 to i64
  %t99 = sub i64 %t98, 1
  %t100 = mul i64 %t99, 1
  %t101 = add i64 0, %t100
  %t102 = getelementptr i32, ptr %t1, i64 %t101
  %t103 = zext i1 1 to i32
  store i32 %t103, ptr %t102
  br label %L22
L22:
  br label %bb50
bb50:
  %t104 = load i32, ptr %t4
  %t105 = load i32, ptr %t9
  %t106 = load i32, ptr %t9
  %t107 = sext i32 2 to i64
  %t108 = sub i64 %t107, 1
  %t109 = mul i64 %t108, 1
  %t110 = add i64 0, %t109
  %t111 = getelementptr i32, ptr %t1, i64 %t110
  %t112 = sext i32 2 to i64
  %t113 = sub i64 %t112, 1
  %t114 = mul i64 %t113, 1
  %t115 = add i64 0, %t114
  %t116 = getelementptr i32, ptr %t1, i64 %t115
  %t117 = load i32, ptr %t116
  %t118 = trunc i32 %t117 to i1
  %t119 = select i1 %t118, i32 84, i32 70
  %t120 = getelementptr [54 x i8], ptr @str17, i32 0, i32 0
  %t121 = alloca i32, i32 2
  %t122 = getelementptr i32, ptr %t121, i32 0
  store i32 %t106, ptr %t122
  %t123 = getelementptr i32, ptr %t121, i32 1
  store i32 %t119, ptr %t123
  %t124 = alloca ptr, i32 2
  %t125 = getelementptr ptr, ptr %t124, i32 0
  store ptr %t122, ptr %t125
  %t126 = getelementptr ptr, ptr %t124, i32 1
  store ptr %t123, ptr %t126
  %t127 = getelementptr [3 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t104, ptr %t120, ptr %t124, ptr %t127, i32 2, i32 0)
  br label %bb51
bb51:
  br label %L31
L30020:
  %t128 = load i32, ptr %t7
  %t129 = add i32 %t128, 1
  store i32 %t129, ptr %t7
  br label %bb53
bb53:
  %t130 = load i32, ptr %t4
  %t131 = load i32, ptr %t9
  %t132 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t133 = alloca i32, i32 1
  %t134 = getelementptr i32, ptr %t133, i32 0
  store i32 %t131, ptr %t134
  %t135 = alloca ptr, i32 1
  %t136 = getelementptr ptr, ptr %t135, i32 0
  store ptr %t134, ptr %t136
  %t137 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t130, ptr %t132, ptr %t135, ptr %t137, i32 1, i32 0)
  br label %L31
L31:
  br label %bb55
bb55:
  store i32 003, ptr %t9
  %t138 = load i32, ptr %t8
  %t139 = icmp slt i32 %t138, 0
  br i1 %t139, label %L30030, label %arith_if_zero2
arith_if_zero2:
  %t140 = icmp eq i32 %t138, 0
  br i1 %t140, label %L30, label %L30030
L30:
  br label %bb58
bb58:
  %t141 = zext i1 1 to i32
  store i32 %t141, ptr %t10
  br label %L32
L32:
  br label %bb60
bb60:
  %t142 = load i32, ptr %t4
  %t143 = load i32, ptr %t9
  %t144 = load i32, ptr %t9
  %t145 = load i32, ptr %t10
  %t146 = trunc i32 %t145 to i1
  %t147 = select i1 %t146, i32 84, i32 70
  %t148 = getelementptr [46 x i8], ptr @str21, i32 0, i32 0
  %t149 = alloca i32, i32 2
  %t150 = getelementptr i32, ptr %t149, i32 0
  store i32 %t144, ptr %t150
  %t151 = getelementptr i32, ptr %t149, i32 1
  store i32 %t147, ptr %t151
  %t152 = alloca ptr, i32 2
  %t153 = getelementptr ptr, ptr %t152, i32 0
  store ptr %t150, ptr %t153
  %t154 = getelementptr ptr, ptr %t152, i32 1
  store ptr %t151, ptr %t154
  %t155 = getelementptr [3 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t142, ptr %t148, ptr %t152, ptr %t155, i32 2, i32 0)
  br label %bb61
bb61:
  br label %L41
L30030:
  %t156 = load i32, ptr %t7
  %t157 = add i32 %t156, 1
  store i32 %t157, ptr %t7
  br label %bb63
bb63:
  %t158 = load i32, ptr %t4
  %t159 = load i32, ptr %t9
  %t160 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t161 = alloca i32, i32 1
  %t162 = getelementptr i32, ptr %t161, i32 0
  store i32 %t159, ptr %t162
  %t163 = alloca ptr, i32 1
  %t164 = getelementptr ptr, ptr %t163, i32 0
  store ptr %t162, ptr %t164
  %t165 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t158, ptr %t160, ptr %t163, ptr %t165, i32 1, i32 0)
  br label %L41
L41:
  br label %bb65
bb65:
  store i32 004, ptr %t9
  %t166 = load i32, ptr %t8
  %t167 = icmp slt i32 %t166, 0
  br i1 %t167, label %L30040, label %arith_if_zero3
arith_if_zero3:
  %t168 = icmp eq i32 %t166, 0
  br i1 %t168, label %L40, label %L30040
L40:
  br label %bb68
bb68:
  %t169 = zext i1 0 to i32
  store i32 %t169, ptr %t11
  br label %L42
L42:
  br label %bb70
bb70:
  %t170 = load i32, ptr %t4
  %t171 = load i32, ptr %t9
  %t172 = load i32, ptr %t9
  %t173 = load i32, ptr %t11
  %t174 = trunc i32 %t173 to i1
  %t175 = select i1 %t174, i32 84, i32 70
  %t176 = getelementptr [54 x i8], ptr @str22, i32 0, i32 0
  %t177 = alloca i32, i32 2
  %t178 = getelementptr i32, ptr %t177, i32 0
  store i32 %t172, ptr %t178
  %t179 = getelementptr i32, ptr %t177, i32 1
  store i32 %t175, ptr %t179
  %t180 = alloca ptr, i32 2
  %t181 = getelementptr ptr, ptr %t180, i32 0
  store ptr %t178, ptr %t181
  %t182 = getelementptr ptr, ptr %t180, i32 1
  store ptr %t179, ptr %t182
  %t183 = getelementptr [3 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t170, ptr %t176, ptr %t180, ptr %t183, i32 2, i32 0)
  br label %bb71
bb71:
  br label %L51
L30040:
  %t184 = load i32, ptr %t7
  %t185 = add i32 %t184, 1
  store i32 %t185, ptr %t7
  br label %bb73
bb73:
  %t186 = load i32, ptr %t4
  %t187 = load i32, ptr %t9
  %t188 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t189 = alloca i32, i32 1
  %t190 = getelementptr i32, ptr %t189, i32 0
  store i32 %t187, ptr %t190
  %t191 = alloca ptr, i32 1
  %t192 = getelementptr ptr, ptr %t191, i32 0
  store ptr %t190, ptr %t192
  %t193 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t186, ptr %t188, ptr %t191, ptr %t193, i32 1, i32 0)
  br label %L51
L51:
  br label %bb75
bb75:
  store i32 005, ptr %t9
  %t194 = load i32, ptr %t8
  %t195 = icmp slt i32 %t194, 0
  br i1 %t195, label %L30050, label %arith_if_zero4
arith_if_zero4:
  %t196 = icmp eq i32 %t194, 0
  br i1 %t196, label %L50, label %L30050
L50:
  br label %bb78
bb78:
  %t197 = zext i1 0 to i32
  store i32 %t197, ptr %t11
  br label %L52
L52:
  br label %bb80
bb80:
  %t198 = load i32, ptr %t4
  %t199 = load i32, ptr %t9
  %t200 = load i32, ptr %t9
  %t201 = load i32, ptr %t11
  %t202 = trunc i32 %t201 to i1
  %t203 = select i1 %t202, i32 84, i32 70
  %t204 = getelementptr [46 x i8], ptr @str23, i32 0, i32 0
  %t205 = alloca i32, i32 2
  %t206 = getelementptr i32, ptr %t205, i32 0
  store i32 %t200, ptr %t206
  %t207 = getelementptr i32, ptr %t205, i32 1
  store i32 %t203, ptr %t207
  %t208 = alloca ptr, i32 2
  %t209 = getelementptr ptr, ptr %t208, i32 0
  store ptr %t206, ptr %t209
  %t210 = getelementptr ptr, ptr %t208, i32 1
  store ptr %t207, ptr %t210
  %t211 = getelementptr [3 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t198, ptr %t204, ptr %t208, ptr %t211, i32 2, i32 0)
  br label %bb81
bb81:
  br label %L61
L30050:
  %t212 = load i32, ptr %t7
  %t213 = add i32 %t212, 1
  store i32 %t213, ptr %t7
  br label %bb83
bb83:
  %t214 = load i32, ptr %t4
  %t215 = load i32, ptr %t9
  %t216 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t217 = alloca i32, i32 1
  %t218 = getelementptr i32, ptr %t217, i32 0
  store i32 %t215, ptr %t218
  %t219 = alloca ptr, i32 1
  %t220 = getelementptr ptr, ptr %t219, i32 0
  store ptr %t218, ptr %t220
  %t221 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t214, ptr %t216, ptr %t219, ptr %t221, i32 1, i32 0)
  br label %L61
L61:
  br label %bb85
bb85:
  store i32 006, ptr %t9
  %t222 = load i32, ptr %t8
  %t223 = icmp slt i32 %t222, 0
  br i1 %t223, label %L30060, label %arith_if_zero5
arith_if_zero5:
  %t224 = icmp eq i32 %t222, 0
  br i1 %t224, label %L60, label %L30060
L60:
  br label %bb88
bb88:
  %t225 = zext i1 1 to i32
  store i32 %t225, ptr %t10
  %t226 = zext i1 0 to i32
  store i32 %t226, ptr %t11
  %t227 = zext i1 0 to i32
  store i32 %t227, ptr %t12
  %t228 = sext i32 1 to i64
  %t229 = sub i64 %t228, 1
  %t230 = mul i64 %t229, 1
  %t231 = add i64 0, %t230
  %t232 = getelementptr i32, ptr %t1, i64 %t231
  %t233 = zext i1 0 to i32
  store i32 %t233, ptr %t232
  %t234 = sext i32 2 to i64
  %t235 = sub i64 %t234, 1
  %t236 = mul i64 %t235, 1
  %t237 = add i64 0, %t236
  %t238 = getelementptr i32, ptr %t1, i64 %t237
  %t239 = zext i1 1 to i32
  store i32 %t239, ptr %t238
  br label %L62
L62:
  br label %bb94
bb94:
  %t240 = load i32, ptr %t4
  %t241 = load i32, ptr %t9
  %t242 = load i32, ptr %t10
  %t243 = trunc i32 %t242 to i1
  %t244 = load i32, ptr %t11
  %t245 = trunc i32 %t244 to i1
  %t246 = load i32, ptr %t12
  %t247 = trunc i32 %t246 to i1
  %t248 = sext i32 1 to i64
  %t249 = sub i64 %t248, 1
  %t250 = mul i64 %t249, 1
  %t251 = add i64 0, %t250
  %t252 = getelementptr i32, ptr %t1, i64 %t251
  %t253 = sext i32 1 to i64
  %t254 = sub i64 %t253, 1
  %t255 = mul i64 %t254, 1
  %t256 = add i64 0, %t255
  %t257 = getelementptr i32, ptr %t1, i64 %t256
  %t258 = load i32, ptr %t257
  %t259 = trunc i32 %t258 to i1
  %t260 = sext i32 2 to i64
  %t261 = sub i64 %t260, 1
  %t262 = mul i64 %t261, 1
  %t263 = add i64 0, %t262
  %t264 = getelementptr i32, ptr %t1, i64 %t263
  %t265 = sext i32 2 to i64
  %t266 = sub i64 %t265, 1
  %t267 = mul i64 %t266, 1
  %t268 = add i64 0, %t267
  %t269 = getelementptr i32, ptr %t1, i64 %t268
  %t270 = load i32, ptr %t269
  %t271 = trunc i32 %t270 to i1
  %t272 = select i1 %t243, i32 84, i32 70
  %t273 = select i1 %t245, i32 84, i32 70
  %t274 = select i1 %t247, i32 84, i32 70
  %t275 = select i1 %t259, i32 84, i32 70
  %t276 = select i1 %t271, i32 84, i32 70
  %t277 = getelementptr [62 x i8], ptr @str24, i32 0, i32 0
  %t278 = alloca i32, i32 6
  %t279 = getelementptr i32, ptr %t278, i32 0
  store i32 %t241, ptr %t279
  %t280 = getelementptr i32, ptr %t278, i32 1
  store i32 %t272, ptr %t280
  %t281 = getelementptr i32, ptr %t278, i32 2
  store i32 %t273, ptr %t281
  %t282 = getelementptr i32, ptr %t278, i32 3
  store i32 %t274, ptr %t282
  %t283 = getelementptr i32, ptr %t278, i32 4
  store i32 %t275, ptr %t283
  %t284 = getelementptr i32, ptr %t278, i32 5
  store i32 %t276, ptr %t284
  %t285 = alloca ptr, i32 6
  %t286 = getelementptr ptr, ptr %t285, i32 0
  store ptr %t279, ptr %t286
  %t287 = getelementptr ptr, ptr %t285, i32 1
  store ptr %t280, ptr %t287
  %t288 = getelementptr ptr, ptr %t285, i32 2
  store ptr %t281, ptr %t288
  %t289 = getelementptr ptr, ptr %t285, i32 3
  store ptr %t282, ptr %t289
  %t290 = getelementptr ptr, ptr %t285, i32 4
  store ptr %t283, ptr %t290
  %t291 = getelementptr ptr, ptr %t285, i32 5
  store ptr %t284, ptr %t291
  %t292 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t240, ptr %t277, ptr %t285, ptr %t292, i32 6, i32 0)
  br label %bb95
bb95:
  br label %L71
L30060:
  %t293 = load i32, ptr %t7
  %t294 = add i32 %t293, 1
  store i32 %t294, ptr %t7
  br label %bb97
bb97:
  %t295 = load i32, ptr %t4
  %t296 = load i32, ptr %t9
  %t297 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t298 = alloca i32, i32 1
  %t299 = getelementptr i32, ptr %t298, i32 0
  store i32 %t296, ptr %t299
  %t300 = alloca ptr, i32 1
  %t301 = getelementptr ptr, ptr %t300, i32 0
  store ptr %t299, ptr %t301
  %t302 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t295, ptr %t297, ptr %t300, ptr %t302, i32 1, i32 0)
  br label %L71
L71:
  br label %bb99
bb99:
  store i32 007, ptr %t9
  %t303 = load i32, ptr %t8
  %t304 = icmp slt i32 %t303, 0
  br i1 %t304, label %L30070, label %arith_if_zero6
arith_if_zero6:
  %t305 = icmp eq i32 %t303, 0
  br i1 %t305, label %L70, label %L30070
L70:
  br label %bb102
bb102:
  %t306 = zext i1 1 to i32
  store i32 %t306, ptr %t10
  %t307 = zext i1 0 to i32
  store i32 %t307, ptr %t11
  %t308 = sext i32 2 to i64
  %t309 = sub i64 %t308, 1
  %t310 = mul i64 %t309, 1
  %t311 = add i64 0, %t310
  %t312 = getelementptr i32, ptr %t1, i64 %t311
  %t313 = zext i1 1 to i32
  store i32 %t313, ptr %t312
  br label %L72
L72:
  br label %bb106
bb106:
  %t314 = load i32, ptr %t4
  %t315 = load i32, ptr %t9
  %t316 = load i32, ptr %t10
  %t317 = trunc i32 %t316 to i1
  %t318 = load i32, ptr %t11
  %t319 = trunc i32 %t318 to i1
  %t320 = sext i32 2 to i64
  %t321 = sub i64 %t320, 1
  %t322 = mul i64 %t321, 1
  %t323 = add i64 0, %t322
  %t324 = getelementptr i32, ptr %t1, i64 %t323
  %t325 = sext i32 2 to i64
  %t326 = sub i64 %t325, 1
  %t327 = mul i64 %t326, 1
  %t328 = add i64 0, %t327
  %t329 = getelementptr i32, ptr %t1, i64 %t328
  %t330 = load i32, ptr %t329
  %t331 = trunc i32 %t330 to i1
  %t332 = select i1 %t317, i32 84, i32 70
  %t333 = select i1 %t319, i32 84, i32 70
  %t334 = select i1 %t331, i32 84, i32 70
  %t335 = getelementptr [52 x i8], ptr @str26, i32 0, i32 0
  %t336 = alloca i32, i32 4
  %t337 = getelementptr i32, ptr %t336, i32 0
  store i32 %t315, ptr %t337
  %t338 = getelementptr i32, ptr %t336, i32 1
  store i32 %t332, ptr %t338
  %t339 = getelementptr i32, ptr %t336, i32 2
  store i32 %t333, ptr %t339
  %t340 = getelementptr i32, ptr %t336, i32 3
  store i32 %t334, ptr %t340
  %t341 = alloca ptr, i32 4
  %t342 = getelementptr ptr, ptr %t341, i32 0
  store ptr %t337, ptr %t342
  %t343 = getelementptr ptr, ptr %t341, i32 1
  store ptr %t338, ptr %t343
  %t344 = getelementptr ptr, ptr %t341, i32 2
  store ptr %t339, ptr %t344
  %t345 = getelementptr ptr, ptr %t341, i32 3
  store ptr %t340, ptr %t345
  %t346 = getelementptr [5 x i8], ptr @str27, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t314, ptr %t335, ptr %t341, ptr %t346, i32 4, i32 0)
  br label %bb107
bb107:
  br label %L81
L30070:
  %t347 = load i32, ptr %t7
  %t348 = add i32 %t347, 1
  store i32 %t348, ptr %t7
  br label %bb109
bb109:
  %t349 = load i32, ptr %t4
  %t350 = load i32, ptr %t9
  %t351 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t352 = alloca i32, i32 1
  %t353 = getelementptr i32, ptr %t352, i32 0
  store i32 %t350, ptr %t353
  %t354 = alloca ptr, i32 1
  %t355 = getelementptr ptr, ptr %t354, i32 0
  store ptr %t353, ptr %t355
  %t356 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t349, ptr %t351, ptr %t354, ptr %t356, i32 1, i32 0)
  br label %L81
L81:
  br label %bb111
bb111:
  store i32 07, ptr %t13
  store i32 401, ptr %t14
  %t357 = load i32, ptr %t13
  store i32 %t357, ptr %t15
  store i32 141, ptr %t16
  store i32 80, ptr %t17
  store i32 0, ptr %t18
  store i32 0, ptr %t19
  %t358 = zext i1 1 to i32
  store i32 %t358, ptr %t10
  %t359 = zext i1 0 to i32
  store i32 %t359, ptr %t11
  br label %L70001
L70001:
  br label %L70002
L70002:
  br label %L70003
L70003:
  br label %L70004
L70004:
  br label %L70005
L70005:
  br label %L70006
L70006:
  br label %L70007
L70007:
  br label %L70008
L70008:
  br label %L70009
L70009:
  br label %L70010
L70010:
  br label %L70011
L70011:
  br label %L70012
L70012:
  br label %L70013
L70013:
  br label %L70014
L70014:
  br label %bb134
bb134:
  br label %do_prelude7
do_prelude7:
  store i32 1, ptr %t20
  %t360 = icmp sle i32 1, 10
  %t361 = icmp ne i32 1, 0
  br i1 %t361, label %do_trip_range10, label %do_trip_zero_step11
do_trip_zero_step11:
  %t362 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t362, i32 339, i32 7)
  %t363 = getelementptr [6 x i8], ptr @str29, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t363)
  call void @llvm.trap()
  unreachable
do_trip_range10:
  br i1 %t360, label %do_trip_calc8, label %do_trip_empty9
do_trip_calc8:
  %t364 = sub i32 10, 1
  %t365 = add i32 %t364, 1
  %t366 = sdiv i32 %t365, 1
  %t367 = sext i32 %t366 to i64
  br label %do_trip_done12
do_trip_empty9:
  br label %do_trip_done12
do_trip_done12:
  %t368 = phi i64 [ %t367, %do_trip_calc8 ], [ 0, %do_trip_empty9 ]
  br label %do_test13
do_test13:
  %t369 = phi i64 [ 0, %do_trip_done12 ], [ %t370, %do_inc14 ]
  %t371 = icmp slt i64 %t369, %t368
  br i1 %t371, label %bb135, label %bb164
bb135:
  %t372 = load i32, ptr %t18
  %t373 = add i32 %t372, 1
  store i32 %t373, ptr %t18
  %t374 = load i32, ptr %t13
  %t375 = load i32, ptr %t14
  %t376 = load i32, ptr %t15
  %t377 = load i32, ptr %t16
  %t378 = load i32, ptr %t17
  %t379 = load i32, ptr %t18
  %t380 = load i32, ptr %t19
  %t381 = getelementptr [80 x i8], ptr @str30, i32 0, i32 0
  %t382 = alloca i32, i32 6
  %t383 = getelementptr i32, ptr %t382, i32 0
  store i32 %t375, ptr %t383
  %t384 = getelementptr i32, ptr %t382, i32 1
  store i32 %t376, ptr %t384
  %t385 = getelementptr i32, ptr %t382, i32 2
  store i32 %t377, ptr %t385
  %t386 = getelementptr i32, ptr %t382, i32 3
  store i32 %t378, ptr %t386
  %t387 = getelementptr i32, ptr %t382, i32 4
  store i32 %t379, ptr %t387
  %t388 = getelementptr i32, ptr %t382, i32 5
  store i32 %t380, ptr %t388
  %t389 = alloca ptr, i32 6
  %t390 = getelementptr ptr, ptr %t389, i32 0
  store ptr %t383, ptr %t390
  %t391 = getelementptr ptr, ptr %t389, i32 1
  store ptr %t384, ptr %t391
  %t392 = getelementptr ptr, ptr %t389, i32 2
  store ptr %t385, ptr %t392
  %t393 = getelementptr ptr, ptr %t389, i32 3
  store ptr %t386, ptr %t393
  %t394 = getelementptr ptr, ptr %t389, i32 4
  store ptr %t387, ptr %t394
  %t395 = getelementptr ptr, ptr %t389, i32 5
  store ptr %t388, ptr %t395
  %t396 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t374, ptr %t381, ptr %t389, ptr %t396, i32 6, i32 0)
  br label %bb137
bb137:
  %t397 = load i32, ptr %t18
  %t398 = add i32 %t397, 1
  store i32 %t398, ptr %t18
  %t399 = load i32, ptr %t13
  %t400 = load i32, ptr %t14
  %t401 = load i32, ptr %t15
  %t402 = load i32, ptr %t16
  %t403 = load i32, ptr %t17
  %t404 = load i32, ptr %t18
  %t405 = load i32, ptr %t19
  %t406 = getelementptr [80 x i8], ptr @str31, i32 0, i32 0
  %t407 = alloca i32, i32 6
  %t408 = getelementptr i32, ptr %t407, i32 0
  store i32 %t400, ptr %t408
  %t409 = getelementptr i32, ptr %t407, i32 1
  store i32 %t401, ptr %t409
  %t410 = getelementptr i32, ptr %t407, i32 2
  store i32 %t402, ptr %t410
  %t411 = getelementptr i32, ptr %t407, i32 3
  store i32 %t403, ptr %t411
  %t412 = getelementptr i32, ptr %t407, i32 4
  store i32 %t404, ptr %t412
  %t413 = getelementptr i32, ptr %t407, i32 5
  store i32 %t405, ptr %t413
  %t414 = alloca ptr, i32 6
  %t415 = getelementptr ptr, ptr %t414, i32 0
  store ptr %t408, ptr %t415
  %t416 = getelementptr ptr, ptr %t414, i32 1
  store ptr %t409, ptr %t416
  %t417 = getelementptr ptr, ptr %t414, i32 2
  store ptr %t410, ptr %t417
  %t418 = getelementptr ptr, ptr %t414, i32 3
  store ptr %t411, ptr %t418
  %t419 = getelementptr ptr, ptr %t414, i32 4
  store ptr %t412, ptr %t419
  %t420 = getelementptr ptr, ptr %t414, i32 5
  store ptr %t413, ptr %t420
  %t421 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t399, ptr %t406, ptr %t414, ptr %t421, i32 6, i32 0)
  br label %bb139
bb139:
  %t422 = load i32, ptr %t18
  %t423 = add i32 %t422, 1
  store i32 %t423, ptr %t18
  %t424 = load i32, ptr %t13
  %t425 = load i32, ptr %t14
  %t426 = load i32, ptr %t15
  %t427 = load i32, ptr %t16
  %t428 = load i32, ptr %t17
  %t429 = load i32, ptr %t18
  %t430 = load i32, ptr %t19
  %t431 = getelementptr [80 x i8], ptr @str32, i32 0, i32 0
  %t432 = alloca i32, i32 6
  %t433 = getelementptr i32, ptr %t432, i32 0
  store i32 %t425, ptr %t433
  %t434 = getelementptr i32, ptr %t432, i32 1
  store i32 %t426, ptr %t434
  %t435 = getelementptr i32, ptr %t432, i32 2
  store i32 %t427, ptr %t435
  %t436 = getelementptr i32, ptr %t432, i32 3
  store i32 %t428, ptr %t436
  %t437 = getelementptr i32, ptr %t432, i32 4
  store i32 %t429, ptr %t437
  %t438 = getelementptr i32, ptr %t432, i32 5
  store i32 %t430, ptr %t438
  %t439 = alloca ptr, i32 6
  %t440 = getelementptr ptr, ptr %t439, i32 0
  store ptr %t433, ptr %t440
  %t441 = getelementptr ptr, ptr %t439, i32 1
  store ptr %t434, ptr %t441
  %t442 = getelementptr ptr, ptr %t439, i32 2
  store ptr %t435, ptr %t442
  %t443 = getelementptr ptr, ptr %t439, i32 3
  store ptr %t436, ptr %t443
  %t444 = getelementptr ptr, ptr %t439, i32 4
  store ptr %t437, ptr %t444
  %t445 = getelementptr ptr, ptr %t439, i32 5
  store ptr %t438, ptr %t445
  %t446 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t424, ptr %t431, ptr %t439, ptr %t446, i32 6, i32 0)
  br label %bb141
bb141:
  %t447 = load i32, ptr %t18
  %t448 = add i32 %t447, 1
  store i32 %t448, ptr %t18
  %t449 = load i32, ptr %t13
  %t450 = load i32, ptr %t14
  %t451 = load i32, ptr %t15
  %t452 = load i32, ptr %t16
  %t453 = load i32, ptr %t17
  %t454 = load i32, ptr %t18
  %t455 = load i32, ptr %t19
  %t456 = getelementptr [80 x i8], ptr @str33, i32 0, i32 0
  %t457 = alloca i32, i32 6
  %t458 = getelementptr i32, ptr %t457, i32 0
  store i32 %t450, ptr %t458
  %t459 = getelementptr i32, ptr %t457, i32 1
  store i32 %t451, ptr %t459
  %t460 = getelementptr i32, ptr %t457, i32 2
  store i32 %t452, ptr %t460
  %t461 = getelementptr i32, ptr %t457, i32 3
  store i32 %t453, ptr %t461
  %t462 = getelementptr i32, ptr %t457, i32 4
  store i32 %t454, ptr %t462
  %t463 = getelementptr i32, ptr %t457, i32 5
  store i32 %t455, ptr %t463
  %t464 = alloca ptr, i32 6
  %t465 = getelementptr ptr, ptr %t464, i32 0
  store ptr %t458, ptr %t465
  %t466 = getelementptr ptr, ptr %t464, i32 1
  store ptr %t459, ptr %t466
  %t467 = getelementptr ptr, ptr %t464, i32 2
  store ptr %t460, ptr %t467
  %t468 = getelementptr ptr, ptr %t464, i32 3
  store ptr %t461, ptr %t468
  %t469 = getelementptr ptr, ptr %t464, i32 4
  store ptr %t462, ptr %t469
  %t470 = getelementptr ptr, ptr %t464, i32 5
  store ptr %t463, ptr %t470
  %t471 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t449, ptr %t456, ptr %t464, ptr %t471, i32 6, i32 0)
  br label %bb143
bb143:
  %t472 = load i32, ptr %t18
  %t473 = add i32 %t472, 1
  store i32 %t473, ptr %t18
  %t474 = load i32, ptr %t13
  %t475 = load i32, ptr %t14
  %t476 = load i32, ptr %t15
  %t477 = load i32, ptr %t16
  %t478 = load i32, ptr %t17
  %t479 = load i32, ptr %t18
  %t480 = load i32, ptr %t19
  %t481 = getelementptr [80 x i8], ptr @str34, i32 0, i32 0
  %t482 = alloca i32, i32 6
  %t483 = getelementptr i32, ptr %t482, i32 0
  store i32 %t475, ptr %t483
  %t484 = getelementptr i32, ptr %t482, i32 1
  store i32 %t476, ptr %t484
  %t485 = getelementptr i32, ptr %t482, i32 2
  store i32 %t477, ptr %t485
  %t486 = getelementptr i32, ptr %t482, i32 3
  store i32 %t478, ptr %t486
  %t487 = getelementptr i32, ptr %t482, i32 4
  store i32 %t479, ptr %t487
  %t488 = getelementptr i32, ptr %t482, i32 5
  store i32 %t480, ptr %t488
  %t489 = alloca ptr, i32 6
  %t490 = getelementptr ptr, ptr %t489, i32 0
  store ptr %t483, ptr %t490
  %t491 = getelementptr ptr, ptr %t489, i32 1
  store ptr %t484, ptr %t491
  %t492 = getelementptr ptr, ptr %t489, i32 2
  store ptr %t485, ptr %t492
  %t493 = getelementptr ptr, ptr %t489, i32 3
  store ptr %t486, ptr %t493
  %t494 = getelementptr ptr, ptr %t489, i32 4
  store ptr %t487, ptr %t494
  %t495 = getelementptr ptr, ptr %t489, i32 5
  store ptr %t488, ptr %t495
  %t496 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t474, ptr %t481, ptr %t489, ptr %t496, i32 6, i32 0)
  br label %bb145
bb145:
  %t497 = load i32, ptr %t18
  %t498 = add i32 %t497, 1
  store i32 %t498, ptr %t18
  %t499 = load i32, ptr %t13
  %t500 = load i32, ptr %t14
  %t501 = load i32, ptr %t15
  %t502 = load i32, ptr %t16
  %t503 = load i32, ptr %t17
  %t504 = load i32, ptr %t18
  %t505 = load i32, ptr %t19
  %t506 = getelementptr [80 x i8], ptr @str35, i32 0, i32 0
  %t507 = alloca i32, i32 6
  %t508 = getelementptr i32, ptr %t507, i32 0
  store i32 %t500, ptr %t508
  %t509 = getelementptr i32, ptr %t507, i32 1
  store i32 %t501, ptr %t509
  %t510 = getelementptr i32, ptr %t507, i32 2
  store i32 %t502, ptr %t510
  %t511 = getelementptr i32, ptr %t507, i32 3
  store i32 %t503, ptr %t511
  %t512 = getelementptr i32, ptr %t507, i32 4
  store i32 %t504, ptr %t512
  %t513 = getelementptr i32, ptr %t507, i32 5
  store i32 %t505, ptr %t513
  %t514 = alloca ptr, i32 6
  %t515 = getelementptr ptr, ptr %t514, i32 0
  store ptr %t508, ptr %t515
  %t516 = getelementptr ptr, ptr %t514, i32 1
  store ptr %t509, ptr %t516
  %t517 = getelementptr ptr, ptr %t514, i32 2
  store ptr %t510, ptr %t517
  %t518 = getelementptr ptr, ptr %t514, i32 3
  store ptr %t511, ptr %t518
  %t519 = getelementptr ptr, ptr %t514, i32 4
  store ptr %t512, ptr %t519
  %t520 = getelementptr ptr, ptr %t514, i32 5
  store ptr %t513, ptr %t520
  %t521 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t499, ptr %t506, ptr %t514, ptr %t521, i32 6, i32 0)
  br label %bb147
bb147:
  %t522 = load i32, ptr %t18
  %t523 = add i32 %t522, 1
  store i32 %t523, ptr %t18
  %t524 = load i32, ptr %t13
  %t525 = load i32, ptr %t14
  %t526 = load i32, ptr %t15
  %t527 = load i32, ptr %t16
  %t528 = load i32, ptr %t17
  %t529 = load i32, ptr %t18
  %t530 = load i32, ptr %t19
  %t531 = getelementptr [80 x i8], ptr @str36, i32 0, i32 0
  %t532 = alloca i32, i32 6
  %t533 = getelementptr i32, ptr %t532, i32 0
  store i32 %t525, ptr %t533
  %t534 = getelementptr i32, ptr %t532, i32 1
  store i32 %t526, ptr %t534
  %t535 = getelementptr i32, ptr %t532, i32 2
  store i32 %t527, ptr %t535
  %t536 = getelementptr i32, ptr %t532, i32 3
  store i32 %t528, ptr %t536
  %t537 = getelementptr i32, ptr %t532, i32 4
  store i32 %t529, ptr %t537
  %t538 = getelementptr i32, ptr %t532, i32 5
  store i32 %t530, ptr %t538
  %t539 = alloca ptr, i32 6
  %t540 = getelementptr ptr, ptr %t539, i32 0
  store ptr %t533, ptr %t540
  %t541 = getelementptr ptr, ptr %t539, i32 1
  store ptr %t534, ptr %t541
  %t542 = getelementptr ptr, ptr %t539, i32 2
  store ptr %t535, ptr %t542
  %t543 = getelementptr ptr, ptr %t539, i32 3
  store ptr %t536, ptr %t543
  %t544 = getelementptr ptr, ptr %t539, i32 4
  store ptr %t537, ptr %t544
  %t545 = getelementptr ptr, ptr %t539, i32 5
  store ptr %t538, ptr %t545
  %t546 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t524, ptr %t531, ptr %t539, ptr %t546, i32 6, i32 0)
  br label %bb149
bb149:
  %t547 = load i32, ptr %t18
  %t548 = add i32 %t547, 1
  store i32 %t548, ptr %t18
  %t549 = load i32, ptr %t13
  %t550 = load i32, ptr %t14
  %t551 = load i32, ptr %t15
  %t552 = load i32, ptr %t16
  %t553 = load i32, ptr %t17
  %t554 = load i32, ptr %t18
  %t555 = load i32, ptr %t19
  %t556 = getelementptr [80 x i8], ptr @str37, i32 0, i32 0
  %t557 = alloca i32, i32 6
  %t558 = getelementptr i32, ptr %t557, i32 0
  store i32 %t550, ptr %t558
  %t559 = getelementptr i32, ptr %t557, i32 1
  store i32 %t551, ptr %t559
  %t560 = getelementptr i32, ptr %t557, i32 2
  store i32 %t552, ptr %t560
  %t561 = getelementptr i32, ptr %t557, i32 3
  store i32 %t553, ptr %t561
  %t562 = getelementptr i32, ptr %t557, i32 4
  store i32 %t554, ptr %t562
  %t563 = getelementptr i32, ptr %t557, i32 5
  store i32 %t555, ptr %t563
  %t564 = alloca ptr, i32 6
  %t565 = getelementptr ptr, ptr %t564, i32 0
  store ptr %t558, ptr %t565
  %t566 = getelementptr ptr, ptr %t564, i32 1
  store ptr %t559, ptr %t566
  %t567 = getelementptr ptr, ptr %t564, i32 2
  store ptr %t560, ptr %t567
  %t568 = getelementptr ptr, ptr %t564, i32 3
  store ptr %t561, ptr %t568
  %t569 = getelementptr ptr, ptr %t564, i32 4
  store ptr %t562, ptr %t569
  %t570 = getelementptr ptr, ptr %t564, i32 5
  store ptr %t563, ptr %t570
  %t571 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t549, ptr %t556, ptr %t564, ptr %t571, i32 6, i32 0)
  br label %bb151
bb151:
  %t572 = load i32, ptr %t18
  %t573 = add i32 %t572, 1
  store i32 %t573, ptr %t18
  %t574 = load i32, ptr %t13
  %t575 = load i32, ptr %t14
  %t576 = load i32, ptr %t15
  %t577 = load i32, ptr %t16
  %t578 = load i32, ptr %t17
  %t579 = load i32, ptr %t18
  %t580 = load i32, ptr %t19
  %t581 = getelementptr [80 x i8], ptr @str38, i32 0, i32 0
  %t582 = alloca i32, i32 6
  %t583 = getelementptr i32, ptr %t582, i32 0
  store i32 %t575, ptr %t583
  %t584 = getelementptr i32, ptr %t582, i32 1
  store i32 %t576, ptr %t584
  %t585 = getelementptr i32, ptr %t582, i32 2
  store i32 %t577, ptr %t585
  %t586 = getelementptr i32, ptr %t582, i32 3
  store i32 %t578, ptr %t586
  %t587 = getelementptr i32, ptr %t582, i32 4
  store i32 %t579, ptr %t587
  %t588 = getelementptr i32, ptr %t582, i32 5
  store i32 %t580, ptr %t588
  %t589 = alloca ptr, i32 6
  %t590 = getelementptr ptr, ptr %t589, i32 0
  store ptr %t583, ptr %t590
  %t591 = getelementptr ptr, ptr %t589, i32 1
  store ptr %t584, ptr %t591
  %t592 = getelementptr ptr, ptr %t589, i32 2
  store ptr %t585, ptr %t592
  %t593 = getelementptr ptr, ptr %t589, i32 3
  store ptr %t586, ptr %t593
  %t594 = getelementptr ptr, ptr %t589, i32 4
  store ptr %t587, ptr %t594
  %t595 = getelementptr ptr, ptr %t589, i32 5
  store ptr %t588, ptr %t595
  %t596 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t574, ptr %t581, ptr %t589, ptr %t596, i32 6, i32 0)
  br label %bb153
bb153:
  %t597 = load i32, ptr %t18
  %t598 = add i32 %t597, 1
  store i32 %t598, ptr %t18
  %t599 = load i32, ptr %t13
  %t600 = load i32, ptr %t14
  %t601 = load i32, ptr %t15
  %t602 = load i32, ptr %t16
  %t603 = load i32, ptr %t17
  %t604 = load i32, ptr %t18
  %t605 = load i32, ptr %t19
  %t606 = getelementptr [80 x i8], ptr @str39, i32 0, i32 0
  %t607 = alloca i32, i32 6
  %t608 = getelementptr i32, ptr %t607, i32 0
  store i32 %t600, ptr %t608
  %t609 = getelementptr i32, ptr %t607, i32 1
  store i32 %t601, ptr %t609
  %t610 = getelementptr i32, ptr %t607, i32 2
  store i32 %t602, ptr %t610
  %t611 = getelementptr i32, ptr %t607, i32 3
  store i32 %t603, ptr %t611
  %t612 = getelementptr i32, ptr %t607, i32 4
  store i32 %t604, ptr %t612
  %t613 = getelementptr i32, ptr %t607, i32 5
  store i32 %t605, ptr %t613
  %t614 = alloca ptr, i32 6
  %t615 = getelementptr ptr, ptr %t614, i32 0
  store ptr %t608, ptr %t615
  %t616 = getelementptr ptr, ptr %t614, i32 1
  store ptr %t609, ptr %t616
  %t617 = getelementptr ptr, ptr %t614, i32 2
  store ptr %t610, ptr %t617
  %t618 = getelementptr ptr, ptr %t614, i32 3
  store ptr %t611, ptr %t618
  %t619 = getelementptr ptr, ptr %t614, i32 4
  store ptr %t612, ptr %t619
  %t620 = getelementptr ptr, ptr %t614, i32 5
  store ptr %t613, ptr %t620
  %t621 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t599, ptr %t606, ptr %t614, ptr %t621, i32 6, i32 0)
  br label %bb155
bb155:
  %t622 = load i32, ptr %t18
  %t623 = add i32 %t622, 1
  store i32 %t623, ptr %t18
  %t624 = load i32, ptr %t13
  %t625 = load i32, ptr %t14
  %t626 = load i32, ptr %t15
  %t627 = load i32, ptr %t16
  %t628 = load i32, ptr %t17
  %t629 = load i32, ptr %t18
  %t630 = load i32, ptr %t19
  %t631 = getelementptr [80 x i8], ptr @str40, i32 0, i32 0
  %t632 = alloca i32, i32 6
  %t633 = getelementptr i32, ptr %t632, i32 0
  store i32 %t625, ptr %t633
  %t634 = getelementptr i32, ptr %t632, i32 1
  store i32 %t626, ptr %t634
  %t635 = getelementptr i32, ptr %t632, i32 2
  store i32 %t627, ptr %t635
  %t636 = getelementptr i32, ptr %t632, i32 3
  store i32 %t628, ptr %t636
  %t637 = getelementptr i32, ptr %t632, i32 4
  store i32 %t629, ptr %t637
  %t638 = getelementptr i32, ptr %t632, i32 5
  store i32 %t630, ptr %t638
  %t639 = alloca ptr, i32 6
  %t640 = getelementptr ptr, ptr %t639, i32 0
  store ptr %t633, ptr %t640
  %t641 = getelementptr ptr, ptr %t639, i32 1
  store ptr %t634, ptr %t641
  %t642 = getelementptr ptr, ptr %t639, i32 2
  store ptr %t635, ptr %t642
  %t643 = getelementptr ptr, ptr %t639, i32 3
  store ptr %t636, ptr %t643
  %t644 = getelementptr ptr, ptr %t639, i32 4
  store ptr %t637, ptr %t644
  %t645 = getelementptr ptr, ptr %t639, i32 5
  store ptr %t638, ptr %t645
  %t646 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t624, ptr %t631, ptr %t639, ptr %t646, i32 6, i32 0)
  br label %bb157
bb157:
  %t647 = load i32, ptr %t18
  %t648 = add i32 %t647, 1
  store i32 %t648, ptr %t18
  %t649 = load i32, ptr %t13
  %t650 = load i32, ptr %t14
  %t651 = load i32, ptr %t15
  %t652 = load i32, ptr %t16
  %t653 = load i32, ptr %t17
  %t654 = load i32, ptr %t18
  %t655 = load i32, ptr %t19
  %t656 = load i32, ptr %t10
  %t657 = trunc i32 %t656 to i1
  %t658 = select i1 %t657, i32 84, i32 70
  %t659 = getelementptr [78 x i8], ptr @str41, i32 0, i32 0
  %t660 = alloca i32, i32 7
  %t661 = getelementptr i32, ptr %t660, i32 0
  store i32 %t650, ptr %t661
  %t662 = getelementptr i32, ptr %t660, i32 1
  store i32 %t651, ptr %t662
  %t663 = getelementptr i32, ptr %t660, i32 2
  store i32 %t652, ptr %t663
  %t664 = getelementptr i32, ptr %t660, i32 3
  store i32 %t653, ptr %t664
  %t665 = getelementptr i32, ptr %t660, i32 4
  store i32 %t654, ptr %t665
  %t666 = getelementptr i32, ptr %t660, i32 5
  store i32 %t655, ptr %t666
  %t667 = getelementptr i32, ptr %t660, i32 6
  store i32 %t658, ptr %t667
  %t668 = alloca ptr, i32 7
  %t669 = getelementptr ptr, ptr %t668, i32 0
  store ptr %t661, ptr %t669
  %t670 = getelementptr ptr, ptr %t668, i32 1
  store ptr %t662, ptr %t670
  %t671 = getelementptr ptr, ptr %t668, i32 2
  store ptr %t663, ptr %t671
  %t672 = getelementptr ptr, ptr %t668, i32 3
  store ptr %t664, ptr %t672
  %t673 = getelementptr ptr, ptr %t668, i32 4
  store ptr %t665, ptr %t673
  %t674 = getelementptr ptr, ptr %t668, i32 5
  store ptr %t666, ptr %t674
  %t675 = getelementptr ptr, ptr %t668, i32 6
  store ptr %t667, ptr %t675
  %t676 = getelementptr [8 x i8], ptr @str42, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t649, ptr %t659, ptr %t668, ptr %t676, i32 7, i32 0)
  br label %bb159
bb159:
  %t677 = load i32, ptr %t18
  %t678 = add i32 %t677, 1
  store i32 %t678, ptr %t18
  %t679 = load i32, ptr %t13
  %t680 = load i32, ptr %t14
  %t681 = load i32, ptr %t15
  %t682 = load i32, ptr %t16
  %t683 = load i32, ptr %t17
  %t684 = load i32, ptr %t18
  %t685 = load i32, ptr %t19
  %t686 = load i32, ptr %t11
  %t687 = trunc i32 %t686 to i1
  %t688 = select i1 %t687, i32 84, i32 70
  %t689 = getelementptr [78 x i8], ptr @str41, i32 0, i32 0
  %t690 = alloca i32, i32 7
  %t691 = getelementptr i32, ptr %t690, i32 0
  store i32 %t680, ptr %t691
  %t692 = getelementptr i32, ptr %t690, i32 1
  store i32 %t681, ptr %t692
  %t693 = getelementptr i32, ptr %t690, i32 2
  store i32 %t682, ptr %t693
  %t694 = getelementptr i32, ptr %t690, i32 3
  store i32 %t683, ptr %t694
  %t695 = getelementptr i32, ptr %t690, i32 4
  store i32 %t684, ptr %t695
  %t696 = getelementptr i32, ptr %t690, i32 5
  store i32 %t685, ptr %t696
  %t697 = getelementptr i32, ptr %t690, i32 6
  store i32 %t688, ptr %t697
  %t698 = alloca ptr, i32 7
  %t699 = getelementptr ptr, ptr %t698, i32 0
  store ptr %t691, ptr %t699
  %t700 = getelementptr ptr, ptr %t698, i32 1
  store ptr %t692, ptr %t700
  %t701 = getelementptr ptr, ptr %t698, i32 2
  store ptr %t693, ptr %t701
  %t702 = getelementptr ptr, ptr %t698, i32 3
  store ptr %t694, ptr %t702
  %t703 = getelementptr ptr, ptr %t698, i32 4
  store ptr %t695, ptr %t703
  %t704 = getelementptr ptr, ptr %t698, i32 5
  store ptr %t696, ptr %t704
  %t705 = getelementptr ptr, ptr %t698, i32 6
  store ptr %t697, ptr %t705
  %t706 = getelementptr [8 x i8], ptr @str42, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t679, ptr %t689, ptr %t698, ptr %t706, i32 7, i32 0)
  br label %bb161
bb161:
  %t707 = load i32, ptr %t18
  %t708 = add i32 %t707, 1
  store i32 %t708, ptr %t18
  %t709 = load i32, ptr %t13
  %t710 = load i32, ptr %t14
  %t711 = load i32, ptr %t15
  %t712 = load i32, ptr %t16
  %t713 = load i32, ptr %t17
  %t714 = load i32, ptr %t18
  %t715 = load i32, ptr %t19
  %t716 = load i32, ptr %t10
  %t717 = trunc i32 %t716 to i1
  %t718 = select i1 %t717, i32 84, i32 70
  %t719 = getelementptr [82 x i8], ptr @str43, i32 0, i32 0
  %t720 = alloca i32, i32 7
  %t721 = getelementptr i32, ptr %t720, i32 0
  store i32 %t710, ptr %t721
  %t722 = getelementptr i32, ptr %t720, i32 1
  store i32 %t711, ptr %t722
  %t723 = getelementptr i32, ptr %t720, i32 2
  store i32 %t712, ptr %t723
  %t724 = getelementptr i32, ptr %t720, i32 3
  store i32 %t713, ptr %t724
  %t725 = getelementptr i32, ptr %t720, i32 4
  store i32 %t714, ptr %t725
  %t726 = getelementptr i32, ptr %t720, i32 5
  store i32 %t715, ptr %t726
  %t727 = getelementptr i32, ptr %t720, i32 6
  store i32 %t718, ptr %t727
  %t728 = alloca ptr, i32 7
  %t729 = getelementptr ptr, ptr %t728, i32 0
  store ptr %t721, ptr %t729
  %t730 = getelementptr ptr, ptr %t728, i32 1
  store ptr %t722, ptr %t730
  %t731 = getelementptr ptr, ptr %t728, i32 2
  store ptr %t723, ptr %t731
  %t732 = getelementptr ptr, ptr %t728, i32 3
  store ptr %t724, ptr %t732
  %t733 = getelementptr ptr, ptr %t728, i32 4
  store ptr %t725, ptr %t733
  %t734 = getelementptr ptr, ptr %t728, i32 5
  store ptr %t726, ptr %t734
  %t735 = getelementptr ptr, ptr %t728, i32 6
  store ptr %t727, ptr %t735
  %t736 = getelementptr [8 x i8], ptr @str42, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t709, ptr %t719, ptr %t728, ptr %t736, i32 7, i32 0)
  br label %L4012
L4012:
  br label %do_inc14
do_inc14:
  %t737 = load i32, ptr %t20
  %t738 = add i32 %t737, 1
  store i32 %t738, ptr %t20
  %t370 = add i64 %t369, 1
  br label %do_test13
bb164:
  %t739 = load i32, ptr %t18
  %t740 = add i32 %t739, 1
  store i32 %t740, ptr %t18
  store i32 9999, ptr %t19
  %t741 = load i32, ptr %t13
  %t742 = load i32, ptr %t14
  %t743 = load i32, ptr %t15
  %t744 = load i32, ptr %t16
  %t745 = load i32, ptr %t17
  %t746 = load i32, ptr %t18
  %t747 = load i32, ptr %t19
  %t748 = getelementptr [80 x i8], ptr @str44, i32 0, i32 0
  %t749 = alloca i32, i32 6
  %t750 = getelementptr i32, ptr %t749, i32 0
  store i32 %t742, ptr %t750
  %t751 = getelementptr i32, ptr %t749, i32 1
  store i32 %t743, ptr %t751
  %t752 = getelementptr i32, ptr %t749, i32 2
  store i32 %t744, ptr %t752
  %t753 = getelementptr i32, ptr %t749, i32 3
  store i32 %t745, ptr %t753
  %t754 = getelementptr i32, ptr %t749, i32 4
  store i32 %t746, ptr %t754
  %t755 = getelementptr i32, ptr %t749, i32 5
  store i32 %t747, ptr %t755
  %t756 = alloca ptr, i32 6
  %t757 = getelementptr ptr, ptr %t756, i32 0
  store ptr %t750, ptr %t757
  %t758 = getelementptr ptr, ptr %t756, i32 1
  store ptr %t751, ptr %t758
  %t759 = getelementptr ptr, ptr %t756, i32 2
  store ptr %t752, ptr %t759
  %t760 = getelementptr ptr, ptr %t756, i32 3
  store ptr %t753, ptr %t760
  %t761 = getelementptr ptr, ptr %t756, i32 4
  store ptr %t754, ptr %t761
  %t762 = getelementptr ptr, ptr %t756, i32 5
  store ptr %t755, ptr %t762
  %t763 = getelementptr [7 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t741, ptr %t748, ptr %t756, ptr %t763, i32 6, i32 0)
  br label %bb167
bb167:
  %t764 = load i32, ptr %t13
  %t765 = call i32 @col6forge_endfile(i32 %t764)
  br label %bb168
bb168:
  %t766 = load i32, ptr %t13
  %t767 = call i32 @col6forge_rewind(i32 %t766)
  br label %bb169
bb169:
  %t768 = load i32, ptr %t4
  %t769 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t768, ptr %t769, ptr null, ptr null, i32 0, i32 0)
  br label %L70015
L70015:
  br label %L70016
L70016:
  br label %L70017
L70017:
  br label %bb173
bb173:
  %t770 = load i32, ptr %t18
  %t771 = sub i32 %t770, 141
  %t772 = icmp slt i32 %t771, 0
  br i1 %t772, label %L4013, label %arith_if_zero15
arith_if_zero15:
  %t773 = icmp eq i32 %t771, 0
  br i1 %t773, label %L4014, label %L4013
L4013:
  %t774 = load i32, ptr %t4
  %t775 = load i32, ptr %t18
  %t776 = getelementptr [52 x i8], ptr @str45, i32 0, i32 0
  %t777 = alloca i32, i32 1
  %t778 = getelementptr i32, ptr %t777, i32 0
  store i32 %t775, ptr %t778
  %t779 = alloca ptr, i32 1
  %t780 = getelementptr ptr, ptr %t779, i32 0
  store ptr %t778, ptr %t780
  %t781 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t774, ptr %t776, ptr %t779, ptr %t781, i32 1, i32 0)
  br label %bb175
bb175:
  %t782 = load i32, ptr %t4
  %t783 = getelementptr [52 x i8], ptr @str46, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t782, ptr %t783, ptr null, ptr null, i32 0, i32 0)
  br label %bb176
bb176:
  br label %L4015
L4014:
  %t784 = load i32, ptr %t4
  %t785 = getelementptr [55 x i8], ptr @str47, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t784, ptr %t785, ptr null, ptr null, i32 0, i32 0)
  br label %bb178
bb178:
  %t786 = load i32, ptr %t4
  %t787 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t786, ptr %t787, ptr null, ptr null, i32 0, i32 0)
  br label %L4015
L4015:
  br label %bb180
bb180:
  %t788 = zext i1 0 to i32
  store i32 %t788, ptr %t21
  %t789 = zext i1 1 to i32
  store i32 %t789, ptr %t22
  br label %L82
L82:
  br label %bb183
bb183:
  %t790 = load i32, ptr %t13
  %t791 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t791, i32 399, i32 7)
  %t792 = getelementptr [85 x i8], ptr @str48, i32 0, i32 0
  %t793 = alloca ptr, i32 2
  %t794 = getelementptr ptr, ptr %t793, i32 0
  store ptr %t21, ptr %t794
  %t795 = getelementptr ptr, ptr %t793, i32 1
  store ptr %t22, ptr %t795
  %t796 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t790, ptr %t792, ptr %t793, ptr %t796, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb184
bb184:
  store i32 8, ptr %t9
  %t797 = load i32, ptr %t8
  %t798 = icmp slt i32 %t797, 0
  br i1 %t798, label %L30080, label %arith_if_zero16
arith_if_zero16:
  %t799 = icmp eq i32 %t797, 0
  br i1 %t799, label %L80, label %L30080
L80:
  br label %bb187
bb187:
  store i32 0, ptr %t23
  %t800 = load i32, ptr %t21
  %t801 = trunc i32 %t800 to i1
  br i1 %t801, label %if_then17, label %bb189
if_then17:
  store i32 1, ptr %t23
  br label %bb189
bb189:
  store i32 1, ptr %t24
  br label %L40080
L40080:
  %t802 = load i32, ptr %t23
  %t803 = sub i32 %t802, 1
  %t804 = icmp slt i32 %t803, 0
  br i1 %t804, label %L20080, label %arith_if_zero18
arith_if_zero18:
  %t805 = icmp eq i32 %t803, 0
  br i1 %t805, label %L10080, label %L20080
L30080:
  %t806 = load i32, ptr %t7
  %t807 = add i32 %t806, 1
  store i32 %t807, ptr %t7
  br label %bb192
bb192:
  %t808 = load i32, ptr %t4
  %t809 = load i32, ptr %t9
  %t810 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t811 = alloca i32, i32 1
  %t812 = getelementptr i32, ptr %t811, i32 0
  store i32 %t809, ptr %t812
  %t813 = alloca ptr, i32 1
  %t814 = getelementptr ptr, ptr %t813, i32 0
  store ptr %t812, ptr %t814
  %t815 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t808, ptr %t810, ptr %t813, ptr %t815, i32 1, i32 0)
  br label %bb193
bb193:
  %t816 = load i32, ptr %t8
  %t817 = icmp slt i32 %t816, 0
  br i1 %t817, label %L10080, label %arith_if_zero19
arith_if_zero19:
  %t818 = icmp eq i32 %t816, 0
  br i1 %t818, label %L91, label %L20080
L10080:
  %t819 = load i32, ptr %t5
  %t820 = add i32 %t819, 1
  store i32 %t820, ptr %t5
  br label %bb195
bb195:
  %t821 = load i32, ptr %t4
  %t822 = load i32, ptr %t9
  %t823 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t824 = alloca i32, i32 1
  %t825 = getelementptr i32, ptr %t824, i32 0
  store i32 %t822, ptr %t825
  %t826 = alloca ptr, i32 1
  %t827 = getelementptr ptr, ptr %t826, i32 0
  store ptr %t825, ptr %t827
  %t828 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t821, ptr %t823, ptr %t826, ptr %t828, i32 1, i32 0)
  br label %bb196
bb196:
  br label %L91
L20080:
  %t829 = load i32, ptr %t6
  %t830 = add i32 %t829, 1
  store i32 %t830, ptr %t6
  br label %bb198
bb198:
  %t831 = load i32, ptr %t4
  %t832 = load i32, ptr %t9
  %t833 = load i32, ptr %t23
  %t834 = load i32, ptr %t24
  %t835 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t836 = alloca i32, i32 3
  %t837 = getelementptr i32, ptr %t836, i32 0
  store i32 %t832, ptr %t837
  %t838 = getelementptr i32, ptr %t836, i32 1
  store i32 %t833, ptr %t838
  %t839 = getelementptr i32, ptr %t836, i32 2
  store i32 %t834, ptr %t839
  %t840 = alloca ptr, i32 3
  %t841 = getelementptr ptr, ptr %t840, i32 0
  store ptr %t837, ptr %t841
  %t842 = getelementptr ptr, ptr %t840, i32 1
  store ptr %t838, ptr %t842
  %t843 = getelementptr ptr, ptr %t840, i32 2
  store ptr %t839, ptr %t843
  %t844 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t831, ptr %t835, ptr %t840, ptr %t844, i32 3, i32 0)
  br label %L91
L91:
  br label %bb200
bb200:
  store i32 9, ptr %t9
  %t845 = load i32, ptr %t8
  %t846 = icmp slt i32 %t845, 0
  br i1 %t846, label %L30090, label %arith_if_zero20
arith_if_zero20:
  %t847 = icmp eq i32 %t845, 0
  br i1 %t847, label %L90, label %L30090
L90:
  br label %bb203
bb203:
  store i32 1, ptr %t23
  %t848 = load i32, ptr %t22
  %t849 = trunc i32 %t848 to i1
  %t850 = xor i1 %t849, true
  br i1 %t850, label %if_then21, label %bb205
if_then21:
  store i32 0, ptr %t23
  br label %bb205
bb205:
  store i32 0, ptr %t24
  br label %L40090
L40090:
  %t851 = load i32, ptr %t23
  %t852 = sub i32 %t851, 0
  %t853 = icmp slt i32 %t852, 0
  br i1 %t853, label %L20090, label %arith_if_zero22
arith_if_zero22:
  %t854 = icmp eq i32 %t852, 0
  br i1 %t854, label %L10090, label %L20090
L30090:
  %t855 = load i32, ptr %t7
  %t856 = add i32 %t855, 1
  store i32 %t856, ptr %t7
  br label %bb208
bb208:
  %t857 = load i32, ptr %t4
  %t858 = load i32, ptr %t9
  %t859 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t860 = alloca i32, i32 1
  %t861 = getelementptr i32, ptr %t860, i32 0
  store i32 %t858, ptr %t861
  %t862 = alloca ptr, i32 1
  %t863 = getelementptr ptr, ptr %t862, i32 0
  store ptr %t861, ptr %t863
  %t864 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t857, ptr %t859, ptr %t862, ptr %t864, i32 1, i32 0)
  br label %bb209
bb209:
  %t865 = load i32, ptr %t8
  %t866 = icmp slt i32 %t865, 0
  br i1 %t866, label %L10090, label %arith_if_zero23
arith_if_zero23:
  %t867 = icmp eq i32 %t865, 0
  br i1 %t867, label %L101, label %L20090
L10090:
  %t868 = load i32, ptr %t5
  %t869 = add i32 %t868, 1
  store i32 %t869, ptr %t5
  br label %bb211
bb211:
  %t870 = load i32, ptr %t4
  %t871 = load i32, ptr %t9
  %t872 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t873 = alloca i32, i32 1
  %t874 = getelementptr i32, ptr %t873, i32 0
  store i32 %t871, ptr %t874
  %t875 = alloca ptr, i32 1
  %t876 = getelementptr ptr, ptr %t875, i32 0
  store ptr %t874, ptr %t876
  %t877 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t870, ptr %t872, ptr %t875, ptr %t877, i32 1, i32 0)
  br label %bb212
bb212:
  br label %L101
L20090:
  %t878 = load i32, ptr %t6
  %t879 = add i32 %t878, 1
  store i32 %t879, ptr %t6
  br label %bb214
bb214:
  %t880 = load i32, ptr %t4
  %t881 = load i32, ptr %t9
  %t882 = load i32, ptr %t23
  %t883 = load i32, ptr %t24
  %t884 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t885 = alloca i32, i32 3
  %t886 = getelementptr i32, ptr %t885, i32 0
  store i32 %t881, ptr %t886
  %t887 = getelementptr i32, ptr %t885, i32 1
  store i32 %t882, ptr %t887
  %t888 = getelementptr i32, ptr %t885, i32 2
  store i32 %t883, ptr %t888
  %t889 = alloca ptr, i32 3
  %t890 = getelementptr ptr, ptr %t889, i32 0
  store ptr %t886, ptr %t890
  %t891 = getelementptr ptr, ptr %t889, i32 1
  store ptr %t887, ptr %t891
  %t892 = getelementptr ptr, ptr %t889, i32 2
  store ptr %t888, ptr %t892
  %t893 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t880, ptr %t884, ptr %t889, ptr %t893, i32 3, i32 0)
  br label %L101
L101:
  br label %bb216
bb216:
  %t894 = zext i1 0 to i32
  store i32 %t894, ptr %t21
  %t895 = zext i1 1 to i32
  store i32 %t895, ptr %t22
  br label %L102
L102:
  br label %bb219
bb219:
  %t896 = load i32, ptr %t13
  %t897 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t897, i32 460, i32 7)
  %t898 = getelementptr [69 x i8], ptr @str53, i32 0, i32 0
  %t899 = alloca ptr, i32 2
  %t900 = getelementptr ptr, ptr %t899, i32 0
  store ptr %t21, ptr %t900
  %t901 = getelementptr ptr, ptr %t899, i32 1
  store ptr %t22, ptr %t901
  %t902 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t896, ptr %t898, ptr %t899, ptr %t902, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb220
bb220:
  store i32 10, ptr %t9
  %t903 = load i32, ptr %t8
  %t904 = icmp slt i32 %t903, 0
  br i1 %t904, label %L30100, label %arith_if_zero24
arith_if_zero24:
  %t905 = icmp eq i32 %t903, 0
  br i1 %t905, label %L100, label %L30100
L100:
  br label %bb223
bb223:
  store i32 0, ptr %t23
  %t906 = load i32, ptr %t21
  %t907 = trunc i32 %t906 to i1
  br i1 %t907, label %if_then25, label %bb225
if_then25:
  store i32 1, ptr %t23
  br label %bb225
bb225:
  store i32 1, ptr %t24
  br label %L40100
L40100:
  %t908 = load i32, ptr %t23
  %t909 = sub i32 %t908, 1
  %t910 = icmp slt i32 %t909, 0
  br i1 %t910, label %L20100, label %arith_if_zero26
arith_if_zero26:
  %t911 = icmp eq i32 %t909, 0
  br i1 %t911, label %L10100, label %L20100
L30100:
  %t912 = load i32, ptr %t7
  %t913 = add i32 %t912, 1
  store i32 %t913, ptr %t7
  br label %bb228
bb228:
  %t914 = load i32, ptr %t4
  %t915 = load i32, ptr %t9
  %t916 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t917 = alloca i32, i32 1
  %t918 = getelementptr i32, ptr %t917, i32 0
  store i32 %t915, ptr %t918
  %t919 = alloca ptr, i32 1
  %t920 = getelementptr ptr, ptr %t919, i32 0
  store ptr %t918, ptr %t920
  %t921 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t914, ptr %t916, ptr %t919, ptr %t921, i32 1, i32 0)
  br label %bb229
bb229:
  %t922 = load i32, ptr %t8
  %t923 = icmp slt i32 %t922, 0
  br i1 %t923, label %L10100, label %arith_if_zero27
arith_if_zero27:
  %t924 = icmp eq i32 %t922, 0
  br i1 %t924, label %L111, label %L20100
L10100:
  %t925 = load i32, ptr %t5
  %t926 = add i32 %t925, 1
  store i32 %t926, ptr %t5
  br label %bb231
bb231:
  %t927 = load i32, ptr %t4
  %t928 = load i32, ptr %t9
  %t929 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t930 = alloca i32, i32 1
  %t931 = getelementptr i32, ptr %t930, i32 0
  store i32 %t928, ptr %t931
  %t932 = alloca ptr, i32 1
  %t933 = getelementptr ptr, ptr %t932, i32 0
  store ptr %t931, ptr %t933
  %t934 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t927, ptr %t929, ptr %t932, ptr %t934, i32 1, i32 0)
  br label %bb232
bb232:
  br label %L111
L20100:
  %t935 = load i32, ptr %t6
  %t936 = add i32 %t935, 1
  store i32 %t936, ptr %t6
  br label %bb234
bb234:
  %t937 = load i32, ptr %t4
  %t938 = load i32, ptr %t9
  %t939 = load i32, ptr %t23
  %t940 = load i32, ptr %t24
  %t941 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t942 = alloca i32, i32 3
  %t943 = getelementptr i32, ptr %t942, i32 0
  store i32 %t938, ptr %t943
  %t944 = getelementptr i32, ptr %t942, i32 1
  store i32 %t939, ptr %t944
  %t945 = getelementptr i32, ptr %t942, i32 2
  store i32 %t940, ptr %t945
  %t946 = alloca ptr, i32 3
  %t947 = getelementptr ptr, ptr %t946, i32 0
  store ptr %t943, ptr %t947
  %t948 = getelementptr ptr, ptr %t946, i32 1
  store ptr %t944, ptr %t948
  %t949 = getelementptr ptr, ptr %t946, i32 2
  store ptr %t945, ptr %t949
  %t950 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t937, ptr %t941, ptr %t946, ptr %t950, i32 3, i32 0)
  br label %L111
L111:
  br label %bb236
bb236:
  store i32 11, ptr %t9
  %t951 = load i32, ptr %t8
  %t952 = icmp slt i32 %t951, 0
  br i1 %t952, label %L30110, label %arith_if_zero28
arith_if_zero28:
  %t953 = icmp eq i32 %t951, 0
  br i1 %t953, label %L110, label %L30110
L110:
  br label %bb239
bb239:
  store i32 1, ptr %t23
  %t954 = load i32, ptr %t22
  %t955 = trunc i32 %t954 to i1
  %t956 = xor i1 %t955, true
  br i1 %t956, label %if_then29, label %bb241
if_then29:
  store i32 0, ptr %t23
  br label %bb241
bb241:
  store i32 0, ptr %t24
  br label %L40110
L40110:
  %t957 = load i32, ptr %t23
  %t958 = sub i32 %t957, 0
  %t959 = icmp slt i32 %t958, 0
  br i1 %t959, label %L20110, label %arith_if_zero30
arith_if_zero30:
  %t960 = icmp eq i32 %t958, 0
  br i1 %t960, label %L10110, label %L20110
L30110:
  %t961 = load i32, ptr %t7
  %t962 = add i32 %t961, 1
  store i32 %t962, ptr %t7
  br label %bb244
bb244:
  %t963 = load i32, ptr %t4
  %t964 = load i32, ptr %t9
  %t965 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t966 = alloca i32, i32 1
  %t967 = getelementptr i32, ptr %t966, i32 0
  store i32 %t964, ptr %t967
  %t968 = alloca ptr, i32 1
  %t969 = getelementptr ptr, ptr %t968, i32 0
  store ptr %t967, ptr %t969
  %t970 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t963, ptr %t965, ptr %t968, ptr %t970, i32 1, i32 0)
  br label %bb245
bb245:
  %t971 = load i32, ptr %t8
  %t972 = icmp slt i32 %t971, 0
  br i1 %t972, label %L10110, label %arith_if_zero31
arith_if_zero31:
  %t973 = icmp eq i32 %t971, 0
  br i1 %t973, label %L121, label %L20110
L10110:
  %t974 = load i32, ptr %t5
  %t975 = add i32 %t974, 1
  store i32 %t975, ptr %t5
  br label %bb247
bb247:
  %t976 = load i32, ptr %t4
  %t977 = load i32, ptr %t9
  %t978 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t979 = alloca i32, i32 1
  %t980 = getelementptr i32, ptr %t979, i32 0
  store i32 %t977, ptr %t980
  %t981 = alloca ptr, i32 1
  %t982 = getelementptr ptr, ptr %t981, i32 0
  store ptr %t980, ptr %t982
  %t983 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t976, ptr %t978, ptr %t981, ptr %t983, i32 1, i32 0)
  br label %bb248
bb248:
  br label %L121
L20110:
  %t984 = load i32, ptr %t6
  %t985 = add i32 %t984, 1
  store i32 %t985, ptr %t6
  br label %bb250
bb250:
  %t986 = load i32, ptr %t4
  %t987 = load i32, ptr %t9
  %t988 = load i32, ptr %t23
  %t989 = load i32, ptr %t24
  %t990 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t991 = alloca i32, i32 3
  %t992 = getelementptr i32, ptr %t991, i32 0
  store i32 %t987, ptr %t992
  %t993 = getelementptr i32, ptr %t991, i32 1
  store i32 %t988, ptr %t993
  %t994 = getelementptr i32, ptr %t991, i32 2
  store i32 %t989, ptr %t994
  %t995 = alloca ptr, i32 3
  %t996 = getelementptr ptr, ptr %t995, i32 0
  store ptr %t992, ptr %t996
  %t997 = getelementptr ptr, ptr %t995, i32 1
  store ptr %t993, ptr %t997
  %t998 = getelementptr ptr, ptr %t995, i32 2
  store ptr %t994, ptr %t998
  %t999 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t986, ptr %t990, ptr %t995, ptr %t999, i32 3, i32 0)
  br label %L121
L121:
  br label %bb252
bb252:
  %t1000 = zext i1 0 to i32
  store i32 %t1000, ptr %t21
  %t1001 = zext i1 1 to i32
  store i32 %t1001, ptr %t22
  br label %L122
L122:
  br label %bb255
bb255:
  %t1002 = load i32, ptr %t13
  %t1003 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1003, i32 521, i32 7)
  %t1004 = getelementptr [74 x i8], ptr @str54, i32 0, i32 0
  %t1005 = alloca ptr, i32 2
  %t1006 = getelementptr ptr, ptr %t1005, i32 0
  store ptr %t21, ptr %t1006
  %t1007 = getelementptr ptr, ptr %t1005, i32 1
  store ptr %t22, ptr %t1007
  %t1008 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1002, ptr %t1004, ptr %t1005, ptr %t1008, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb256
bb256:
  store i32 12, ptr %t9
  %t1009 = load i32, ptr %t8
  %t1010 = icmp slt i32 %t1009, 0
  br i1 %t1010, label %L30120, label %arith_if_zero32
arith_if_zero32:
  %t1011 = icmp eq i32 %t1009, 0
  br i1 %t1011, label %L120, label %L30120
L120:
  br label %bb259
bb259:
  store i32 0, ptr %t23
  %t1012 = load i32, ptr %t21
  %t1013 = trunc i32 %t1012 to i1
  br i1 %t1013, label %if_then33, label %bb261
if_then33:
  store i32 1, ptr %t23
  br label %bb261
bb261:
  store i32 1, ptr %t24
  br label %L40120
L40120:
  %t1014 = load i32, ptr %t23
  %t1015 = sub i32 %t1014, 1
  %t1016 = icmp slt i32 %t1015, 0
  br i1 %t1016, label %L20120, label %arith_if_zero34
arith_if_zero34:
  %t1017 = icmp eq i32 %t1015, 0
  br i1 %t1017, label %L10120, label %L20120
L30120:
  %t1018 = load i32, ptr %t7
  %t1019 = add i32 %t1018, 1
  store i32 %t1019, ptr %t7
  br label %bb264
bb264:
  %t1020 = load i32, ptr %t4
  %t1021 = load i32, ptr %t9
  %t1022 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1023 = alloca i32, i32 1
  %t1024 = getelementptr i32, ptr %t1023, i32 0
  store i32 %t1021, ptr %t1024
  %t1025 = alloca ptr, i32 1
  %t1026 = getelementptr ptr, ptr %t1025, i32 0
  store ptr %t1024, ptr %t1026
  %t1027 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1020, ptr %t1022, ptr %t1025, ptr %t1027, i32 1, i32 0)
  br label %bb265
bb265:
  %t1028 = load i32, ptr %t8
  %t1029 = icmp slt i32 %t1028, 0
  br i1 %t1029, label %L10120, label %arith_if_zero35
arith_if_zero35:
  %t1030 = icmp eq i32 %t1028, 0
  br i1 %t1030, label %L131, label %L20120
L10120:
  %t1031 = load i32, ptr %t5
  %t1032 = add i32 %t1031, 1
  store i32 %t1032, ptr %t5
  br label %bb267
bb267:
  %t1033 = load i32, ptr %t4
  %t1034 = load i32, ptr %t9
  %t1035 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1036 = alloca i32, i32 1
  %t1037 = getelementptr i32, ptr %t1036, i32 0
  store i32 %t1034, ptr %t1037
  %t1038 = alloca ptr, i32 1
  %t1039 = getelementptr ptr, ptr %t1038, i32 0
  store ptr %t1037, ptr %t1039
  %t1040 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1033, ptr %t1035, ptr %t1038, ptr %t1040, i32 1, i32 0)
  br label %bb268
bb268:
  br label %L131
L20120:
  %t1041 = load i32, ptr %t6
  %t1042 = add i32 %t1041, 1
  store i32 %t1042, ptr %t6
  br label %bb270
bb270:
  %t1043 = load i32, ptr %t4
  %t1044 = load i32, ptr %t9
  %t1045 = load i32, ptr %t23
  %t1046 = load i32, ptr %t24
  %t1047 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1048 = alloca i32, i32 3
  %t1049 = getelementptr i32, ptr %t1048, i32 0
  store i32 %t1044, ptr %t1049
  %t1050 = getelementptr i32, ptr %t1048, i32 1
  store i32 %t1045, ptr %t1050
  %t1051 = getelementptr i32, ptr %t1048, i32 2
  store i32 %t1046, ptr %t1051
  %t1052 = alloca ptr, i32 3
  %t1053 = getelementptr ptr, ptr %t1052, i32 0
  store ptr %t1049, ptr %t1053
  %t1054 = getelementptr ptr, ptr %t1052, i32 1
  store ptr %t1050, ptr %t1054
  %t1055 = getelementptr ptr, ptr %t1052, i32 2
  store ptr %t1051, ptr %t1055
  %t1056 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1043, ptr %t1047, ptr %t1052, ptr %t1056, i32 3, i32 0)
  br label %L131
L131:
  br label %bb272
bb272:
  store i32 13, ptr %t9
  %t1057 = load i32, ptr %t8
  %t1058 = icmp slt i32 %t1057, 0
  br i1 %t1058, label %L30130, label %arith_if_zero36
arith_if_zero36:
  %t1059 = icmp eq i32 %t1057, 0
  br i1 %t1059, label %L130, label %L30130
L130:
  br label %bb275
bb275:
  store i32 1, ptr %t23
  %t1060 = load i32, ptr %t22
  %t1061 = trunc i32 %t1060 to i1
  %t1062 = xor i1 %t1061, true
  br i1 %t1062, label %if_then37, label %bb277
if_then37:
  store i32 0, ptr %t23
  br label %bb277
bb277:
  store i32 0, ptr %t24
  br label %L40130
L40130:
  %t1063 = load i32, ptr %t23
  %t1064 = sub i32 %t1063, 0
  %t1065 = icmp slt i32 %t1064, 0
  br i1 %t1065, label %L20130, label %arith_if_zero38
arith_if_zero38:
  %t1066 = icmp eq i32 %t1064, 0
  br i1 %t1066, label %L10130, label %L20130
L30130:
  %t1067 = load i32, ptr %t7
  %t1068 = add i32 %t1067, 1
  store i32 %t1068, ptr %t7
  br label %bb280
bb280:
  %t1069 = load i32, ptr %t4
  %t1070 = load i32, ptr %t9
  %t1071 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1072 = alloca i32, i32 1
  %t1073 = getelementptr i32, ptr %t1072, i32 0
  store i32 %t1070, ptr %t1073
  %t1074 = alloca ptr, i32 1
  %t1075 = getelementptr ptr, ptr %t1074, i32 0
  store ptr %t1073, ptr %t1075
  %t1076 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1069, ptr %t1071, ptr %t1074, ptr %t1076, i32 1, i32 0)
  br label %bb281
bb281:
  %t1077 = load i32, ptr %t8
  %t1078 = icmp slt i32 %t1077, 0
  br i1 %t1078, label %L10130, label %arith_if_zero39
arith_if_zero39:
  %t1079 = icmp eq i32 %t1077, 0
  br i1 %t1079, label %L141, label %L20130
L10130:
  %t1080 = load i32, ptr %t5
  %t1081 = add i32 %t1080, 1
  store i32 %t1081, ptr %t5
  br label %bb283
bb283:
  %t1082 = load i32, ptr %t4
  %t1083 = load i32, ptr %t9
  %t1084 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1085 = alloca i32, i32 1
  %t1086 = getelementptr i32, ptr %t1085, i32 0
  store i32 %t1083, ptr %t1086
  %t1087 = alloca ptr, i32 1
  %t1088 = getelementptr ptr, ptr %t1087, i32 0
  store ptr %t1086, ptr %t1088
  %t1089 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1082, ptr %t1084, ptr %t1087, ptr %t1089, i32 1, i32 0)
  br label %bb284
bb284:
  br label %L141
L20130:
  %t1090 = load i32, ptr %t6
  %t1091 = add i32 %t1090, 1
  store i32 %t1091, ptr %t6
  br label %bb286
bb286:
  %t1092 = load i32, ptr %t4
  %t1093 = load i32, ptr %t9
  %t1094 = load i32, ptr %t23
  %t1095 = load i32, ptr %t24
  %t1096 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1097 = alloca i32, i32 3
  %t1098 = getelementptr i32, ptr %t1097, i32 0
  store i32 %t1093, ptr %t1098
  %t1099 = getelementptr i32, ptr %t1097, i32 1
  store i32 %t1094, ptr %t1099
  %t1100 = getelementptr i32, ptr %t1097, i32 2
  store i32 %t1095, ptr %t1100
  %t1101 = alloca ptr, i32 3
  %t1102 = getelementptr ptr, ptr %t1101, i32 0
  store ptr %t1098, ptr %t1102
  %t1103 = getelementptr ptr, ptr %t1101, i32 1
  store ptr %t1099, ptr %t1103
  %t1104 = getelementptr ptr, ptr %t1101, i32 2
  store ptr %t1100, ptr %t1104
  %t1105 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1092, ptr %t1096, ptr %t1101, ptr %t1105, i32 3, i32 0)
  br label %L141
L141:
  br label %bb288
bb288:
  %t1106 = zext i1 0 to i32
  store i32 %t1106, ptr %t21
  %t1107 = zext i1 1 to i32
  store i32 %t1107, ptr %t22
  br label %L142
L142:
  br label %bb291
bb291:
  %t1108 = load i32, ptr %t13
  %t1109 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1109, i32 582, i32 7)
  %t1110 = getelementptr [83 x i8], ptr @str55, i32 0, i32 0
  %t1111 = alloca ptr, i32 2
  %t1112 = getelementptr ptr, ptr %t1111, i32 0
  store ptr %t21, ptr %t1112
  %t1113 = getelementptr ptr, ptr %t1111, i32 1
  store ptr %t22, ptr %t1113
  %t1114 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1108, ptr %t1110, ptr %t1111, ptr %t1114, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb292
bb292:
  store i32 14, ptr %t9
  %t1115 = load i32, ptr %t8
  %t1116 = icmp slt i32 %t1115, 0
  br i1 %t1116, label %L30140, label %arith_if_zero40
arith_if_zero40:
  %t1117 = icmp eq i32 %t1115, 0
  br i1 %t1117, label %L140, label %L30140
L140:
  br label %bb295
bb295:
  store i32 0, ptr %t23
  %t1118 = load i32, ptr %t21
  %t1119 = trunc i32 %t1118 to i1
  br i1 %t1119, label %if_then41, label %bb297
if_then41:
  store i32 1, ptr %t23
  br label %bb297
bb297:
  store i32 1, ptr %t24
  br label %L40140
L40140:
  %t1120 = load i32, ptr %t23
  %t1121 = sub i32 %t1120, 1
  %t1122 = icmp slt i32 %t1121, 0
  br i1 %t1122, label %L20140, label %arith_if_zero42
arith_if_zero42:
  %t1123 = icmp eq i32 %t1121, 0
  br i1 %t1123, label %L10140, label %L20140
L30140:
  %t1124 = load i32, ptr %t7
  %t1125 = add i32 %t1124, 1
  store i32 %t1125, ptr %t7
  br label %bb300
bb300:
  %t1126 = load i32, ptr %t4
  %t1127 = load i32, ptr %t9
  %t1128 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1129 = alloca i32, i32 1
  %t1130 = getelementptr i32, ptr %t1129, i32 0
  store i32 %t1127, ptr %t1130
  %t1131 = alloca ptr, i32 1
  %t1132 = getelementptr ptr, ptr %t1131, i32 0
  store ptr %t1130, ptr %t1132
  %t1133 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1126, ptr %t1128, ptr %t1131, ptr %t1133, i32 1, i32 0)
  br label %bb301
bb301:
  %t1134 = load i32, ptr %t8
  %t1135 = icmp slt i32 %t1134, 0
  br i1 %t1135, label %L10140, label %arith_if_zero43
arith_if_zero43:
  %t1136 = icmp eq i32 %t1134, 0
  br i1 %t1136, label %L151, label %L20140
L10140:
  %t1137 = load i32, ptr %t5
  %t1138 = add i32 %t1137, 1
  store i32 %t1138, ptr %t5
  br label %bb303
bb303:
  %t1139 = load i32, ptr %t4
  %t1140 = load i32, ptr %t9
  %t1141 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1142 = alloca i32, i32 1
  %t1143 = getelementptr i32, ptr %t1142, i32 0
  store i32 %t1140, ptr %t1143
  %t1144 = alloca ptr, i32 1
  %t1145 = getelementptr ptr, ptr %t1144, i32 0
  store ptr %t1143, ptr %t1145
  %t1146 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1139, ptr %t1141, ptr %t1144, ptr %t1146, i32 1, i32 0)
  br label %bb304
bb304:
  br label %L151
L20140:
  %t1147 = load i32, ptr %t6
  %t1148 = add i32 %t1147, 1
  store i32 %t1148, ptr %t6
  br label %bb306
bb306:
  %t1149 = load i32, ptr %t4
  %t1150 = load i32, ptr %t9
  %t1151 = load i32, ptr %t23
  %t1152 = load i32, ptr %t24
  %t1153 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1154 = alloca i32, i32 3
  %t1155 = getelementptr i32, ptr %t1154, i32 0
  store i32 %t1150, ptr %t1155
  %t1156 = getelementptr i32, ptr %t1154, i32 1
  store i32 %t1151, ptr %t1156
  %t1157 = getelementptr i32, ptr %t1154, i32 2
  store i32 %t1152, ptr %t1157
  %t1158 = alloca ptr, i32 3
  %t1159 = getelementptr ptr, ptr %t1158, i32 0
  store ptr %t1155, ptr %t1159
  %t1160 = getelementptr ptr, ptr %t1158, i32 1
  store ptr %t1156, ptr %t1160
  %t1161 = getelementptr ptr, ptr %t1158, i32 2
  store ptr %t1157, ptr %t1161
  %t1162 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1149, ptr %t1153, ptr %t1158, ptr %t1162, i32 3, i32 0)
  br label %L151
L151:
  br label %bb308
bb308:
  store i32 15, ptr %t9
  %t1163 = load i32, ptr %t8
  %t1164 = icmp slt i32 %t1163, 0
  br i1 %t1164, label %L30150, label %arith_if_zero44
arith_if_zero44:
  %t1165 = icmp eq i32 %t1163, 0
  br i1 %t1165, label %L150, label %L30150
L150:
  br label %bb311
bb311:
  store i32 1, ptr %t23
  %t1166 = load i32, ptr %t22
  %t1167 = trunc i32 %t1166 to i1
  %t1168 = xor i1 %t1167, true
  br i1 %t1168, label %if_then45, label %bb313
if_then45:
  store i32 0, ptr %t23
  br label %bb313
bb313:
  store i32 0, ptr %t24
  br label %L40150
L40150:
  %t1169 = load i32, ptr %t23
  %t1170 = sub i32 %t1169, 0
  %t1171 = icmp slt i32 %t1170, 0
  br i1 %t1171, label %L20150, label %arith_if_zero46
arith_if_zero46:
  %t1172 = icmp eq i32 %t1170, 0
  br i1 %t1172, label %L10150, label %L20150
L30150:
  %t1173 = load i32, ptr %t7
  %t1174 = add i32 %t1173, 1
  store i32 %t1174, ptr %t7
  br label %bb316
bb316:
  %t1175 = load i32, ptr %t4
  %t1176 = load i32, ptr %t9
  %t1177 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1178 = alloca i32, i32 1
  %t1179 = getelementptr i32, ptr %t1178, i32 0
  store i32 %t1176, ptr %t1179
  %t1180 = alloca ptr, i32 1
  %t1181 = getelementptr ptr, ptr %t1180, i32 0
  store ptr %t1179, ptr %t1181
  %t1182 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1175, ptr %t1177, ptr %t1180, ptr %t1182, i32 1, i32 0)
  br label %bb317
bb317:
  %t1183 = load i32, ptr %t8
  %t1184 = icmp slt i32 %t1183, 0
  br i1 %t1184, label %L10150, label %arith_if_zero47
arith_if_zero47:
  %t1185 = icmp eq i32 %t1183, 0
  br i1 %t1185, label %L161, label %L20150
L10150:
  %t1186 = load i32, ptr %t5
  %t1187 = add i32 %t1186, 1
  store i32 %t1187, ptr %t5
  br label %bb319
bb319:
  %t1188 = load i32, ptr %t4
  %t1189 = load i32, ptr %t9
  %t1190 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1191 = alloca i32, i32 1
  %t1192 = getelementptr i32, ptr %t1191, i32 0
  store i32 %t1189, ptr %t1192
  %t1193 = alloca ptr, i32 1
  %t1194 = getelementptr ptr, ptr %t1193, i32 0
  store ptr %t1192, ptr %t1194
  %t1195 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1188, ptr %t1190, ptr %t1193, ptr %t1195, i32 1, i32 0)
  br label %bb320
bb320:
  br label %L161
L20150:
  %t1196 = load i32, ptr %t6
  %t1197 = add i32 %t1196, 1
  store i32 %t1197, ptr %t6
  br label %bb322
bb322:
  %t1198 = load i32, ptr %t4
  %t1199 = load i32, ptr %t9
  %t1200 = load i32, ptr %t23
  %t1201 = load i32, ptr %t24
  %t1202 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1203 = alloca i32, i32 3
  %t1204 = getelementptr i32, ptr %t1203, i32 0
  store i32 %t1199, ptr %t1204
  %t1205 = getelementptr i32, ptr %t1203, i32 1
  store i32 %t1200, ptr %t1205
  %t1206 = getelementptr i32, ptr %t1203, i32 2
  store i32 %t1201, ptr %t1206
  %t1207 = alloca ptr, i32 3
  %t1208 = getelementptr ptr, ptr %t1207, i32 0
  store ptr %t1204, ptr %t1208
  %t1209 = getelementptr ptr, ptr %t1207, i32 1
  store ptr %t1205, ptr %t1209
  %t1210 = getelementptr ptr, ptr %t1207, i32 2
  store ptr %t1206, ptr %t1210
  %t1211 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1198, ptr %t1202, ptr %t1207, ptr %t1211, i32 3, i32 0)
  br label %L161
L161:
  br label %bb324
bb324:
  %t1212 = zext i1 0 to i32
  store i32 %t1212, ptr %t21
  %t1213 = zext i1 1 to i32
  store i32 %t1213, ptr %t22
  br label %L162
L162:
  br label %bb327
bb327:
  %t1214 = load i32, ptr %t13
  %t1215 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1215, i32 641, i32 7)
  %t1216 = getelementptr [75 x i8], ptr @str56, i32 0, i32 0
  %t1217 = alloca ptr, i32 2
  %t1218 = getelementptr ptr, ptr %t1217, i32 0
  store ptr %t21, ptr %t1218
  %t1219 = getelementptr ptr, ptr %t1217, i32 1
  store ptr %t22, ptr %t1219
  %t1220 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1214, ptr %t1216, ptr %t1217, ptr %t1220, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb328
bb328:
  store i32 16, ptr %t9
  %t1221 = load i32, ptr %t8
  %t1222 = icmp slt i32 %t1221, 0
  br i1 %t1222, label %L30160, label %arith_if_zero48
arith_if_zero48:
  %t1223 = icmp eq i32 %t1221, 0
  br i1 %t1223, label %L160, label %L30160
L160:
  br label %bb331
bb331:
  store i32 0, ptr %t23
  %t1224 = load i32, ptr %t21
  %t1225 = trunc i32 %t1224 to i1
  br i1 %t1225, label %if_then49, label %bb333
if_then49:
  store i32 1, ptr %t23
  br label %bb333
bb333:
  store i32 1, ptr %t24
  br label %L40160
L40160:
  %t1226 = load i32, ptr %t23
  %t1227 = sub i32 %t1226, 1
  %t1228 = icmp slt i32 %t1227, 0
  br i1 %t1228, label %L20160, label %arith_if_zero50
arith_if_zero50:
  %t1229 = icmp eq i32 %t1227, 0
  br i1 %t1229, label %L10160, label %L20160
L30160:
  %t1230 = load i32, ptr %t7
  %t1231 = add i32 %t1230, 1
  store i32 %t1231, ptr %t7
  br label %bb336
bb336:
  %t1232 = load i32, ptr %t4
  %t1233 = load i32, ptr %t9
  %t1234 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1235 = alloca i32, i32 1
  %t1236 = getelementptr i32, ptr %t1235, i32 0
  store i32 %t1233, ptr %t1236
  %t1237 = alloca ptr, i32 1
  %t1238 = getelementptr ptr, ptr %t1237, i32 0
  store ptr %t1236, ptr %t1238
  %t1239 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1232, ptr %t1234, ptr %t1237, ptr %t1239, i32 1, i32 0)
  br label %bb337
bb337:
  %t1240 = load i32, ptr %t8
  %t1241 = icmp slt i32 %t1240, 0
  br i1 %t1241, label %L10160, label %arith_if_zero51
arith_if_zero51:
  %t1242 = icmp eq i32 %t1240, 0
  br i1 %t1242, label %L171, label %L20160
L10160:
  %t1243 = load i32, ptr %t5
  %t1244 = add i32 %t1243, 1
  store i32 %t1244, ptr %t5
  br label %bb339
bb339:
  %t1245 = load i32, ptr %t4
  %t1246 = load i32, ptr %t9
  %t1247 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1248 = alloca i32, i32 1
  %t1249 = getelementptr i32, ptr %t1248, i32 0
  store i32 %t1246, ptr %t1249
  %t1250 = alloca ptr, i32 1
  %t1251 = getelementptr ptr, ptr %t1250, i32 0
  store ptr %t1249, ptr %t1251
  %t1252 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1245, ptr %t1247, ptr %t1250, ptr %t1252, i32 1, i32 0)
  br label %bb340
bb340:
  br label %L171
L20160:
  %t1253 = load i32, ptr %t6
  %t1254 = add i32 %t1253, 1
  store i32 %t1254, ptr %t6
  br label %bb342
bb342:
  %t1255 = load i32, ptr %t4
  %t1256 = load i32, ptr %t9
  %t1257 = load i32, ptr %t23
  %t1258 = load i32, ptr %t24
  %t1259 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1260 = alloca i32, i32 3
  %t1261 = getelementptr i32, ptr %t1260, i32 0
  store i32 %t1256, ptr %t1261
  %t1262 = getelementptr i32, ptr %t1260, i32 1
  store i32 %t1257, ptr %t1262
  %t1263 = getelementptr i32, ptr %t1260, i32 2
  store i32 %t1258, ptr %t1263
  %t1264 = alloca ptr, i32 3
  %t1265 = getelementptr ptr, ptr %t1264, i32 0
  store ptr %t1261, ptr %t1265
  %t1266 = getelementptr ptr, ptr %t1264, i32 1
  store ptr %t1262, ptr %t1266
  %t1267 = getelementptr ptr, ptr %t1264, i32 2
  store ptr %t1263, ptr %t1267
  %t1268 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1255, ptr %t1259, ptr %t1264, ptr %t1268, i32 3, i32 0)
  br label %L171
L171:
  br label %bb344
bb344:
  store i32 17, ptr %t9
  %t1269 = load i32, ptr %t8
  %t1270 = icmp slt i32 %t1269, 0
  br i1 %t1270, label %L30170, label %arith_if_zero52
arith_if_zero52:
  %t1271 = icmp eq i32 %t1269, 0
  br i1 %t1271, label %L170, label %L30170
L170:
  br label %bb347
bb347:
  store i32 1, ptr %t23
  %t1272 = load i32, ptr %t22
  %t1273 = trunc i32 %t1272 to i1
  %t1274 = xor i1 %t1273, true
  br i1 %t1274, label %if_then53, label %bb349
if_then53:
  store i32 0, ptr %t23
  br label %bb349
bb349:
  store i32 0, ptr %t24
  br label %L40170
L40170:
  %t1275 = load i32, ptr %t23
  %t1276 = sub i32 %t1275, 0
  %t1277 = icmp slt i32 %t1276, 0
  br i1 %t1277, label %L20170, label %arith_if_zero54
arith_if_zero54:
  %t1278 = icmp eq i32 %t1276, 0
  br i1 %t1278, label %L10170, label %L20170
L30170:
  %t1279 = load i32, ptr %t7
  %t1280 = add i32 %t1279, 1
  store i32 %t1280, ptr %t7
  br label %bb352
bb352:
  %t1281 = load i32, ptr %t4
  %t1282 = load i32, ptr %t9
  %t1283 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1284 = alloca i32, i32 1
  %t1285 = getelementptr i32, ptr %t1284, i32 0
  store i32 %t1282, ptr %t1285
  %t1286 = alloca ptr, i32 1
  %t1287 = getelementptr ptr, ptr %t1286, i32 0
  store ptr %t1285, ptr %t1287
  %t1288 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1281, ptr %t1283, ptr %t1286, ptr %t1288, i32 1, i32 0)
  br label %bb353
bb353:
  %t1289 = load i32, ptr %t8
  %t1290 = icmp slt i32 %t1289, 0
  br i1 %t1290, label %L10170, label %arith_if_zero55
arith_if_zero55:
  %t1291 = icmp eq i32 %t1289, 0
  br i1 %t1291, label %L181, label %L20170
L10170:
  %t1292 = load i32, ptr %t5
  %t1293 = add i32 %t1292, 1
  store i32 %t1293, ptr %t5
  br label %bb355
bb355:
  %t1294 = load i32, ptr %t4
  %t1295 = load i32, ptr %t9
  %t1296 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1297 = alloca i32, i32 1
  %t1298 = getelementptr i32, ptr %t1297, i32 0
  store i32 %t1295, ptr %t1298
  %t1299 = alloca ptr, i32 1
  %t1300 = getelementptr ptr, ptr %t1299, i32 0
  store ptr %t1298, ptr %t1300
  %t1301 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1294, ptr %t1296, ptr %t1299, ptr %t1301, i32 1, i32 0)
  br label %bb356
bb356:
  br label %L181
L20170:
  %t1302 = load i32, ptr %t6
  %t1303 = add i32 %t1302, 1
  store i32 %t1303, ptr %t6
  br label %bb358
bb358:
  %t1304 = load i32, ptr %t4
  %t1305 = load i32, ptr %t9
  %t1306 = load i32, ptr %t23
  %t1307 = load i32, ptr %t24
  %t1308 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1309 = alloca i32, i32 3
  %t1310 = getelementptr i32, ptr %t1309, i32 0
  store i32 %t1305, ptr %t1310
  %t1311 = getelementptr i32, ptr %t1309, i32 1
  store i32 %t1306, ptr %t1311
  %t1312 = getelementptr i32, ptr %t1309, i32 2
  store i32 %t1307, ptr %t1312
  %t1313 = alloca ptr, i32 3
  %t1314 = getelementptr ptr, ptr %t1313, i32 0
  store ptr %t1310, ptr %t1314
  %t1315 = getelementptr ptr, ptr %t1313, i32 1
  store ptr %t1311, ptr %t1315
  %t1316 = getelementptr ptr, ptr %t1313, i32 2
  store ptr %t1312, ptr %t1316
  %t1317 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1304, ptr %t1308, ptr %t1313, ptr %t1317, i32 3, i32 0)
  br label %L181
L181:
  br label %bb360
bb360:
  %t1318 = zext i1 0 to i32
  store i32 %t1318, ptr %t21
  %t1319 = zext i1 1 to i32
  store i32 %t1319, ptr %t22
  br label %L182
L182:
  br label %bb363
bb363:
  %t1320 = load i32, ptr %t13
  %t1321 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1321, i32 704, i32 7)
  %t1322 = getelementptr [66 x i8], ptr @str57, i32 0, i32 0
  %t1323 = alloca ptr, i32 2
  %t1324 = getelementptr ptr, ptr %t1323, i32 0
  store ptr %t21, ptr %t1324
  %t1325 = getelementptr ptr, ptr %t1323, i32 1
  store ptr %t22, ptr %t1325
  %t1326 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1320, ptr %t1322, ptr %t1323, ptr %t1326, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb364
bb364:
  store i32 18, ptr %t9
  %t1327 = load i32, ptr %t8
  %t1328 = icmp slt i32 %t1327, 0
  br i1 %t1328, label %L30180, label %arith_if_zero56
arith_if_zero56:
  %t1329 = icmp eq i32 %t1327, 0
  br i1 %t1329, label %L180, label %L30180
L180:
  br label %bb367
bb367:
  store i32 0, ptr %t23
  %t1330 = load i32, ptr %t21
  %t1331 = trunc i32 %t1330 to i1
  br i1 %t1331, label %if_then57, label %bb369
if_then57:
  store i32 1, ptr %t23
  br label %bb369
bb369:
  store i32 1, ptr %t24
  br label %L40180
L40180:
  %t1332 = load i32, ptr %t23
  %t1333 = sub i32 %t1332, 1
  %t1334 = icmp slt i32 %t1333, 0
  br i1 %t1334, label %L20180, label %arith_if_zero58
arith_if_zero58:
  %t1335 = icmp eq i32 %t1333, 0
  br i1 %t1335, label %L10180, label %L20180
L30180:
  %t1336 = load i32, ptr %t7
  %t1337 = add i32 %t1336, 1
  store i32 %t1337, ptr %t7
  br label %bb372
bb372:
  %t1338 = load i32, ptr %t4
  %t1339 = load i32, ptr %t9
  %t1340 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1341 = alloca i32, i32 1
  %t1342 = getelementptr i32, ptr %t1341, i32 0
  store i32 %t1339, ptr %t1342
  %t1343 = alloca ptr, i32 1
  %t1344 = getelementptr ptr, ptr %t1343, i32 0
  store ptr %t1342, ptr %t1344
  %t1345 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1338, ptr %t1340, ptr %t1343, ptr %t1345, i32 1, i32 0)
  br label %bb373
bb373:
  %t1346 = load i32, ptr %t8
  %t1347 = icmp slt i32 %t1346, 0
  br i1 %t1347, label %L10180, label %arith_if_zero59
arith_if_zero59:
  %t1348 = icmp eq i32 %t1346, 0
  br i1 %t1348, label %L191, label %L20180
L10180:
  %t1349 = load i32, ptr %t5
  %t1350 = add i32 %t1349, 1
  store i32 %t1350, ptr %t5
  br label %bb375
bb375:
  %t1351 = load i32, ptr %t4
  %t1352 = load i32, ptr %t9
  %t1353 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1354 = alloca i32, i32 1
  %t1355 = getelementptr i32, ptr %t1354, i32 0
  store i32 %t1352, ptr %t1355
  %t1356 = alloca ptr, i32 1
  %t1357 = getelementptr ptr, ptr %t1356, i32 0
  store ptr %t1355, ptr %t1357
  %t1358 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1351, ptr %t1353, ptr %t1356, ptr %t1358, i32 1, i32 0)
  br label %bb376
bb376:
  br label %L191
L20180:
  %t1359 = load i32, ptr %t6
  %t1360 = add i32 %t1359, 1
  store i32 %t1360, ptr %t6
  br label %bb378
bb378:
  %t1361 = load i32, ptr %t4
  %t1362 = load i32, ptr %t9
  %t1363 = load i32, ptr %t23
  %t1364 = load i32, ptr %t24
  %t1365 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1366 = alloca i32, i32 3
  %t1367 = getelementptr i32, ptr %t1366, i32 0
  store i32 %t1362, ptr %t1367
  %t1368 = getelementptr i32, ptr %t1366, i32 1
  store i32 %t1363, ptr %t1368
  %t1369 = getelementptr i32, ptr %t1366, i32 2
  store i32 %t1364, ptr %t1369
  %t1370 = alloca ptr, i32 3
  %t1371 = getelementptr ptr, ptr %t1370, i32 0
  store ptr %t1367, ptr %t1371
  %t1372 = getelementptr ptr, ptr %t1370, i32 1
  store ptr %t1368, ptr %t1372
  %t1373 = getelementptr ptr, ptr %t1370, i32 2
  store ptr %t1369, ptr %t1373
  %t1374 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1361, ptr %t1365, ptr %t1370, ptr %t1374, i32 3, i32 0)
  br label %L191
L191:
  br label %bb380
bb380:
  store i32 19, ptr %t9
  %t1375 = load i32, ptr %t8
  %t1376 = icmp slt i32 %t1375, 0
  br i1 %t1376, label %L30190, label %arith_if_zero60
arith_if_zero60:
  %t1377 = icmp eq i32 %t1375, 0
  br i1 %t1377, label %L190, label %L30190
L190:
  br label %bb383
bb383:
  store i32 1, ptr %t23
  %t1378 = load i32, ptr %t22
  %t1379 = trunc i32 %t1378 to i1
  %t1380 = xor i1 %t1379, true
  br i1 %t1380, label %if_then61, label %bb385
if_then61:
  store i32 0, ptr %t23
  br label %bb385
bb385:
  store i32 0, ptr %t24
  br label %L40190
L40190:
  %t1381 = load i32, ptr %t23
  %t1382 = sub i32 %t1381, 0
  %t1383 = icmp slt i32 %t1382, 0
  br i1 %t1383, label %L20190, label %arith_if_zero62
arith_if_zero62:
  %t1384 = icmp eq i32 %t1382, 0
  br i1 %t1384, label %L10190, label %L20190
L30190:
  %t1385 = load i32, ptr %t7
  %t1386 = add i32 %t1385, 1
  store i32 %t1386, ptr %t7
  br label %bb388
bb388:
  %t1387 = load i32, ptr %t4
  %t1388 = load i32, ptr %t9
  %t1389 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1390 = alloca i32, i32 1
  %t1391 = getelementptr i32, ptr %t1390, i32 0
  store i32 %t1388, ptr %t1391
  %t1392 = alloca ptr, i32 1
  %t1393 = getelementptr ptr, ptr %t1392, i32 0
  store ptr %t1391, ptr %t1393
  %t1394 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1387, ptr %t1389, ptr %t1392, ptr %t1394, i32 1, i32 0)
  br label %bb389
bb389:
  %t1395 = load i32, ptr %t8
  %t1396 = icmp slt i32 %t1395, 0
  br i1 %t1396, label %L10190, label %arith_if_zero63
arith_if_zero63:
  %t1397 = icmp eq i32 %t1395, 0
  br i1 %t1397, label %L201, label %L20190
L10190:
  %t1398 = load i32, ptr %t5
  %t1399 = add i32 %t1398, 1
  store i32 %t1399, ptr %t5
  br label %bb391
bb391:
  %t1400 = load i32, ptr %t4
  %t1401 = load i32, ptr %t9
  %t1402 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1403 = alloca i32, i32 1
  %t1404 = getelementptr i32, ptr %t1403, i32 0
  store i32 %t1401, ptr %t1404
  %t1405 = alloca ptr, i32 1
  %t1406 = getelementptr ptr, ptr %t1405, i32 0
  store ptr %t1404, ptr %t1406
  %t1407 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1400, ptr %t1402, ptr %t1405, ptr %t1407, i32 1, i32 0)
  br label %bb392
bb392:
  br label %L201
L20190:
  %t1408 = load i32, ptr %t6
  %t1409 = add i32 %t1408, 1
  store i32 %t1409, ptr %t6
  br label %bb394
bb394:
  %t1410 = load i32, ptr %t4
  %t1411 = load i32, ptr %t9
  %t1412 = load i32, ptr %t23
  %t1413 = load i32, ptr %t24
  %t1414 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1415 = alloca i32, i32 3
  %t1416 = getelementptr i32, ptr %t1415, i32 0
  store i32 %t1411, ptr %t1416
  %t1417 = getelementptr i32, ptr %t1415, i32 1
  store i32 %t1412, ptr %t1417
  %t1418 = getelementptr i32, ptr %t1415, i32 2
  store i32 %t1413, ptr %t1418
  %t1419 = alloca ptr, i32 3
  %t1420 = getelementptr ptr, ptr %t1419, i32 0
  store ptr %t1416, ptr %t1420
  %t1421 = getelementptr ptr, ptr %t1419, i32 1
  store ptr %t1417, ptr %t1421
  %t1422 = getelementptr ptr, ptr %t1419, i32 2
  store ptr %t1418, ptr %t1422
  %t1423 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1410, ptr %t1414, ptr %t1419, ptr %t1423, i32 3, i32 0)
  br label %L201
L201:
  br label %bb396
bb396:
  store i32 20, ptr %t9
  %t1424 = load i32, ptr %t8
  %t1425 = icmp slt i32 %t1424, 0
  br i1 %t1425, label %L30200, label %arith_if_zero64
arith_if_zero64:
  %t1426 = icmp eq i32 %t1424, 0
  br i1 %t1426, label %L200, label %L30200
L200:
  br label %bb399
bb399:
  %t1427 = zext i1 0 to i32
  store i32 %t1427, ptr %t21
  %t1428 = zext i1 1 to i32
  store i32 %t1428, ptr %t22
  br label %L202
L202:
  br label %bb402
bb402:
  %t1429 = load i32, ptr %t13
  %t1430 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1430, i32 765, i32 7)
  %t1431 = getelementptr [75 x i8], ptr @str56, i32 0, i32 0
  %t1432 = alloca ptr, i32 2
  %t1433 = getelementptr ptr, ptr %t1432, i32 0
  store ptr %t21, ptr %t1433
  %t1434 = getelementptr ptr, ptr %t1432, i32 1
  store ptr %t22, ptr %t1434
  %t1435 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1429, ptr %t1431, ptr %t1432, ptr %t1435, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb403
bb403:
  store i32 0, ptr %t23
  %t1436 = load i32, ptr %t21
  %t1437 = trunc i32 %t1436 to i1
  br i1 %t1437, label %if_then65, label %bb405
if_then65:
  store i32 1, ptr %t23
  br label %bb405
bb405:
  store i32 1, ptr %t24
  br label %L40200
L40200:
  %t1438 = load i32, ptr %t23
  %t1439 = sub i32 %t1438, 1
  %t1440 = icmp slt i32 %t1439, 0
  br i1 %t1440, label %L20200, label %arith_if_zero66
arith_if_zero66:
  %t1441 = icmp eq i32 %t1439, 0
  br i1 %t1441, label %L10200, label %L20200
L30200:
  %t1442 = load i32, ptr %t7
  %t1443 = add i32 %t1442, 1
  store i32 %t1443, ptr %t7
  br label %bb408
bb408:
  %t1444 = load i32, ptr %t4
  %t1445 = load i32, ptr %t9
  %t1446 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1447 = alloca i32, i32 1
  %t1448 = getelementptr i32, ptr %t1447, i32 0
  store i32 %t1445, ptr %t1448
  %t1449 = alloca ptr, i32 1
  %t1450 = getelementptr ptr, ptr %t1449, i32 0
  store ptr %t1448, ptr %t1450
  %t1451 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1444, ptr %t1446, ptr %t1449, ptr %t1451, i32 1, i32 0)
  br label %bb409
bb409:
  %t1452 = load i32, ptr %t8
  %t1453 = icmp slt i32 %t1452, 0
  br i1 %t1453, label %L10200, label %arith_if_zero67
arith_if_zero67:
  %t1454 = icmp eq i32 %t1452, 0
  br i1 %t1454, label %L211, label %L20200
L10200:
  %t1455 = load i32, ptr %t5
  %t1456 = add i32 %t1455, 1
  store i32 %t1456, ptr %t5
  br label %bb411
bb411:
  %t1457 = load i32, ptr %t4
  %t1458 = load i32, ptr %t9
  %t1459 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1460 = alloca i32, i32 1
  %t1461 = getelementptr i32, ptr %t1460, i32 0
  store i32 %t1458, ptr %t1461
  %t1462 = alloca ptr, i32 1
  %t1463 = getelementptr ptr, ptr %t1462, i32 0
  store ptr %t1461, ptr %t1463
  %t1464 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1457, ptr %t1459, ptr %t1462, ptr %t1464, i32 1, i32 0)
  br label %bb412
bb412:
  br label %L211
L20200:
  %t1465 = load i32, ptr %t6
  %t1466 = add i32 %t1465, 1
  store i32 %t1466, ptr %t6
  br label %bb414
bb414:
  %t1467 = load i32, ptr %t4
  %t1468 = load i32, ptr %t9
  %t1469 = load i32, ptr %t23
  %t1470 = load i32, ptr %t24
  %t1471 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1472 = alloca i32, i32 3
  %t1473 = getelementptr i32, ptr %t1472, i32 0
  store i32 %t1468, ptr %t1473
  %t1474 = getelementptr i32, ptr %t1472, i32 1
  store i32 %t1469, ptr %t1474
  %t1475 = getelementptr i32, ptr %t1472, i32 2
  store i32 %t1470, ptr %t1475
  %t1476 = alloca ptr, i32 3
  %t1477 = getelementptr ptr, ptr %t1476, i32 0
  store ptr %t1473, ptr %t1477
  %t1478 = getelementptr ptr, ptr %t1476, i32 1
  store ptr %t1474, ptr %t1478
  %t1479 = getelementptr ptr, ptr %t1476, i32 2
  store ptr %t1475, ptr %t1479
  %t1480 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1467, ptr %t1471, ptr %t1476, ptr %t1480, i32 3, i32 0)
  br label %L211
L211:
  br label %bb416
bb416:
  store i32 21, ptr %t9
  %t1481 = load i32, ptr %t8
  %t1482 = icmp slt i32 %t1481, 0
  br i1 %t1482, label %L30210, label %arith_if_zero68
arith_if_zero68:
  %t1483 = icmp eq i32 %t1481, 0
  br i1 %t1483, label %L210, label %L30210
L210:
  br label %bb419
bb419:
  store i32 1, ptr %t23
  %t1484 = load i32, ptr %t22
  %t1485 = trunc i32 %t1484 to i1
  %t1486 = xor i1 %t1485, true
  br i1 %t1486, label %if_then69, label %bb421
if_then69:
  store i32 0, ptr %t23
  br label %bb421
bb421:
  store i32 0, ptr %t24
  br label %L40210
L40210:
  %t1487 = load i32, ptr %t23
  %t1488 = sub i32 %t1487, 0
  %t1489 = icmp slt i32 %t1488, 0
  br i1 %t1489, label %L20210, label %arith_if_zero70
arith_if_zero70:
  %t1490 = icmp eq i32 %t1488, 0
  br i1 %t1490, label %L10210, label %L20210
L30210:
  %t1491 = load i32, ptr %t7
  %t1492 = add i32 %t1491, 1
  store i32 %t1492, ptr %t7
  br label %bb424
bb424:
  %t1493 = load i32, ptr %t4
  %t1494 = load i32, ptr %t9
  %t1495 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1496 = alloca i32, i32 1
  %t1497 = getelementptr i32, ptr %t1496, i32 0
  store i32 %t1494, ptr %t1497
  %t1498 = alloca ptr, i32 1
  %t1499 = getelementptr ptr, ptr %t1498, i32 0
  store ptr %t1497, ptr %t1499
  %t1500 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1493, ptr %t1495, ptr %t1498, ptr %t1500, i32 1, i32 0)
  br label %bb425
bb425:
  %t1501 = load i32, ptr %t8
  %t1502 = icmp slt i32 %t1501, 0
  br i1 %t1502, label %L10210, label %arith_if_zero71
arith_if_zero71:
  %t1503 = icmp eq i32 %t1501, 0
  br i1 %t1503, label %L221, label %L20210
L10210:
  %t1504 = load i32, ptr %t5
  %t1505 = add i32 %t1504, 1
  store i32 %t1505, ptr %t5
  br label %bb427
bb427:
  %t1506 = load i32, ptr %t4
  %t1507 = load i32, ptr %t9
  %t1508 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1509 = alloca i32, i32 1
  %t1510 = getelementptr i32, ptr %t1509, i32 0
  store i32 %t1507, ptr %t1510
  %t1511 = alloca ptr, i32 1
  %t1512 = getelementptr ptr, ptr %t1511, i32 0
  store ptr %t1510, ptr %t1512
  %t1513 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1506, ptr %t1508, ptr %t1511, ptr %t1513, i32 1, i32 0)
  br label %bb428
bb428:
  br label %L221
L20210:
  %t1514 = load i32, ptr %t6
  %t1515 = add i32 %t1514, 1
  store i32 %t1515, ptr %t6
  br label %bb430
bb430:
  %t1516 = load i32, ptr %t4
  %t1517 = load i32, ptr %t9
  %t1518 = load i32, ptr %t23
  %t1519 = load i32, ptr %t24
  %t1520 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1521 = alloca i32, i32 3
  %t1522 = getelementptr i32, ptr %t1521, i32 0
  store i32 %t1517, ptr %t1522
  %t1523 = getelementptr i32, ptr %t1521, i32 1
  store i32 %t1518, ptr %t1523
  %t1524 = getelementptr i32, ptr %t1521, i32 2
  store i32 %t1519, ptr %t1524
  %t1525 = alloca ptr, i32 3
  %t1526 = getelementptr ptr, ptr %t1525, i32 0
  store ptr %t1522, ptr %t1526
  %t1527 = getelementptr ptr, ptr %t1525, i32 1
  store ptr %t1523, ptr %t1527
  %t1528 = getelementptr ptr, ptr %t1525, i32 2
  store ptr %t1524, ptr %t1528
  %t1529 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1516, ptr %t1520, ptr %t1525, ptr %t1529, i32 3, i32 0)
  br label %L221
L221:
  br label %bb432
bb432:
  store i32 22, ptr %t9
  %t1530 = load i32, ptr %t8
  %t1531 = icmp slt i32 %t1530, 0
  br i1 %t1531, label %L30220, label %arith_if_zero72
arith_if_zero72:
  %t1532 = icmp eq i32 %t1530, 0
  br i1 %t1532, label %L220, label %L30220
L220:
  br label %bb435
bb435:
  %t1533 = zext i1 0 to i32
  store i32 %t1533, ptr %t21
  %t1534 = zext i1 1 to i32
  store i32 %t1534, ptr %t22
  br label %L222
L222:
  br label %bb438
bb438:
  %t1535 = load i32, ptr %t13
  %t1536 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1536, i32 821, i32 7)
  %t1537 = getelementptr [69 x i8], ptr @str53, i32 0, i32 0
  %t1538 = alloca ptr, i32 2
  %t1539 = getelementptr ptr, ptr %t1538, i32 0
  store ptr %t21, ptr %t1539
  %t1540 = getelementptr ptr, ptr %t1538, i32 1
  store ptr %t22, ptr %t1540
  %t1541 = getelementptr [3 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1535, ptr %t1537, ptr %t1538, ptr %t1541, i32 2, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb439
bb439:
  store i32 0, ptr %t23
  %t1542 = load i32, ptr %t21
  %t1543 = trunc i32 %t1542 to i1
  br i1 %t1543, label %if_then73, label %bb441
if_then73:
  store i32 1, ptr %t23
  br label %bb441
bb441:
  store i32 1, ptr %t24
  br label %L40220
L40220:
  %t1544 = load i32, ptr %t23
  %t1545 = sub i32 %t1544, 1
  %t1546 = icmp slt i32 %t1545, 0
  br i1 %t1546, label %L20220, label %arith_if_zero74
arith_if_zero74:
  %t1547 = icmp eq i32 %t1545, 0
  br i1 %t1547, label %L10220, label %L20220
L30220:
  %t1548 = load i32, ptr %t7
  %t1549 = add i32 %t1548, 1
  store i32 %t1549, ptr %t7
  br label %bb444
bb444:
  %t1550 = load i32, ptr %t4
  %t1551 = load i32, ptr %t9
  %t1552 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1553 = alloca i32, i32 1
  %t1554 = getelementptr i32, ptr %t1553, i32 0
  store i32 %t1551, ptr %t1554
  %t1555 = alloca ptr, i32 1
  %t1556 = getelementptr ptr, ptr %t1555, i32 0
  store ptr %t1554, ptr %t1556
  %t1557 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1550, ptr %t1552, ptr %t1555, ptr %t1557, i32 1, i32 0)
  br label %bb445
bb445:
  %t1558 = load i32, ptr %t8
  %t1559 = icmp slt i32 %t1558, 0
  br i1 %t1559, label %L10220, label %arith_if_zero75
arith_if_zero75:
  %t1560 = icmp eq i32 %t1558, 0
  br i1 %t1560, label %L231, label %L20220
L10220:
  %t1561 = load i32, ptr %t5
  %t1562 = add i32 %t1561, 1
  store i32 %t1562, ptr %t5
  br label %bb447
bb447:
  %t1563 = load i32, ptr %t4
  %t1564 = load i32, ptr %t9
  %t1565 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1566 = alloca i32, i32 1
  %t1567 = getelementptr i32, ptr %t1566, i32 0
  store i32 %t1564, ptr %t1567
  %t1568 = alloca ptr, i32 1
  %t1569 = getelementptr ptr, ptr %t1568, i32 0
  store ptr %t1567, ptr %t1569
  %t1570 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1563, ptr %t1565, ptr %t1568, ptr %t1570, i32 1, i32 0)
  br label %bb448
bb448:
  br label %L231
L20220:
  %t1571 = load i32, ptr %t6
  %t1572 = add i32 %t1571, 1
  store i32 %t1572, ptr %t6
  br label %bb450
bb450:
  %t1573 = load i32, ptr %t4
  %t1574 = load i32, ptr %t9
  %t1575 = load i32, ptr %t23
  %t1576 = load i32, ptr %t24
  %t1577 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1578 = alloca i32, i32 3
  %t1579 = getelementptr i32, ptr %t1578, i32 0
  store i32 %t1574, ptr %t1579
  %t1580 = getelementptr i32, ptr %t1578, i32 1
  store i32 %t1575, ptr %t1580
  %t1581 = getelementptr i32, ptr %t1578, i32 2
  store i32 %t1576, ptr %t1581
  %t1582 = alloca ptr, i32 3
  %t1583 = getelementptr ptr, ptr %t1582, i32 0
  store ptr %t1579, ptr %t1583
  %t1584 = getelementptr ptr, ptr %t1582, i32 1
  store ptr %t1580, ptr %t1584
  %t1585 = getelementptr ptr, ptr %t1582, i32 2
  store ptr %t1581, ptr %t1585
  %t1586 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1573, ptr %t1577, ptr %t1582, ptr %t1586, i32 3, i32 0)
  br label %L231
L231:
  br label %bb452
bb452:
  store i32 23, ptr %t9
  %t1587 = load i32, ptr %t8
  %t1588 = icmp slt i32 %t1587, 0
  br i1 %t1588, label %L30230, label %arith_if_zero76
arith_if_zero76:
  %t1589 = icmp eq i32 %t1587, 0
  br i1 %t1589, label %L230, label %L30230
L230:
  br label %bb455
bb455:
  store i32 1, ptr %t23
  %t1590 = load i32, ptr %t22
  %t1591 = trunc i32 %t1590 to i1
  %t1592 = xor i1 %t1591, true
  br i1 %t1592, label %if_then77, label %bb457
if_then77:
  store i32 0, ptr %t23
  br label %bb457
bb457:
  store i32 0, ptr %t24
  br label %L40230
L40230:
  %t1593 = load i32, ptr %t23
  %t1594 = sub i32 %t1593, 0
  %t1595 = icmp slt i32 %t1594, 0
  br i1 %t1595, label %L20230, label %arith_if_zero78
arith_if_zero78:
  %t1596 = icmp eq i32 %t1594, 0
  br i1 %t1596, label %L10230, label %L20230
L30230:
  %t1597 = load i32, ptr %t7
  %t1598 = add i32 %t1597, 1
  store i32 %t1598, ptr %t7
  br label %bb460
bb460:
  %t1599 = load i32, ptr %t4
  %t1600 = load i32, ptr %t9
  %t1601 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1602 = alloca i32, i32 1
  %t1603 = getelementptr i32, ptr %t1602, i32 0
  store i32 %t1600, ptr %t1603
  %t1604 = alloca ptr, i32 1
  %t1605 = getelementptr ptr, ptr %t1604, i32 0
  store ptr %t1603, ptr %t1605
  %t1606 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1599, ptr %t1601, ptr %t1604, ptr %t1606, i32 1, i32 0)
  br label %bb461
bb461:
  %t1607 = load i32, ptr %t8
  %t1608 = icmp slt i32 %t1607, 0
  br i1 %t1608, label %L10230, label %arith_if_zero79
arith_if_zero79:
  %t1609 = icmp eq i32 %t1607, 0
  br i1 %t1609, label %L241, label %L20230
L10230:
  %t1610 = load i32, ptr %t5
  %t1611 = add i32 %t1610, 1
  store i32 %t1611, ptr %t5
  br label %bb463
bb463:
  %t1612 = load i32, ptr %t4
  %t1613 = load i32, ptr %t9
  %t1614 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1615 = alloca i32, i32 1
  %t1616 = getelementptr i32, ptr %t1615, i32 0
  store i32 %t1613, ptr %t1616
  %t1617 = alloca ptr, i32 1
  %t1618 = getelementptr ptr, ptr %t1617, i32 0
  store ptr %t1616, ptr %t1618
  %t1619 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1612, ptr %t1614, ptr %t1617, ptr %t1619, i32 1, i32 0)
  br label %bb464
bb464:
  br label %L241
L20230:
  %t1620 = load i32, ptr %t6
  %t1621 = add i32 %t1620, 1
  store i32 %t1621, ptr %t6
  br label %bb466
bb466:
  %t1622 = load i32, ptr %t4
  %t1623 = load i32, ptr %t9
  %t1624 = load i32, ptr %t23
  %t1625 = load i32, ptr %t24
  %t1626 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1627 = alloca i32, i32 3
  %t1628 = getelementptr i32, ptr %t1627, i32 0
  store i32 %t1623, ptr %t1628
  %t1629 = getelementptr i32, ptr %t1627, i32 1
  store i32 %t1624, ptr %t1629
  %t1630 = getelementptr i32, ptr %t1627, i32 2
  store i32 %t1625, ptr %t1630
  %t1631 = alloca ptr, i32 3
  %t1632 = getelementptr ptr, ptr %t1631, i32 0
  store ptr %t1628, ptr %t1632
  %t1633 = getelementptr ptr, ptr %t1631, i32 1
  store ptr %t1629, ptr %t1633
  %t1634 = getelementptr ptr, ptr %t1631, i32 2
  store ptr %t1630, ptr %t1634
  %t1635 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1622, ptr %t1626, ptr %t1631, ptr %t1635, i32 3, i32 0)
  br label %L241
L241:
  br label %bb468
bb468:
  store i32 24, ptr %t9
  %t1636 = load i32, ptr %t8
  %t1637 = icmp slt i32 %t1636, 0
  br i1 %t1637, label %L30240, label %arith_if_zero80
arith_if_zero80:
  %t1638 = icmp eq i32 %t1636, 0
  br i1 %t1638, label %L240, label %L30240
L240:
  br label %bb471
bb471:
  %t1639 = zext i1 0 to i32
  store i32 %t1639, ptr %t21
  br label %L242
L242:
  br label %bb473
bb473:
  %t1640 = load i32, ptr %t13
  %t1641 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1641, i32 877, i32 7)
  %t1642 = getelementptr [32 x i8], ptr @str58, i32 0, i32 0
  %t1643 = alloca ptr, i32 1
  %t1644 = getelementptr ptr, ptr %t1643, i32 0
  store ptr %t21, ptr %t1644
  %t1645 = getelementptr [2 x i8], ptr @str59, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1640, ptr %t1642, ptr %t1643, ptr %t1645, i32 1, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb474
bb474:
  store i32 0, ptr %t23
  %t1646 = load i32, ptr %t21
  %t1647 = trunc i32 %t1646 to i1
  br i1 %t1647, label %if_then81, label %bb476
if_then81:
  store i32 1, ptr %t23
  br label %bb476
bb476:
  store i32 1, ptr %t24
  br label %L40240
L40240:
  %t1648 = load i32, ptr %t23
  %t1649 = sub i32 %t1648, 1
  %t1650 = icmp slt i32 %t1649, 0
  br i1 %t1650, label %L20240, label %arith_if_zero82
arith_if_zero82:
  %t1651 = icmp eq i32 %t1649, 0
  br i1 %t1651, label %L10240, label %L20240
L30240:
  %t1652 = load i32, ptr %t7
  %t1653 = add i32 %t1652, 1
  store i32 %t1653, ptr %t7
  br label %bb479
bb479:
  %t1654 = load i32, ptr %t4
  %t1655 = load i32, ptr %t9
  %t1656 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1657 = alloca i32, i32 1
  %t1658 = getelementptr i32, ptr %t1657, i32 0
  store i32 %t1655, ptr %t1658
  %t1659 = alloca ptr, i32 1
  %t1660 = getelementptr ptr, ptr %t1659, i32 0
  store ptr %t1658, ptr %t1660
  %t1661 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1654, ptr %t1656, ptr %t1659, ptr %t1661, i32 1, i32 0)
  br label %bb480
bb480:
  %t1662 = load i32, ptr %t8
  %t1663 = icmp slt i32 %t1662, 0
  br i1 %t1663, label %L10240, label %arith_if_zero83
arith_if_zero83:
  %t1664 = icmp eq i32 %t1662, 0
  br i1 %t1664, label %L251, label %L20240
L10240:
  %t1665 = load i32, ptr %t5
  %t1666 = add i32 %t1665, 1
  store i32 %t1666, ptr %t5
  br label %bb482
bb482:
  %t1667 = load i32, ptr %t4
  %t1668 = load i32, ptr %t9
  %t1669 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1670 = alloca i32, i32 1
  %t1671 = getelementptr i32, ptr %t1670, i32 0
  store i32 %t1668, ptr %t1671
  %t1672 = alloca ptr, i32 1
  %t1673 = getelementptr ptr, ptr %t1672, i32 0
  store ptr %t1671, ptr %t1673
  %t1674 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1667, ptr %t1669, ptr %t1672, ptr %t1674, i32 1, i32 0)
  br label %bb483
bb483:
  br label %L251
L20240:
  %t1675 = load i32, ptr %t6
  %t1676 = add i32 %t1675, 1
  store i32 %t1676, ptr %t6
  br label %bb485
bb485:
  %t1677 = load i32, ptr %t4
  %t1678 = load i32, ptr %t9
  %t1679 = load i32, ptr %t23
  %t1680 = load i32, ptr %t24
  %t1681 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1682 = alloca i32, i32 3
  %t1683 = getelementptr i32, ptr %t1682, i32 0
  store i32 %t1678, ptr %t1683
  %t1684 = getelementptr i32, ptr %t1682, i32 1
  store i32 %t1679, ptr %t1684
  %t1685 = getelementptr i32, ptr %t1682, i32 2
  store i32 %t1680, ptr %t1685
  %t1686 = alloca ptr, i32 3
  %t1687 = getelementptr ptr, ptr %t1686, i32 0
  store ptr %t1683, ptr %t1687
  %t1688 = getelementptr ptr, ptr %t1686, i32 1
  store ptr %t1684, ptr %t1688
  %t1689 = getelementptr ptr, ptr %t1686, i32 2
  store ptr %t1685, ptr %t1689
  %t1690 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1677, ptr %t1681, ptr %t1686, ptr %t1690, i32 3, i32 0)
  br label %L251
L251:
  br label %bb487
bb487:
  store i32 25, ptr %t9
  %t1691 = load i32, ptr %t8
  %t1692 = icmp slt i32 %t1691, 0
  br i1 %t1692, label %L30250, label %arith_if_zero84
arith_if_zero84:
  %t1693 = icmp eq i32 %t1691, 0
  br i1 %t1693, label %L250, label %L30250
L250:
  br label %bb490
bb490:
  %t1694 = sext i32 1 to i64
  %t1695 = sub i64 %t1694, 1
  %t1696 = mul i64 %t1695, 1
  %t1697 = add i64 0, %t1696
  %t1698 = getelementptr i32, ptr %t0, i64 %t1697
  %t1699 = zext i1 0 to i32
  store i32 %t1699, ptr %t1698
  %t1700 = sext i32 2 to i64
  %t1701 = sub i64 %t1700, 1
  %t1702 = mul i64 %t1701, 1
  %t1703 = add i64 0, %t1702
  %t1704 = getelementptr i32, ptr %t0, i64 %t1703
  %t1705 = zext i1 1 to i32
  store i32 %t1705, ptr %t1704
  %t1706 = sext i32 3 to i64
  %t1707 = sub i64 %t1706, 1
  %t1708 = mul i64 %t1707, 1
  %t1709 = add i64 0, %t1708
  %t1710 = getelementptr i32, ptr %t0, i64 %t1709
  %t1711 = zext i1 0 to i32
  store i32 %t1711, ptr %t1710
  %t1712 = sext i32 4 to i64
  %t1713 = sub i64 %t1712, 1
  %t1714 = mul i64 %t1713, 1
  %t1715 = add i64 0, %t1714
  %t1716 = getelementptr i32, ptr %t0, i64 %t1715
  %t1717 = zext i1 1 to i32
  store i32 %t1717, ptr %t1716
  %t1718 = sext i32 5 to i64
  %t1719 = sub i64 %t1718, 1
  %t1720 = mul i64 %t1719, 1
  %t1721 = add i64 0, %t1720
  %t1722 = getelementptr i32, ptr %t0, i64 %t1721
  %t1723 = zext i1 0 to i32
  store i32 %t1723, ptr %t1722
  br label %L252
L252:
  br label %bb496
bb496:
  %t1724 = load i32, ptr %t13
  %t1725 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1725, i32 914, i32 7)
  %t1726 = sext i32 1 to i64
  %t1727 = sub i64 %t1726, 1
  %t1728 = mul i64 %t1727, 1
  %t1729 = add i64 0, %t1728
  %t1730 = getelementptr i32, ptr %t0, i64 %t1729
  %t1731 = sext i32 2 to i64
  %t1732 = sub i64 %t1731, 1
  %t1733 = mul i64 %t1732, 1
  %t1734 = add i64 0, %t1733
  %t1735 = getelementptr i32, ptr %t0, i64 %t1734
  %t1736 = sext i32 3 to i64
  %t1737 = sub i64 %t1736, 1
  %t1738 = mul i64 %t1737, 1
  %t1739 = add i64 0, %t1738
  %t1740 = getelementptr i32, ptr %t0, i64 %t1739
  %t1741 = sext i32 4 to i64
  %t1742 = sub i64 %t1741, 1
  %t1743 = mul i64 %t1742, 1
  %t1744 = add i64 0, %t1743
  %t1745 = getelementptr i32, ptr %t0, i64 %t1744
  %t1746 = sext i32 5 to i64
  %t1747 = sub i64 %t1746, 1
  %t1748 = mul i64 %t1747, 1
  %t1749 = add i64 0, %t1748
  %t1750 = getelementptr i32, ptr %t0, i64 %t1749
  %t1751 = getelementptr [91 x i8], ptr @str60, i32 0, i32 0
  %t1752 = alloca ptr, i32 5
  %t1753 = getelementptr ptr, ptr %t1752, i32 0
  store ptr %t1730, ptr %t1753
  %t1754 = getelementptr ptr, ptr %t1752, i32 1
  store ptr %t1735, ptr %t1754
  %t1755 = getelementptr ptr, ptr %t1752, i32 2
  store ptr %t1740, ptr %t1755
  %t1756 = getelementptr ptr, ptr %t1752, i32 3
  store ptr %t1745, ptr %t1756
  %t1757 = getelementptr ptr, ptr %t1752, i32 4
  store ptr %t1750, ptr %t1757
  %t1758 = getelementptr [6 x i8], ptr @str61, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1724, ptr %t1751, ptr %t1752, ptr %t1758, i32 5, i32 0)
  store i32 6, ptr %t20
  call void @col6forge_clear_runtime_source_context()
  br label %bb497
bb497:
  store i32 1, ptr %t23
  store i32 2310, ptr %t24
  %t1759 = sext i32 1 to i64
  %t1760 = sub i64 %t1759, 1
  %t1761 = mul i64 %t1760, 1
  %t1762 = add i64 0, %t1761
  %t1763 = getelementptr i32, ptr %t0, i64 %t1762
  %t1764 = load i32, ptr %t1763
  %t1765 = trunc i32 %t1764 to i1
  br i1 %t1765, label %if_then85, label %bb500
if_then85:
  %t1766 = load i32, ptr %t23
  %t1767 = mul i32 %t1766, 2
  store i32 %t1767, ptr %t23
  br label %bb500
bb500:
  %t1768 = sext i32 2 to i64
  %t1769 = sub i64 %t1768, 1
  %t1770 = mul i64 %t1769, 1
  %t1771 = add i64 0, %t1770
  %t1772 = getelementptr i32, ptr %t0, i64 %t1771
  %t1773 = load i32, ptr %t1772
  %t1774 = trunc i32 %t1773 to i1
  %t1775 = xor i1 %t1774, true
  br i1 %t1775, label %if_then86, label %bb501
if_then86:
  %t1776 = load i32, ptr %t23
  %t1777 = mul i32 %t1776, 3
  store i32 %t1777, ptr %t23
  br label %bb501
bb501:
  %t1778 = sext i32 3 to i64
  %t1779 = sub i64 %t1778, 1
  %t1780 = mul i64 %t1779, 1
  %t1781 = add i64 0, %t1780
  %t1782 = getelementptr i32, ptr %t0, i64 %t1781
  %t1783 = load i32, ptr %t1782
  %t1784 = trunc i32 %t1783 to i1
  br i1 %t1784, label %if_then87, label %bb502
if_then87:
  %t1785 = load i32, ptr %t23
  %t1786 = mul i32 %t1785, 5
  store i32 %t1786, ptr %t23
  br label %bb502
bb502:
  %t1787 = sext i32 4 to i64
  %t1788 = sub i64 %t1787, 1
  %t1789 = mul i64 %t1788, 1
  %t1790 = add i64 0, %t1789
  %t1791 = getelementptr i32, ptr %t0, i64 %t1790
  %t1792 = load i32, ptr %t1791
  %t1793 = trunc i32 %t1792 to i1
  %t1794 = xor i1 %t1793, true
  br i1 %t1794, label %if_then88, label %bb503
if_then88:
  %t1795 = load i32, ptr %t23
  %t1796 = mul i32 %t1795, 7
  store i32 %t1796, ptr %t23
  br label %bb503
bb503:
  %t1797 = sext i32 5 to i64
  %t1798 = sub i64 %t1797, 1
  %t1799 = mul i64 %t1798, 1
  %t1800 = add i64 0, %t1799
  %t1801 = getelementptr i32, ptr %t0, i64 %t1800
  %t1802 = load i32, ptr %t1801
  %t1803 = trunc i32 %t1802 to i1
  br i1 %t1803, label %if_then89, label %L40250
if_then89:
  %t1804 = load i32, ptr %t23
  %t1805 = mul i32 %t1804, 11
  store i32 %t1805, ptr %t23
  br label %L40250
L40250:
  %t1806 = load i32, ptr %t23
  %t1807 = sub i32 %t1806, 2310
  %t1808 = icmp slt i32 %t1807, 0
  br i1 %t1808, label %L20250, label %arith_if_zero90
arith_if_zero90:
  %t1809 = icmp eq i32 %t1807, 0
  br i1 %t1809, label %L10250, label %L20250
L30250:
  %t1810 = load i32, ptr %t7
  %t1811 = add i32 %t1810, 1
  store i32 %t1811, ptr %t7
  br label %bb506
bb506:
  %t1812 = load i32, ptr %t4
  %t1813 = load i32, ptr %t9
  %t1814 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1815 = alloca i32, i32 1
  %t1816 = getelementptr i32, ptr %t1815, i32 0
  store i32 %t1813, ptr %t1816
  %t1817 = alloca ptr, i32 1
  %t1818 = getelementptr ptr, ptr %t1817, i32 0
  store ptr %t1816, ptr %t1818
  %t1819 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1812, ptr %t1814, ptr %t1817, ptr %t1819, i32 1, i32 0)
  br label %bb507
bb507:
  %t1820 = load i32, ptr %t8
  %t1821 = icmp slt i32 %t1820, 0
  br i1 %t1821, label %L10250, label %arith_if_zero91
arith_if_zero91:
  %t1822 = icmp eq i32 %t1820, 0
  br i1 %t1822, label %L261, label %L20250
L10250:
  %t1823 = load i32, ptr %t5
  %t1824 = add i32 %t1823, 1
  store i32 %t1824, ptr %t5
  br label %bb509
bb509:
  %t1825 = load i32, ptr %t4
  %t1826 = load i32, ptr %t9
  %t1827 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1828 = alloca i32, i32 1
  %t1829 = getelementptr i32, ptr %t1828, i32 0
  store i32 %t1826, ptr %t1829
  %t1830 = alloca ptr, i32 1
  %t1831 = getelementptr ptr, ptr %t1830, i32 0
  store ptr %t1829, ptr %t1831
  %t1832 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1825, ptr %t1827, ptr %t1830, ptr %t1832, i32 1, i32 0)
  br label %bb510
bb510:
  br label %L261
L20250:
  %t1833 = load i32, ptr %t6
  %t1834 = add i32 %t1833, 1
  store i32 %t1834, ptr %t6
  br label %bb512
bb512:
  %t1835 = load i32, ptr %t4
  %t1836 = load i32, ptr %t9
  %t1837 = load i32, ptr %t23
  %t1838 = load i32, ptr %t24
  %t1839 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1840 = alloca i32, i32 3
  %t1841 = getelementptr i32, ptr %t1840, i32 0
  store i32 %t1836, ptr %t1841
  %t1842 = getelementptr i32, ptr %t1840, i32 1
  store i32 %t1837, ptr %t1842
  %t1843 = getelementptr i32, ptr %t1840, i32 2
  store i32 %t1838, ptr %t1843
  %t1844 = alloca ptr, i32 3
  %t1845 = getelementptr ptr, ptr %t1844, i32 0
  store ptr %t1841, ptr %t1845
  %t1846 = getelementptr ptr, ptr %t1844, i32 1
  store ptr %t1842, ptr %t1846
  %t1847 = getelementptr ptr, ptr %t1844, i32 2
  store ptr %t1843, ptr %t1847
  %t1848 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1835, ptr %t1839, ptr %t1844, ptr %t1848, i32 3, i32 0)
  br label %L261
L261:
  br label %bb514
bb514:
  store i32 26, ptr %t9
  %t1849 = load i32, ptr %t8
  %t1850 = icmp slt i32 %t1849, 0
  br i1 %t1850, label %L30260, label %arith_if_zero92
arith_if_zero92:
  %t1851 = icmp eq i32 %t1849, 0
  br i1 %t1851, label %L260, label %L30260
L260:
  br label %bb517
bb517:
  %t1852 = sext i32 1 to i64
  %t1853 = sub i64 %t1852, 1
  %t1854 = mul i64 %t1853, 1
  %t1855 = add i64 0, %t1854
  %t1856 = getelementptr i32, ptr %t0, i64 %t1855
  %t1857 = zext i1 0 to i32
  store i32 %t1857, ptr %t1856
  %t1858 = sext i32 2 to i64
  %t1859 = sub i64 %t1858, 1
  %t1860 = mul i64 %t1859, 1
  %t1861 = add i64 0, %t1860
  %t1862 = getelementptr i32, ptr %t0, i64 %t1861
  %t1863 = zext i1 0 to i32
  store i32 %t1863, ptr %t1862
  %t1864 = sext i32 3 to i64
  %t1865 = sub i64 %t1864, 1
  %t1866 = mul i64 %t1865, 1
  %t1867 = add i64 0, %t1866
  %t1868 = getelementptr i32, ptr %t0, i64 %t1867
  %t1869 = zext i1 1 to i32
  store i32 %t1869, ptr %t1868
  %t1870 = sext i32 4 to i64
  %t1871 = sub i64 %t1870, 1
  %t1872 = mul i64 %t1871, 1
  %t1873 = add i64 0, %t1872
  %t1874 = getelementptr i32, ptr %t0, i64 %t1873
  %t1875 = zext i1 1 to i32
  store i32 %t1875, ptr %t1874
  br label %L262
L262:
  br label %bb522
bb522:
  %t1876 = load i32, ptr %t13
  %t1877 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1877, i32 949, i32 7)
  %t1878 = sext i32 1 to i64
  %t1879 = sub i64 %t1878, 1
  %t1880 = mul i64 %t1879, 1
  %t1881 = add i64 0, %t1880
  %t1882 = getelementptr i32, ptr %t0, i64 %t1881
  %t1883 = sext i32 2 to i64
  %t1884 = sub i64 %t1883, 1
  %t1885 = mul i64 %t1884, 1
  %t1886 = add i64 0, %t1885
  %t1887 = getelementptr i32, ptr %t0, i64 %t1886
  %t1888 = sext i32 3 to i64
  %t1889 = sub i64 %t1888, 1
  %t1890 = mul i64 %t1889, 1
  %t1891 = add i64 0, %t1890
  %t1892 = getelementptr i32, ptr %t0, i64 %t1891
  %t1893 = sext i32 4 to i64
  %t1894 = sub i64 %t1893, 1
  %t1895 = mul i64 %t1894, 1
  %t1896 = add i64 0, %t1895
  %t1897 = getelementptr i32, ptr %t0, i64 %t1896
  %t1898 = getelementptr [77 x i8], ptr @str62, i32 0, i32 0
  %t1899 = alloca ptr, i32 4
  %t1900 = getelementptr ptr, ptr %t1899, i32 0
  store ptr %t1882, ptr %t1900
  %t1901 = getelementptr ptr, ptr %t1899, i32 1
  store ptr %t1887, ptr %t1901
  %t1902 = getelementptr ptr, ptr %t1899, i32 2
  store ptr %t1892, ptr %t1902
  %t1903 = getelementptr ptr, ptr %t1899, i32 3
  store ptr %t1897, ptr %t1903
  %t1904 = getelementptr [5 x i8], ptr @str63, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1876, ptr %t1898, ptr %t1899, ptr %t1904, i32 4, i32 0)
  store i32 5, ptr %t20
  call void @col6forge_clear_runtime_source_context()
  br label %bb523
bb523:
  store i32 1, ptr %t23
  store i32 210, ptr %t24
  %t1905 = sext i32 1 to i64
  %t1906 = sub i64 %t1905, 1
  %t1907 = mul i64 %t1906, 1
  %t1908 = add i64 0, %t1907
  %t1909 = getelementptr i32, ptr %t0, i64 %t1908
  %t1910 = load i32, ptr %t1909
  %t1911 = trunc i32 %t1910 to i1
  br i1 %t1911, label %if_then93, label %bb526
if_then93:
  %t1912 = load i32, ptr %t23
  %t1913 = mul i32 %t1912, 2
  store i32 %t1913, ptr %t23
  br label %bb526
bb526:
  %t1914 = sext i32 2 to i64
  %t1915 = sub i64 %t1914, 1
  %t1916 = mul i64 %t1915, 1
  %t1917 = add i64 0, %t1916
  %t1918 = getelementptr i32, ptr %t0, i64 %t1917
  %t1919 = load i32, ptr %t1918
  %t1920 = trunc i32 %t1919 to i1
  br i1 %t1920, label %if_then94, label %bb527
if_then94:
  %t1921 = load i32, ptr %t23
  %t1922 = mul i32 %t1921, 3
  store i32 %t1922, ptr %t23
  br label %bb527
bb527:
  %t1923 = sext i32 3 to i64
  %t1924 = sub i64 %t1923, 1
  %t1925 = mul i64 %t1924, 1
  %t1926 = add i64 0, %t1925
  %t1927 = getelementptr i32, ptr %t0, i64 %t1926
  %t1928 = load i32, ptr %t1927
  %t1929 = trunc i32 %t1928 to i1
  %t1930 = xor i1 %t1929, true
  br i1 %t1930, label %if_then95, label %bb528
if_then95:
  %t1931 = load i32, ptr %t23
  %t1932 = mul i32 %t1931, 5
  store i32 %t1932, ptr %t23
  br label %bb528
bb528:
  %t1933 = sext i32 4 to i64
  %t1934 = sub i64 %t1933, 1
  %t1935 = mul i64 %t1934, 1
  %t1936 = add i64 0, %t1935
  %t1937 = getelementptr i32, ptr %t0, i64 %t1936
  %t1938 = load i32, ptr %t1937
  %t1939 = trunc i32 %t1938 to i1
  %t1940 = xor i1 %t1939, true
  br i1 %t1940, label %if_then96, label %L40260
if_then96:
  %t1941 = load i32, ptr %t23
  %t1942 = mul i32 %t1941, 7
  store i32 %t1942, ptr %t23
  br label %L40260
L40260:
  %t1943 = load i32, ptr %t23
  %t1944 = sub i32 %t1943, 210
  %t1945 = icmp slt i32 %t1944, 0
  br i1 %t1945, label %L20260, label %arith_if_zero97
arith_if_zero97:
  %t1946 = icmp eq i32 %t1944, 0
  br i1 %t1946, label %L10260, label %L20260
L30260:
  %t1947 = load i32, ptr %t7
  %t1948 = add i32 %t1947, 1
  store i32 %t1948, ptr %t7
  br label %bb531
bb531:
  %t1949 = load i32, ptr %t4
  %t1950 = load i32, ptr %t9
  %t1951 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t1952 = alloca i32, i32 1
  %t1953 = getelementptr i32, ptr %t1952, i32 0
  store i32 %t1950, ptr %t1953
  %t1954 = alloca ptr, i32 1
  %t1955 = getelementptr ptr, ptr %t1954, i32 0
  store ptr %t1953, ptr %t1955
  %t1956 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1949, ptr %t1951, ptr %t1954, ptr %t1956, i32 1, i32 0)
  br label %bb532
bb532:
  %t1957 = load i32, ptr %t8
  %t1958 = icmp slt i32 %t1957, 0
  br i1 %t1958, label %L10260, label %arith_if_zero98
arith_if_zero98:
  %t1959 = icmp eq i32 %t1957, 0
  br i1 %t1959, label %L271, label %L20260
L10260:
  %t1960 = load i32, ptr %t5
  %t1961 = add i32 %t1960, 1
  store i32 %t1961, ptr %t5
  br label %bb534
bb534:
  %t1962 = load i32, ptr %t4
  %t1963 = load i32, ptr %t9
  %t1964 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t1965 = alloca i32, i32 1
  %t1966 = getelementptr i32, ptr %t1965, i32 0
  store i32 %t1963, ptr %t1966
  %t1967 = alloca ptr, i32 1
  %t1968 = getelementptr ptr, ptr %t1967, i32 0
  store ptr %t1966, ptr %t1968
  %t1969 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1962, ptr %t1964, ptr %t1967, ptr %t1969, i32 1, i32 0)
  br label %bb535
bb535:
  br label %L271
L20260:
  %t1970 = load i32, ptr %t6
  %t1971 = add i32 %t1970, 1
  store i32 %t1971, ptr %t6
  br label %bb537
bb537:
  %t1972 = load i32, ptr %t4
  %t1973 = load i32, ptr %t9
  %t1974 = load i32, ptr %t23
  %t1975 = load i32, ptr %t24
  %t1976 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t1977 = alloca i32, i32 3
  %t1978 = getelementptr i32, ptr %t1977, i32 0
  store i32 %t1973, ptr %t1978
  %t1979 = getelementptr i32, ptr %t1977, i32 1
  store i32 %t1974, ptr %t1979
  %t1980 = getelementptr i32, ptr %t1977, i32 2
  store i32 %t1975, ptr %t1980
  %t1981 = alloca ptr, i32 3
  %t1982 = getelementptr ptr, ptr %t1981, i32 0
  store ptr %t1978, ptr %t1982
  %t1983 = getelementptr ptr, ptr %t1981, i32 1
  store ptr %t1979, ptr %t1983
  %t1984 = getelementptr ptr, ptr %t1981, i32 2
  store ptr %t1980, ptr %t1984
  %t1985 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1972, ptr %t1976, ptr %t1981, ptr %t1985, i32 3, i32 0)
  br label %L271
L271:
  br label %bb539
bb539:
  store i32 27, ptr %t9
  %t1986 = load i32, ptr %t8
  %t1987 = icmp slt i32 %t1986, 0
  br i1 %t1987, label %L30270, label %arith_if_zero99
arith_if_zero99:
  %t1988 = icmp eq i32 %t1986, 0
  br i1 %t1988, label %L270, label %L30270
L270:
  br label %bb542
bb542:
  %t1989 = zext i1 0 to i32
  store i32 %t1989, ptr %t21
  br label %L272
L272:
  br label %bb544
bb544:
  %t1990 = load i32, ptr %t13
  %t1991 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1991, i32 987, i32 7)
  %t1992 = getelementptr [83 x i8], ptr @str64, i32 0, i32 0
  %t1993 = alloca ptr, i32 1
  %t1994 = getelementptr ptr, ptr %t1993, i32 0
  store ptr %t21, ptr %t1994
  %t1995 = getelementptr [2 x i8], ptr @str59, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t1990, ptr %t1992, ptr %t1993, ptr %t1995, i32 1, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb545
bb545:
  store i32 0, ptr %t23
  store i32 1, ptr %t24
  %t1996 = load i32, ptr %t21
  %t1997 = trunc i32 %t1996 to i1
  br i1 %t1997, label %if_then100, label %L40270
if_then100:
  store i32 1, ptr %t23
  br label %L40270
L40270:
  %t1998 = load i32, ptr %t23
  %t1999 = sub i32 %t1998, 1
  %t2000 = icmp slt i32 %t1999, 0
  br i1 %t2000, label %L20270, label %arith_if_zero101
arith_if_zero101:
  %t2001 = icmp eq i32 %t1999, 0
  br i1 %t2001, label %L10270, label %L20270
L30270:
  %t2002 = load i32, ptr %t7
  %t2003 = add i32 %t2002, 1
  store i32 %t2003, ptr %t7
  br label %bb550
bb550:
  %t2004 = load i32, ptr %t4
  %t2005 = load i32, ptr %t9
  %t2006 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t2007 = alloca i32, i32 1
  %t2008 = getelementptr i32, ptr %t2007, i32 0
  store i32 %t2005, ptr %t2008
  %t2009 = alloca ptr, i32 1
  %t2010 = getelementptr ptr, ptr %t2009, i32 0
  store ptr %t2008, ptr %t2010
  %t2011 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2004, ptr %t2006, ptr %t2009, ptr %t2011, i32 1, i32 0)
  br label %bb551
bb551:
  %t2012 = load i32, ptr %t8
  %t2013 = icmp slt i32 %t2012, 0
  br i1 %t2013, label %L10270, label %arith_if_zero102
arith_if_zero102:
  %t2014 = icmp eq i32 %t2012, 0
  br i1 %t2014, label %L281, label %L20270
L10270:
  %t2015 = load i32, ptr %t5
  %t2016 = add i32 %t2015, 1
  store i32 %t2016, ptr %t5
  br label %bb553
bb553:
  %t2017 = load i32, ptr %t4
  %t2018 = load i32, ptr %t9
  %t2019 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t2020 = alloca i32, i32 1
  %t2021 = getelementptr i32, ptr %t2020, i32 0
  store i32 %t2018, ptr %t2021
  %t2022 = alloca ptr, i32 1
  %t2023 = getelementptr ptr, ptr %t2022, i32 0
  store ptr %t2021, ptr %t2023
  %t2024 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2017, ptr %t2019, ptr %t2022, ptr %t2024, i32 1, i32 0)
  br label %bb554
bb554:
  br label %L281
L20270:
  %t2025 = load i32, ptr %t6
  %t2026 = add i32 %t2025, 1
  store i32 %t2026, ptr %t6
  br label %bb556
bb556:
  %t2027 = load i32, ptr %t4
  %t2028 = load i32, ptr %t9
  %t2029 = load i32, ptr %t23
  %t2030 = load i32, ptr %t24
  %t2031 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t2032 = alloca i32, i32 3
  %t2033 = getelementptr i32, ptr %t2032, i32 0
  store i32 %t2028, ptr %t2033
  %t2034 = getelementptr i32, ptr %t2032, i32 1
  store i32 %t2029, ptr %t2034
  %t2035 = getelementptr i32, ptr %t2032, i32 2
  store i32 %t2030, ptr %t2035
  %t2036 = alloca ptr, i32 3
  %t2037 = getelementptr ptr, ptr %t2036, i32 0
  store ptr %t2033, ptr %t2037
  %t2038 = getelementptr ptr, ptr %t2036, i32 1
  store ptr %t2034, ptr %t2038
  %t2039 = getelementptr ptr, ptr %t2036, i32 2
  store ptr %t2035, ptr %t2039
  %t2040 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2027, ptr %t2031, ptr %t2036, ptr %t2040, i32 3, i32 0)
  br label %L281
L281:
  br label %bb558
bb558:
  store i32 28, ptr %t9
  %t2041 = load i32, ptr %t8
  %t2042 = icmp slt i32 %t2041, 0
  br i1 %t2042, label %L30280, label %arith_if_zero103
arith_if_zero103:
  %t2043 = icmp eq i32 %t2041, 0
  br i1 %t2043, label %L280, label %L30280
L280:
  br label %bb561
bb561:
  %t2044 = zext i1 1 to i32
  store i32 %t2044, ptr %t22
  br label %L282
L282:
  br label %bb563
bb563:
  %t2045 = load i32, ptr %t13
  %t2046 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2046, i32 1015, i32 7)
  %t2047 = getelementptr [83 x i8], ptr @str64, i32 0, i32 0
  %t2048 = alloca ptr, i32 1
  %t2049 = getelementptr ptr, ptr %t2048, i32 0
  store ptr %t22, ptr %t2049
  %t2050 = getelementptr [2 x i8], ptr @str59, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t2045, ptr %t2047, ptr %t2048, ptr %t2050, i32 1, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb564
bb564:
  store i32 1, ptr %t23
  store i32 0, ptr %t24
  %t2051 = load i32, ptr %t22
  %t2052 = trunc i32 %t2051 to i1
  %t2053 = xor i1 %t2052, true
  br i1 %t2053, label %if_then104, label %L40280
if_then104:
  store i32 0, ptr %t23
  br label %L40280
L40280:
  %t2054 = load i32, ptr %t23
  %t2055 = sub i32 %t2054, 0
  %t2056 = icmp slt i32 %t2055, 0
  br i1 %t2056, label %L20280, label %arith_if_zero105
arith_if_zero105:
  %t2057 = icmp eq i32 %t2055, 0
  br i1 %t2057, label %L10280, label %L20280
L30280:
  %t2058 = load i32, ptr %t7
  %t2059 = add i32 %t2058, 1
  store i32 %t2059, ptr %t7
  br label %bb569
bb569:
  %t2060 = load i32, ptr %t4
  %t2061 = load i32, ptr %t9
  %t2062 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t2063 = alloca i32, i32 1
  %t2064 = getelementptr i32, ptr %t2063, i32 0
  store i32 %t2061, ptr %t2064
  %t2065 = alloca ptr, i32 1
  %t2066 = getelementptr ptr, ptr %t2065, i32 0
  store ptr %t2064, ptr %t2066
  %t2067 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2060, ptr %t2062, ptr %t2065, ptr %t2067, i32 1, i32 0)
  br label %bb570
bb570:
  %t2068 = load i32, ptr %t8
  %t2069 = icmp slt i32 %t2068, 0
  br i1 %t2069, label %L10280, label %arith_if_zero106
arith_if_zero106:
  %t2070 = icmp eq i32 %t2068, 0
  br i1 %t2070, label %L291, label %L20280
L10280:
  %t2071 = load i32, ptr %t5
  %t2072 = add i32 %t2071, 1
  store i32 %t2072, ptr %t5
  br label %bb572
bb572:
  %t2073 = load i32, ptr %t4
  %t2074 = load i32, ptr %t9
  %t2075 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t2076 = alloca i32, i32 1
  %t2077 = getelementptr i32, ptr %t2076, i32 0
  store i32 %t2074, ptr %t2077
  %t2078 = alloca ptr, i32 1
  %t2079 = getelementptr ptr, ptr %t2078, i32 0
  store ptr %t2077, ptr %t2079
  %t2080 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2073, ptr %t2075, ptr %t2078, ptr %t2080, i32 1, i32 0)
  br label %bb573
bb573:
  br label %L291
L20280:
  %t2081 = load i32, ptr %t6
  %t2082 = add i32 %t2081, 1
  store i32 %t2082, ptr %t6
  br label %bb575
bb575:
  %t2083 = load i32, ptr %t4
  %t2084 = load i32, ptr %t9
  %t2085 = load i32, ptr %t23
  %t2086 = load i32, ptr %t24
  %t2087 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t2088 = alloca i32, i32 3
  %t2089 = getelementptr i32, ptr %t2088, i32 0
  store i32 %t2084, ptr %t2089
  %t2090 = getelementptr i32, ptr %t2088, i32 1
  store i32 %t2085, ptr %t2090
  %t2091 = getelementptr i32, ptr %t2088, i32 2
  store i32 %t2086, ptr %t2091
  %t2092 = alloca ptr, i32 3
  %t2093 = getelementptr ptr, ptr %t2092, i32 0
  store ptr %t2089, ptr %t2093
  %t2094 = getelementptr ptr, ptr %t2092, i32 1
  store ptr %t2090, ptr %t2094
  %t2095 = getelementptr ptr, ptr %t2092, i32 2
  store ptr %t2091, ptr %t2095
  %t2096 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2083, ptr %t2087, ptr %t2092, ptr %t2096, i32 3, i32 0)
  br label %L291
L291:
  br label %bb577
bb577:
  store i32 29, ptr %t9
  %t2097 = load i32, ptr %t8
  %t2098 = icmp slt i32 %t2097, 0
  br i1 %t2098, label %L30290, label %arith_if_zero107
arith_if_zero107:
  %t2099 = icmp eq i32 %t2097, 0
  br i1 %t2099, label %L290, label %L30290
L290:
  br label %bb580
bb580:
  %t2100 = zext i1 0 to i32
  store i32 %t2100, ptr %t21
  br label %L292
L292:
  br label %bb582
bb582:
  %t2101 = load i32, ptr %t13
  %t2102 = getelementptr [6 x i8], ptr @str28, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2102, i32 1043, i32 7)
  %t2103 = getelementptr [79 x i8], ptr @str65, i32 0, i32 0
  %t2104 = alloca ptr, i32 1
  %t2105 = getelementptr ptr, ptr %t2104, i32 0
  store ptr %t21, ptr %t2105
  %t2106 = getelementptr [2 x i8], ptr @str59, i32 0, i32 0
  call i32 @col6forge_formatted_read_core(i32 %t2101, ptr %t2103, ptr %t2104, ptr %t2106, i32 1, i32 0)
  call void @col6forge_clear_runtime_source_context()
  br label %bb583
bb583:
  store i32 0, ptr %t23
  store i32 1, ptr %t24
  %t2107 = load i32, ptr %t21
  %t2108 = trunc i32 %t2107 to i1
  br i1 %t2108, label %if_then108, label %L40290
if_then108:
  store i32 1, ptr %t23
  br label %L40290
L40290:
  %t2109 = load i32, ptr %t23
  %t2110 = sub i32 %t2109, 1
  %t2111 = icmp slt i32 %t2110, 0
  br i1 %t2111, label %L20290, label %arith_if_zero109
arith_if_zero109:
  %t2112 = icmp eq i32 %t2110, 0
  br i1 %t2112, label %L10290, label %L20290
L30290:
  %t2113 = load i32, ptr %t7
  %t2114 = add i32 %t2113, 1
  store i32 %t2114, ptr %t7
  br label %bb588
bb588:
  %t2115 = load i32, ptr %t4
  %t2116 = load i32, ptr %t9
  %t2117 = getelementptr [23 x i8], ptr @str19, i32 0, i32 0
  %t2118 = alloca i32, i32 1
  %t2119 = getelementptr i32, ptr %t2118, i32 0
  store i32 %t2116, ptr %t2119
  %t2120 = alloca ptr, i32 1
  %t2121 = getelementptr ptr, ptr %t2120, i32 0
  store ptr %t2119, ptr %t2121
  %t2122 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2115, ptr %t2117, ptr %t2120, ptr %t2122, i32 1, i32 0)
  br label %bb589
bb589:
  %t2123 = load i32, ptr %t8
  %t2124 = icmp slt i32 %t2123, 0
  br i1 %t2124, label %L10290, label %arith_if_zero110
arith_if_zero110:
  %t2125 = icmp eq i32 %t2123, 0
  br i1 %t2125, label %L301, label %L20290
L10290:
  %t2126 = load i32, ptr %t5
  %t2127 = add i32 %t2126, 1
  store i32 %t2127, ptr %t5
  br label %bb591
bb591:
  %t2128 = load i32, ptr %t4
  %t2129 = load i32, ptr %t9
  %t2130 = getelementptr [21 x i8], ptr @str50, i32 0, i32 0
  %t2131 = alloca i32, i32 1
  %t2132 = getelementptr i32, ptr %t2131, i32 0
  store i32 %t2129, ptr %t2132
  %t2133 = alloca ptr, i32 1
  %t2134 = getelementptr ptr, ptr %t2133, i32 0
  store ptr %t2132, ptr %t2134
  %t2135 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2128, ptr %t2130, ptr %t2133, ptr %t2135, i32 1, i32 0)
  br label %bb592
bb592:
  br label %L301
L20290:
  %t2136 = load i32, ptr %t6
  %t2137 = add i32 %t2136, 1
  store i32 %t2137, ptr %t6
  br label %bb594
bb594:
  %t2138 = load i32, ptr %t4
  %t2139 = load i32, ptr %t9
  %t2140 = load i32, ptr %t23
  %t2141 = load i32, ptr %t24
  %t2142 = getelementptr [46 x i8], ptr @str51, i32 0, i32 0
  %t2143 = alloca i32, i32 3
  %t2144 = getelementptr i32, ptr %t2143, i32 0
  store i32 %t2139, ptr %t2144
  %t2145 = getelementptr i32, ptr %t2143, i32 1
  store i32 %t2140, ptr %t2145
  %t2146 = getelementptr i32, ptr %t2143, i32 2
  store i32 %t2141, ptr %t2146
  %t2147 = alloca ptr, i32 3
  %t2148 = getelementptr ptr, ptr %t2147, i32 0
  store ptr %t2144, ptr %t2148
  %t2149 = getelementptr ptr, ptr %t2147, i32 1
  store ptr %t2145, ptr %t2149
  %t2150 = getelementptr ptr, ptr %t2147, i32 2
  store ptr %t2146, ptr %t2150
  %t2151 = getelementptr [4 x i8], ptr @str52, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2138, ptr %t2142, ptr %t2147, ptr %t2151, i32 3, i32 0)
  br label %L301
L301:
  br label %bb596
bb596:
  %t2152 = load i32, ptr %t4
  %t2153 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2152, ptr %t2153, ptr null, ptr null, i32 0, i32 0)
  br label %bb597
bb597:
  %t2154 = load i32, ptr %t4
  %t2155 = getelementptr [54 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2154, ptr %t2155, ptr null, ptr null, i32 0, i32 0)
  br label %bb598
bb598:
  %t2156 = load i32, ptr %t4
  %t2157 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2156, ptr %t2157, ptr null, ptr null, i32 0, i32 0)
  br label %bb599
bb599:
  %t2158 = load i32, ptr %t4
  %t2159 = getelementptr [43 x i8], ptr @str66, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2158, ptr %t2159, ptr null, ptr null, i32 0, i32 0)
  br label %bb600
bb600:
  %t2160 = load i32, ptr %t4
  %t2161 = getelementptr [3 x i8], ptr @str3, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2160, ptr %t2161, ptr null, ptr null, i32 0, i32 0)
  br label %bb601
bb601:
  %t2162 = load i32, ptr %t4
  %t2163 = load i32, ptr %t6
  %t2164 = getelementptr [38 x i8], ptr @str67, i32 0, i32 0
  %t2165 = alloca i32, i32 1
  %t2166 = getelementptr i32, ptr %t2165, i32 0
  store i32 %t2163, ptr %t2166
  %t2167 = alloca ptr, i32 1
  %t2168 = getelementptr ptr, ptr %t2167, i32 0
  store ptr %t2166, ptr %t2168
  %t2169 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2162, ptr %t2164, ptr %t2167, ptr %t2169, i32 1, i32 0)
  br label %bb602
bb602:
  %t2170 = load i32, ptr %t4
  %t2171 = load i32, ptr %t5
  %t2172 = getelementptr [38 x i8], ptr @str68, i32 0, i32 0
  %t2173 = alloca i32, i32 1
  %t2174 = getelementptr i32, ptr %t2173, i32 0
  store i32 %t2171, ptr %t2174
  %t2175 = alloca ptr, i32 1
  %t2176 = getelementptr ptr, ptr %t2175, i32 0
  store ptr %t2174, ptr %t2176
  %t2177 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2170, ptr %t2172, ptr %t2175, ptr %t2177, i32 1, i32 0)
  br label %bb603
bb603:
  %t2178 = load i32, ptr %t4
  %t2179 = load i32, ptr %t7
  %t2180 = getelementptr [39 x i8], ptr @str69, i32 0, i32 0
  %t2181 = alloca i32, i32 1
  %t2182 = getelementptr i32, ptr %t2181, i32 0
  store i32 %t2179, ptr %t2182
  %t2183 = alloca ptr, i32 1
  %t2184 = getelementptr ptr, ptr %t2183, i32 0
  store ptr %t2182, ptr %t2184
  %t2185 = getelementptr [2 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2178, ptr %t2180, ptr %t2183, ptr %t2185, i32 1, i32 0)
  br label %bb604
bb604:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
L90001:
  br label %L90000
L90000:
  br label %L80000
L80000:
  br label %L80002
L80002:
  br label %L80010
L80010:
  br label %L80012
L80012:
  br label %L80018
L80018:
  br label %L90002
L90002:
  br label %L90004
L90004:
  br label %L90006
L90006:
  br label %L90008
L90008:
  br label %L90010
L90010:
  br label %L90012
L90012:
  br label %L90014
L90014:
  br label %L90016
L90016:
  br label %L90020
L90020:
  br label %L90022
L90022:
  br label %L90024
L90024:
  br label %exit
exit:
  ret void
}
@str0 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@str1 = private unnamed_addr constant [47 x i8] c"           FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@str2 = private unnamed_addr constant [35 x i8] c"                      VERSION 2.1\0A\00", align 1
@str3 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str4 = private unnamed_addr constant [49 x i8] c"         FOR OFFICIAL USE ONLY - COPYRIGHT 1978\0A\00", align 1
@str5 = private unnamed_addr constant [38 x i8] c"                   SUBSET LEVEL TEST\0A\00", align 1
@str6 = private unnamed_addr constant [32 x i8] c"                         FM401\0A\00", align 1
@str7 = private unnamed_addr constant [54 x i8] c"      TEST     PASS/FAIL     COMPUTED        CORRECT\0A\00", align 1
@str8 = private unnamed_addr constant [54 x i8] c"      ----------------------------------------------\0A\00", align 1
@str9 = private unnamed_addr constant [55 x i8] c"     TESTS 001 THROUGH 007 MUST BE VISUALLY VERIFIED.\0A\00", align 1
@str10 = private unnamed_addr constant [59 x i8] c" IMMEDIATELY FOLLOWING THIS NARRATIVE IS A REFERENCE LINE\0A\00", align 1
@str11 = private unnamed_addr constant [55 x i8] c" OF THE FORM '123456 ...'.   THE REFERENCE LINE IS TO\0A\00", align 1
@str12 = private unnamed_addr constant [52 x i8] c" AID IN THE VISUAL VERIFICATION OF THE TESTS.  FOR\0A\00", align 1
@str13 = private unnamed_addr constant [53 x i8] c" THE OUTPUT TO BE CORRECT THE DATA VALUES DISPLAYED\0A\00", align 1
@str14 = private unnamed_addr constant [57 x i8] c" IN THE COMPUTED COLUMN MUST MATCH THAT IN THE CORRECT \0A\00", align 1
@str15 = private unnamed_addr constant [47 x i8] c" COLUMN IN BOTH VALUE AND CHARACTER POSITION.\0A\00", align 1
@str16 = private unnamed_addr constant [54 x i8] c" REFERENCE LINE     -      1234567890     1234567890\0A\00", align 1
@str17 = private unnamed_addr constant [54 x i8] c"     %5d                          %1c              T\0A\00", align 1
@str18 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str19 = private unnamed_addr constant [23 x i8] c"     %5d      DELETED\0A\00", align 1
@str20 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str21 = private unnamed_addr constant [46 x i8] c"     %5d                 %10c              T\0A\00", align 1
@str22 = private unnamed_addr constant [54 x i8] c"     %5d                          %1c              F\0A\00", align 1
@str23 = private unnamed_addr constant [46 x i8] c"     %5d                 %10c              F\0A\00", align 1
@str24 = private unnamed_addr constant [62 x i8] c"     %5d                      %1c%1c%1c%1c%1c          TFFFT\0A\00", align 1
@str25 = private unnamed_addr constant [7 x i8] c"iiiiii\00", align 1
@str26 = private unnamed_addr constant [52 x i8] c"     %5d                  %3c%3c%3c        T  F  T\0A\00", align 1
@str27 = private unnamed_addr constant [5 x i8] c"iiii\00", align 1
@str28 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM401.f\00", align 1
@str29 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
@str30 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                          TF\0A\00", align 1
@str31 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                 T         F\0A\00", align 1
@str32 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                               .TRUE..FALSE.\0A\00", align 1
@str33 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                        .T.F\0A\00", align 1
@str34 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                    .T    .F\0A\00", align 1
@str35 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                      THIS IS ALLOWEDFINALLY\0A\00", align 1
@str36 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                TRUE  FALSE \0A\00", align 1
@str37 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                          .TIME.    .FIELD. \0A\00", align 1
@str38 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d       THIS IS VERY LARGE FIELD FOR INPUT OF LOGICAL VALUES.\0A\00", align 1
@str39 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                       TFTFT\0A\00", align 1
@str40 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                               T   T   F   F\0A\00", align 1
@str41 = private unnamed_addr constant [78 x i8] c"%3d%2d%4d%3d%4d%4d                                                       %5c\0A\00", align 1
@str42 = private unnamed_addr constant [8 x i8] c"iiiiiii\00", align 1
@str43 = private unnamed_addr constant [82 x i8] c"%3d%2d%4d%3d%4d%4d                                                           %1c\0A\00", align 1
@str44 = private unnamed_addr constant [80 x i8] c"%3d%2d%4d%3d%4d%4d                                                            \0A\00", align 1
@str45 = private unnamed_addr constant [52 x i8] c" INCORRECT NUMBER OF RECORDS IN FILE - %4d RECORDS\0A\00", align 1
@str46 = private unnamed_addr constant [52 x i8] c" WRITTEN BUT 141 RECORDS SHOULD HAVE BEEN WRITTEN.\0A\00", align 1
@str47 = private unnamed_addr constant [55 x i8] c"   FILE I08 HAS BEEN CREATED AND CONTAINS 141 RECORDS\0A\00", align 1
@str48 = private unnamed_addr constant [85 x i8] c"                                                                              %1L%1L\00", align 1
@str49 = private unnamed_addr constant [3 x i8] c"LL\00", align 1
@str50 = private unnamed_addr constant [21 x i8] c"     %5d       PASS\0A\00", align 1
@str51 = private unnamed_addr constant [46 x i8] c"     %5d       FAIL          %6d         %6d\0A\00", align 1
@str52 = private unnamed_addr constant [4 x i8] c"iii\00", align 1
@str53 = private unnamed_addr constant [69 x i8] c"                                                            %10L%10L\00", align 1
@str54 = private unnamed_addr constant [74 x i8] c"                                                                   %6L%7L\00", align 1
@str55 = private unnamed_addr constant [83 x i8] c"                                                                            %2L%2L\00", align 1
@str56 = private unnamed_addr constant [75 x i8] c"                                                                    %6L%6L\00", align 1
@str57 = private unnamed_addr constant [66 x i8] c"                                                          %15L%7L\00", align 1
@str58 = private unnamed_addr constant [32 x i8] c"                           %53L\00", align 1
@str59 = private unnamed_addr constant [2 x i8] c"L\00", align 1
@str60 = private unnamed_addr constant [91 x i8] c"                                                                           %1L%1L%1L%1L%1L\00", align 1
@str61 = private unnamed_addr constant [6 x i8] c"LLLLL\00", align 1
@str62 = private unnamed_addr constant [77 x i8] c"                                                                %4L%4L%4L%4L\00", align 1
@str63 = private unnamed_addr constant [5 x i8] c"LLLL\00", align 1
@str64 = private unnamed_addr constant [83 x i8] c"                                                                               %1L\00", align 1
@str65 = private unnamed_addr constant [79 x i8] c"                                                                           %5L\00", align 1
@str66 = private unnamed_addr constant [43 x i8] c"                     END OF PROGRAM FM401\0A\00", align 1
@str67 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS FAILED\0A\00", align 1
@str68 = private unnamed_addr constant [38 x i8] c"                    %5d TESTS PASSED\0A\00", align 1
@str69 = private unnamed_addr constant [39 x i8] c"                    %5d TESTS DELETED\0A\00", align 1
define i32 @main() {
entry:
  call void @fm401_()
  ret i32 0
}
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare i32 @col6forge_formatted_read_core(i32, ptr, ptr, ptr, i32, i32)
declare void @llvm.trap()
declare i32 @col6forge_endfile(i32)
declare void @col6forge_clear_runtime_source_context()
declare void @col6forge_report_runtime_check_failure(ptr)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare i32 @col6forge_rewind(i32)
