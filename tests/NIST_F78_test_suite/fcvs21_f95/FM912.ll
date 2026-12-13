; ModuleID = 'col6forge'
source_filename = "tests/NIST_F78_test_suite/fcvs21_f95/FM912.f"
@fmt_fm912_41200 = private unnamed_addr constant [110 x i8] c" \0A  DIRAF3 - (412) DIRECT ACCESS FORMATTED FILE\0A  WITH OPTION TO OPEN AS A SEQUENTIAL FILE\0A  ANS REF. - 12.5\0A\00", align 1
@fmt_fm912_55010 = private unnamed_addr constant [55 x i8] c" TEST %3d  FAIL                                  %31s\0A\00", align 1
@fmt_fm912_55020 = private unnamed_addr constant [50 x i8] c" \0A           COMPUTED:  RECL=%6d     NEXTREC=%6d\0A\00", align 1
@fmt_fm912_55030 = private unnamed_addr constant [55 x i8] c"           CORRECT:   RECL=   120     NEXTREC=     1\0A\0A\00", align 1
@fmt_fm912_41204 = private unnamed_addr constant [78 x i8] c"%5d%10.5f%14.6E%14.8E%10c%20s                                    LAST RECORD\0A\00", align 1
@fmt_fm912_41205 = private unnamed_addr constant [73 x i8] c"%12.6E%15.7E%4d%11.5f%2c%25s                               LASTS RECORD\0A\00", align 1
@fmt_fm912_41206 = private unnamed_addr constant [73 x i8] c"%5d%10.5f%14.6E%14.8E%10c%20s                              THE LAST REC\0A\00", align 1
@fmt_fm912_41207 = private unnamed_addr constant [144 x i8] c"%5d%10.5f%14.8E%10c%20s%14.6E                                   NEXT TO LAST\0A%12.6E%15.7E%2c%4d%11.5f%25s                              THE END\0A\00", align 1
@fmt_fm912_55040 = private unnamed_addr constant [55 x i8] c"           CORRECT:   RECL=   120     NEXTREC=     6\0A\0A\00", align 1
@fmt_fm912_41210 = private unnamed_addr constant [35 x i8] c"%5d%10.5f%14.6E%14.8E%10c%20s%47s\0A\00", align 1
@fmt_fm912_41238 = private unnamed_addr constant [34 x i8] c"%12.6E%15.7E%4d%11.5f%2c%25s%51s\0A\00", align 1
@fmt_fm912_41241 = private unnamed_addr constant [35 x i8] c"%5d%10.5f%14.8E%10c%20s%14.6E%47s\0A\00", align 1
@fmt_fm912_41218 = private unnamed_addr constant [34 x i8] c"%12.6E%15.7E%2c%4d%11.5f%25s%51s\0A\00", align 1
@fmt_fm912_41251 = private unnamed_addr constant [78 x i8] c"%5d%11.5f%13.6E%14.8E%20s%10c                                   NEW  RECORD \0A\00", align 1
@fmt_fm912_41252 = private unnamed_addr constant [78 x i8] c"%10.5f%5d%20s%14.8E%14.6E%10c                                   STOP  RECORD\0A\00", align 1
@fmt_fm912_41254 = private unnamed_addr constant [35 x i8] c"%10.5f%5d%20s%14.8E%14.6E%10c%47s\0A\00", align 1
@fmt_fm912_41256 = private unnamed_addr constant [35 x i8] c"%5d%11.5f%13.6E%14.8E%20s%10c%47s\0A\00", align 1
@fmt_fm912_41259 = private unnamed_addr constant [32 x i8] c"%5d%5d%10.5f%14.6E%20.1E%14.8E\0A\00", align 1
@fmt_fm912_41260 = private unnamed_addr constant [95 x i8] c"%14.8E%20.2E%2c%s%4sTSAL DROCER\0A\0AHOLLERITH                ONE               TWO     THREELAST\0A\00", align 1
@fmt_fm912_41261 = private unnamed_addr constant [20 x i8] c"%5d%10.5f%5d%14.6E\0A\00", align 1
@fmt_fm912_41262 = private unnamed_addr constant [24 x i8] c"%14.8E%20s%2c%s%4s%12s\0A\00", align 1
@fmt_fm912_41266 = private unnamed_addr constant [30 x i8] c"%5d%5s%10.5f%14.6E%20s%14.8E\0A\00", align 1
@fmt_fm912_41269 = private unnamed_addr constant [7 x i8] c"%120s\0A\00", align 1
@fmt_fm912_41271 = private unnamed_addr constant [18 x i8] c"%5s%10.5f%5s%20s\0A\00", align 1
@fmt_fm912_41275 = private unnamed_addr constant [7 x i8] c"%120s\0A\00", align 1
@fmt_fm912_41222 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON I FORMAT\0A\00", align 1
@fmt_fm912_41224 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON F FORMAT\0A\00", align 1
@fmt_fm912_41226 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON E FORMAT\0A\00", align 1
@fmt_fm912_41228 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON D FORMAT\0A\00", align 1
@fmt_fm912_41230 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON A FORMAT\0A\00", align 1
@fmt_fm912_41232 = private unnamed_addr constant [80 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON X AND ' FORMAT\0A\00", align 1
@fmt_fm912_41234 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON L FORMAT\0A\00", align 1
@fmt_fm912_41278 = private unnamed_addr constant [77 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON GW.D FORMAT\0A\00", align 1
@fmt_fm912_41280 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON GW.DEN FORMAT\0A\00", align 1
@fmt_fm912_41282 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON BLANK RECORD \0A\00", align 1
@fmt_fm912_41284 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON SP FORMAT    \0A\00", align 1
@fmt_fm912_41286 = private unnamed_addr constant [81 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON BZ OR SS FORMAT\0A\00", align 1
@fmt_fm912_41288 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON NP FORMAT    \0A\00", align 1
@fmt_fm912_41290 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON H FORMAT     \0A\00", align 1
@fmt_fm912_41292 = private unnamed_addr constant [83 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON TR, TLC, T FORMAT\0A\00", align 1
@fmt_fm912_41294 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON IN.N FORMAT  \0A\00", align 1
@fmt_fm912_80000 = private unnamed_addr constant [55 x i8] c"   %3d    DELETED                                %31s\0A\00", align 1
@fmt_fm912_80002 = private unnamed_addr constant [55 x i8] c"   %3d     PASS                                  %31s\0A\00", align 1
@fmt_fm912_80004 = private unnamed_addr constant [55 x i8] c"   %3d    INSPECT                                %31s\0A\00", align 1
@fmt_fm912_80008 = private unnamed_addr constant [55 x i8] c"   %3d     FAIL                                  %31s\0A\00", align 1
@fmt_fm912_80010 = private unnamed_addr constant [79 x i8] c"   %3d     FAIL  \0A                COMPUTED= %6d\0A                CORRECT=  %6d\0A\00", align 1
@fmt_fm912_80012 = private unnamed_addr constant [87 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %12.5E\0A                 CORRECT=  %12.5E\0A\00", align 1
@fmt_fm912_80018 = private unnamed_addr constant [83 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %21s\0A                 CORRECT=  %21s\0A\00", align 1
@fmt_fm912_80020 = private unnamed_addr constant [38 x i8] c"                 COMPUTED= %21s %31s\0A\00", align 1
@fmt_fm912_80022 = private unnamed_addr constant [38 x i8] c"                 CORRECT=  %21s %31s\0A\00", align 1
@fmt_fm912_80024 = private unnamed_addr constant [52 x i8] c"                 COMPUTED= %6d                %31s\0A\00", align 1
@fmt_fm912_80026 = private unnamed_addr constant [52 x i8] c"                 CORRECT=  %6d                %31s\0A\00", align 1
@fmt_fm912_80028 = private unnamed_addr constant [49 x i8] c"                 COMPUTED= %12.5E          %31s\0A\00", align 1
@fmt_fm912_80030 = private unnamed_addr constant [49 x i8] c"                 CORRECT=  %12.5E          %31s\0A\00", align 1
@fmt_fm912_80050 = private unnamed_addr constant [55 x i8] c"                                                 %31s\0A\00", align 1
@fmt_fm912_80031 = private unnamed_addr constant [89 x i8] c"   %3d     FAIL  \0A                 COMPUTED= %17.10E\0A                 CORRECT=  %17.10E\0A\00", align 1
@fmt_fm912_80033 = private unnamed_addr constant [50 x i8] c"                 COMPUTED= %17.10E          %31s\0A\00", align 1
@fmt_fm912_80035 = private unnamed_addr constant [50 x i8] c"                 CORRECT=  %17.10E          %31s\0A\00", align 1
@fmt_fm912_80037 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm912_80039 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5E, %12.5E)      %31s\0A\00", align 1
@fmt_fm912_80041 = private unnamed_addr constant [55 x i8] c"                 COMPUTED= (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm912_80043 = private unnamed_addr constant [55 x i8] c"                 CORRECT=  (%12.5f, %12.5f)      %31s\0A\00", align 1
@fmt_fm912_80045 = private unnamed_addr constant [107 x i8] c"   %3d     FAIL  \0A                 COMPUTED= (%12.5f, %12.5f)\0A                 CORRECT=  (%12.5f, %12.5f)\0A\00", align 1
@fmt_fm912_90002 = private unnamed_addr constant [3 x i8] c"1\0A\00", align 1
@fmt_fm912_90004 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@fmt_fm912_90006 = private unnamed_addr constant [69 x i8] c"                     NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY\0A\00", align 1
@fmt_fm912_90007 = private unnamed_addr constant [56 x i8] c"                    FORTRAN COMPILER VALIDATION SYSTEM\0A\00", align 1
@fmt_fm912_90008 = private unnamed_addr constant [32 x i8] c"                      %13s%17s\0A\00", align 1
@fmt_fm912_90009 = private unnamed_addr constant [46 x i8] c" \0A *%5sBEGIN*            TEST RESULTS - %5s\0A\0A\00", align 1
@fmt_fm912_90010 = private unnamed_addr constant [50 x i8] c"         TEST DATE*TIME= %17s  -  COMPILER= %20s\0A\00", align 1
@fmt_fm912_90013 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@fmt_fm912_90014 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@fmt_fm912_90015 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@fmt_fm912_90016 = private unnamed_addr constant [45 x i8] c" \0A *%5sEND*              END OF TEST - %5s\0A\0A\00", align 1
@fmt_fm912_90018 = private unnamed_addr constant [40 x i8] c" %13s             %20s   *   %10s/%13s\0A\00", align 1
@fmt_fm912_90019 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@fmt_fm912_90020 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@fmt_fm912_90022 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@fmt_fm912_90024 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@fmt_fm912_90026 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@fmt_fm912_90028 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
define void @fm912_() {
entry:
  %t0 = alloca float, i32 10
  %t1 = alloca float, i32 10
  %t2 = alloca i8, i32 20
  %t3 = alloca i8, i32 20
  %t4 = alloca i8, i32 20
  %t5 = alloca i8, i32 200
  %t6 = alloca i8, i32 200
  %t7 = alloca i8, i32 47
  %t8 = alloca i8, i32 47
  %t9 = alloca i8, i32 47
  %t10 = alloca i8, i32 51
  %t11 = alloca i8, i32 12
  %t12 = alloca i8, i32 120
  %t13 = alloca i8, i32 120
  %t14 = alloca i8
  %t15 = alloca i8, i32 4
  %t16 = alloca i8, i32 31
  %t17 = alloca i8, i32 31
  %t18 = alloca i8, i32 31
  %t19 = alloca i8, i32 31
  %t20 = alloca i8, i32 31
  %t21 = alloca i8, i32 31
  %t22 = alloca i8, i32 31
  %t23 = alloca i32
  %t24 = alloca i32
  %t25 = alloca i32
  %t26 = alloca i32, i32 10
  %t27 = alloca i32, i32 10
  %t28 = alloca double
  %t29 = alloca double
  %t30 = alloca double
  %t31 = alloca double
  %t32 = alloca double, i32 10
  %t33 = alloca double, i32 15
  %t34 = alloca i8, i32 15
  %t35 = alloca i8, i32 13
  %t36 = alloca i8, i32 17
  %t37 = alloca i8, i32 17
  %t38 = alloca i8, i32 5
  %t39 = alloca i8, i32 20
  %t40 = alloca i8, i32 20
  %t41 = alloca i8, i32 10
  %t42 = alloca i8, i32 13
  %t43 = alloca i8, i32 31
  %t44 = alloca i8, i32 13
  %t45 = alloca i32
  %t46 = alloca i32
  %t47 = alloca i32
  %t48 = alloca i32
  %t49 = alloca i32
  %t50 = alloca i32
  %t51 = alloca i32
  %t52 = alloca i32
  %t53 = alloca i32
  %t54 = alloca i32
  %t55 = alloca i32
  %t56 = alloca i32
  %t57 = alloca float
  %t58 = alloca i32
  %t59 = alloca i32
  %t60 = alloca i32
  %t61 = alloca float
  %t62 = alloca float
  %t63 = alloca i32
  %t64 = alloca i32
  %t65 = alloca float
  %t66 = alloca float
  %t67 = alloca i32
  %t68 = alloca float
  %t69 = alloca float
  %t70 = alloca i32
  br label %bb0
bb0:
  %t71 = alloca i8, i32 13
  %t72 = getelementptr i8, ptr %t71, i32 0
  store i8 86, ptr %t72
  %t73 = getelementptr i8, ptr %t71, i32 1
  store i8 69, ptr %t73
  %t74 = getelementptr i8, ptr %t71, i32 2
  store i8 82, ptr %t74
  %t75 = getelementptr i8, ptr %t71, i32 3
  store i8 83, ptr %t75
  %t76 = getelementptr i8, ptr %t71, i32 4
  store i8 73, ptr %t76
  %t77 = getelementptr i8, ptr %t71, i32 5
  store i8 79, ptr %t77
  %t78 = getelementptr i8, ptr %t71, i32 6
  store i8 78, ptr %t78
  %t79 = getelementptr i8, ptr %t71, i32 7
  store i8 32, ptr %t79
  %t80 = getelementptr i8, ptr %t71, i32 8
  store i8 50, ptr %t80
  %t81 = getelementptr i8, ptr %t71, i32 9
  store i8 46, ptr %t81
  %t82 = getelementptr i8, ptr %t71, i32 10
  store i8 49, ptr %t82
  %t83 = getelementptr i8, ptr %t71, i32 11
  store i8 32, ptr %t83
  %t84 = getelementptr i8, ptr %t71, i32 12
  store i8 32, ptr %t84
  %t85 = alloca i32
  store i32 0, ptr %t85
  br label %str_loop_cond0
str_loop_cond0:
  %t86 = load i32, ptr %t85
  %t87 = icmp slt i32 %t86, 13
  br i1 %t87, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t88 = icmp slt i32 %t86, 13
  br i1 %t88, label %str_copy2, label %str_pad3
str_copy2:
  %t89 = getelementptr i8, ptr %t71, i32 %t86
  %t90 = load i8, ptr %t89
  %t91 = getelementptr i8, ptr %t35, i32 %t86
  store i8 %t90, ptr %t91
  br label %str_loop_inc4
str_pad3:
  %t92 = getelementptr i8, ptr %t35, i32 %t86
  store i8 32, ptr %t92
  br label %str_loop_inc4
str_loop_inc4:
  %t93 = add i32 %t86, 1
  store i32 %t93, ptr %t85
  br label %str_loop_cond0
str_loop_end5:
  %t94 = alloca i8, i32 17
  %t95 = getelementptr i8, ptr %t94, i32 0
  store i8 57, ptr %t95
  %t96 = getelementptr i8, ptr %t94, i32 1
  store i8 51, ptr %t96
  %t97 = getelementptr i8, ptr %t94, i32 2
  store i8 47, ptr %t97
  %t98 = getelementptr i8, ptr %t94, i32 3
  store i8 49, ptr %t98
  %t99 = getelementptr i8, ptr %t94, i32 4
  store i8 48, ptr %t99
  %t100 = getelementptr i8, ptr %t94, i32 5
  store i8 47, ptr %t100
  %t101 = getelementptr i8, ptr %t94, i32 6
  store i8 50, ptr %t101
  %t102 = getelementptr i8, ptr %t94, i32 7
  store i8 49, ptr %t102
  %t103 = getelementptr i8, ptr %t94, i32 8
  store i8 42, ptr %t103
  %t104 = getelementptr i8, ptr %t94, i32 9
  store i8 50, ptr %t104
  %t105 = getelementptr i8, ptr %t94, i32 10
  store i8 49, ptr %t105
  %t106 = getelementptr i8, ptr %t94, i32 11
  store i8 46, ptr %t106
  %t107 = getelementptr i8, ptr %t94, i32 12
  store i8 48, ptr %t107
  %t108 = getelementptr i8, ptr %t94, i32 13
  store i8 50, ptr %t108
  %t109 = getelementptr i8, ptr %t94, i32 14
  store i8 46, ptr %t109
  %t110 = getelementptr i8, ptr %t94, i32 15
  store i8 48, ptr %t110
  %t111 = getelementptr i8, ptr %t94, i32 16
  store i8 48, ptr %t111
  %t112 = alloca i32
  store i32 0, ptr %t112
  br label %str_loop_cond6
str_loop_cond6:
  %t113 = load i32, ptr %t112
  %t114 = icmp slt i32 %t113, 17
  br i1 %t114, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t115 = icmp slt i32 %t113, 17
  br i1 %t115, label %str_copy8, label %str_pad9
str_copy8:
  %t116 = getelementptr i8, ptr %t94, i32 %t113
  %t117 = load i8, ptr %t116
  %t118 = getelementptr i8, ptr %t36, i32 %t113
  store i8 %t117, ptr %t118
  br label %str_loop_inc10
str_pad9:
  %t119 = getelementptr i8, ptr %t36, i32 %t113
  store i8 32, ptr %t119
  br label %str_loop_inc10
str_loop_inc10:
  %t120 = add i32 %t113, 1
  store i32 %t120, ptr %t112
  br label %str_loop_cond6
str_loop_end11:
  %t121 = alloca i8, i32 13
  %t122 = getelementptr i8, ptr %t121, i32 0
  store i8 42, ptr %t122
  %t123 = getelementptr i8, ptr %t121, i32 1
  store i8 78, ptr %t123
  %t124 = getelementptr i8, ptr %t121, i32 2
  store i8 79, ptr %t124
  %t125 = getelementptr i8, ptr %t121, i32 3
  store i8 32, ptr %t125
  %t126 = getelementptr i8, ptr %t121, i32 4
  store i8 68, ptr %t126
  %t127 = getelementptr i8, ptr %t121, i32 5
  store i8 65, ptr %t127
  %t128 = getelementptr i8, ptr %t121, i32 6
  store i8 84, ptr %t128
  %t129 = getelementptr i8, ptr %t121, i32 7
  store i8 69, ptr %t129
  %t130 = getelementptr i8, ptr %t121, i32 8
  store i8 42, ptr %t130
  %t131 = getelementptr i8, ptr %t121, i32 9
  store i8 84, ptr %t131
  %t132 = getelementptr i8, ptr %t121, i32 10
  store i8 73, ptr %t132
  %t133 = getelementptr i8, ptr %t121, i32 11
  store i8 77, ptr %t133
  %t134 = getelementptr i8, ptr %t121, i32 12
  store i8 69, ptr %t134
  %t135 = alloca i32
  store i32 0, ptr %t135
  br label %str_loop_cond12
str_loop_cond12:
  %t136 = load i32, ptr %t135
  %t137 = icmp slt i32 %t136, 17
  br i1 %t137, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t138 = icmp slt i32 %t136, 13
  br i1 %t138, label %str_copy14, label %str_pad15
str_copy14:
  %t139 = getelementptr i8, ptr %t121, i32 %t136
  %t140 = load i8, ptr %t139
  %t141 = getelementptr i8, ptr %t37, i32 %t136
  store i8 %t140, ptr %t141
  br label %str_loop_inc16
str_pad15:
  %t142 = getelementptr i8, ptr %t37, i32 %t136
  store i8 32, ptr %t142
  br label %str_loop_inc16
str_loop_inc16:
  %t143 = add i32 %t136, 1
  store i32 %t143, ptr %t135
  br label %str_loop_cond12
str_loop_end17:
  %t144 = alloca i8, i32 16
  %t145 = getelementptr i8, ptr %t144, i32 0
  store i8 42, ptr %t145
  %t146 = getelementptr i8, ptr %t144, i32 1
  store i8 78, ptr %t146
  %t147 = getelementptr i8, ptr %t144, i32 2
  store i8 79, ptr %t147
  %t148 = getelementptr i8, ptr %t144, i32 3
  store i8 78, ptr %t148
  %t149 = getelementptr i8, ptr %t144, i32 4
  store i8 69, ptr %t149
  %t150 = getelementptr i8, ptr %t144, i32 5
  store i8 32, ptr %t150
  %t151 = getelementptr i8, ptr %t144, i32 6
  store i8 83, ptr %t151
  %t152 = getelementptr i8, ptr %t144, i32 7
  store i8 80, ptr %t152
  %t153 = getelementptr i8, ptr %t144, i32 8
  store i8 69, ptr %t153
  %t154 = getelementptr i8, ptr %t144, i32 9
  store i8 67, ptr %t154
  %t155 = getelementptr i8, ptr %t144, i32 10
  store i8 73, ptr %t155
  %t156 = getelementptr i8, ptr %t144, i32 11
  store i8 70, ptr %t156
  %t157 = getelementptr i8, ptr %t144, i32 12
  store i8 73, ptr %t157
  %t158 = getelementptr i8, ptr %t144, i32 13
  store i8 69, ptr %t158
  %t159 = getelementptr i8, ptr %t144, i32 14
  store i8 68, ptr %t159
  %t160 = getelementptr i8, ptr %t144, i32 15
  store i8 42, ptr %t160
  %t161 = alloca i32
  store i32 0, ptr %t161
  br label %str_loop_cond18
str_loop_cond18:
  %t162 = load i32, ptr %t161
  %t163 = icmp slt i32 %t162, 20
  br i1 %t163, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t164 = icmp slt i32 %t162, 16
  br i1 %t164, label %str_copy20, label %str_pad21
str_copy20:
  %t165 = getelementptr i8, ptr %t144, i32 %t162
  %t166 = load i8, ptr %t165
  %t167 = getelementptr i8, ptr %t39, i32 %t162
  store i8 %t166, ptr %t167
  br label %str_loop_inc22
str_pad21:
  %t168 = getelementptr i8, ptr %t39, i32 %t162
  store i8 32, ptr %t168
  br label %str_loop_inc22
str_loop_inc22:
  %t169 = add i32 %t162, 1
  store i32 %t169, ptr %t161
  br label %str_loop_cond18
str_loop_end23:
  %t170 = alloca i8, i32 17
  %t171 = getelementptr i8, ptr %t170, i32 0
  store i8 42, ptr %t171
  %t172 = getelementptr i8, ptr %t170, i32 1
  store i8 78, ptr %t172
  %t173 = getelementptr i8, ptr %t170, i32 2
  store i8 79, ptr %t173
  %t174 = getelementptr i8, ptr %t170, i32 3
  store i8 32, ptr %t174
  %t175 = getelementptr i8, ptr %t170, i32 4
  store i8 67, ptr %t175
  %t176 = getelementptr i8, ptr %t170, i32 5
  store i8 79, ptr %t176
  %t177 = getelementptr i8, ptr %t170, i32 6
  store i8 77, ptr %t177
  %t178 = getelementptr i8, ptr %t170, i32 7
  store i8 80, ptr %t178
  %t179 = getelementptr i8, ptr %t170, i32 8
  store i8 65, ptr %t179
  %t180 = getelementptr i8, ptr %t170, i32 9
  store i8 78, ptr %t180
  %t181 = getelementptr i8, ptr %t170, i32 10
  store i8 89, ptr %t181
  %t182 = getelementptr i8, ptr %t170, i32 11
  store i8 32, ptr %t182
  %t183 = getelementptr i8, ptr %t170, i32 12
  store i8 78, ptr %t183
  %t184 = getelementptr i8, ptr %t170, i32 13
  store i8 65, ptr %t184
  %t185 = getelementptr i8, ptr %t170, i32 14
  store i8 77, ptr %t185
  %t186 = getelementptr i8, ptr %t170, i32 15
  store i8 69, ptr %t186
  %t187 = getelementptr i8, ptr %t170, i32 16
  store i8 42, ptr %t187
  %t188 = alloca i32
  store i32 0, ptr %t188
  br label %str_loop_cond24
str_loop_cond24:
  %t189 = load i32, ptr %t188
  %t190 = icmp slt i32 %t189, 20
  br i1 %t190, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t191 = icmp slt i32 %t189, 17
  br i1 %t191, label %str_copy26, label %str_pad27
str_copy26:
  %t192 = getelementptr i8, ptr %t170, i32 %t189
  %t193 = load i8, ptr %t192
  %t194 = getelementptr i8, ptr %t40, i32 %t189
  store i8 %t193, ptr %t194
  br label %str_loop_inc28
str_pad27:
  %t195 = getelementptr i8, ptr %t40, i32 %t189
  store i8 32, ptr %t195
  br label %str_loop_inc28
str_loop_inc28:
  %t196 = add i32 %t189, 1
  store i32 %t196, ptr %t188
  br label %str_loop_cond24
str_loop_end29:
  %t197 = alloca i8, i32 9
  %t198 = getelementptr i8, ptr %t197, i32 0
  store i8 42, ptr %t198
  %t199 = getelementptr i8, ptr %t197, i32 1
  store i8 78, ptr %t199
  %t200 = getelementptr i8, ptr %t197, i32 2
  store i8 79, ptr %t200
  %t201 = getelementptr i8, ptr %t197, i32 3
  store i8 32, ptr %t201
  %t202 = getelementptr i8, ptr %t197, i32 4
  store i8 84, ptr %t202
  %t203 = getelementptr i8, ptr %t197, i32 5
  store i8 65, ptr %t203
  %t204 = getelementptr i8, ptr %t197, i32 6
  store i8 80, ptr %t204
  %t205 = getelementptr i8, ptr %t197, i32 7
  store i8 69, ptr %t205
  %t206 = getelementptr i8, ptr %t197, i32 8
  store i8 42, ptr %t206
  %t207 = alloca i32
  store i32 0, ptr %t207
  br label %str_loop_cond30
str_loop_cond30:
  %t208 = load i32, ptr %t207
  %t209 = icmp slt i32 %t208, 10
  br i1 %t209, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t210 = icmp slt i32 %t208, 9
  br i1 %t210, label %str_copy32, label %str_pad33
str_copy32:
  %t211 = getelementptr i8, ptr %t197, i32 %t208
  %t212 = load i8, ptr %t211
  %t213 = getelementptr i8, ptr %t41, i32 %t208
  store i8 %t212, ptr %t213
  br label %str_loop_inc34
str_pad33:
  %t214 = getelementptr i8, ptr %t41, i32 %t208
  store i8 32, ptr %t214
  br label %str_loop_inc34
str_loop_inc34:
  %t215 = add i32 %t208, 1
  store i32 %t215, ptr %t207
  br label %str_loop_cond30
str_loop_end35:
  %t216 = alloca i8, i32 12
  %t217 = getelementptr i8, ptr %t216, i32 0
  store i8 42, ptr %t217
  %t218 = getelementptr i8, ptr %t216, i32 1
  store i8 78, ptr %t218
  %t219 = getelementptr i8, ptr %t216, i32 2
  store i8 79, ptr %t219
  %t220 = getelementptr i8, ptr %t216, i32 3
  store i8 32, ptr %t220
  %t221 = getelementptr i8, ptr %t216, i32 4
  store i8 80, ptr %t221
  %t222 = getelementptr i8, ptr %t216, i32 5
  store i8 82, ptr %t222
  %t223 = getelementptr i8, ptr %t216, i32 6
  store i8 79, ptr %t223
  %t224 = getelementptr i8, ptr %t216, i32 7
  store i8 74, ptr %t224
  %t225 = getelementptr i8, ptr %t216, i32 8
  store i8 69, ptr %t225
  %t226 = getelementptr i8, ptr %t216, i32 9
  store i8 67, ptr %t226
  %t227 = getelementptr i8, ptr %t216, i32 10
  store i8 84, ptr %t227
  %t228 = getelementptr i8, ptr %t216, i32 11
  store i8 42, ptr %t228
  %t229 = alloca i32
  store i32 0, ptr %t229
  br label %str_loop_cond36
str_loop_cond36:
  %t230 = load i32, ptr %t229
  %t231 = icmp slt i32 %t230, 13
  br i1 %t231, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t232 = icmp slt i32 %t230, 12
  br i1 %t232, label %str_copy38, label %str_pad39
str_copy38:
  %t233 = getelementptr i8, ptr %t216, i32 %t230
  %t234 = load i8, ptr %t233
  %t235 = getelementptr i8, ptr %t42, i32 %t230
  store i8 %t234, ptr %t235
  br label %str_loop_inc40
str_pad39:
  %t236 = getelementptr i8, ptr %t42, i32 %t230
  store i8 32, ptr %t236
  br label %str_loop_inc40
str_loop_inc40:
  %t237 = add i32 %t230, 1
  store i32 %t237, ptr %t229
  br label %str_loop_cond36
str_loop_end41:
  %t238 = alloca i8, i32 13
  %t239 = getelementptr i8, ptr %t238, i32 0
  store i8 42, ptr %t239
  %t240 = getelementptr i8, ptr %t238, i32 1
  store i8 78, ptr %t240
  %t241 = getelementptr i8, ptr %t238, i32 2
  store i8 79, ptr %t241
  %t242 = getelementptr i8, ptr %t238, i32 3
  store i8 32, ptr %t242
  %t243 = getelementptr i8, ptr %t238, i32 4
  store i8 84, ptr %t243
  %t244 = getelementptr i8, ptr %t238, i32 5
  store i8 65, ptr %t244
  %t245 = getelementptr i8, ptr %t238, i32 6
  store i8 80, ptr %t245
  %t246 = getelementptr i8, ptr %t238, i32 7
  store i8 69, ptr %t246
  %t247 = getelementptr i8, ptr %t238, i32 8
  store i8 32, ptr %t247
  %t248 = getelementptr i8, ptr %t238, i32 9
  store i8 68, ptr %t248
  %t249 = getelementptr i8, ptr %t238, i32 10
  store i8 65, ptr %t249
  %t250 = getelementptr i8, ptr %t238, i32 11
  store i8 84, ptr %t250
  %t251 = getelementptr i8, ptr %t238, i32 12
  store i8 69, ptr %t251
  %t252 = alloca i32
  store i32 0, ptr %t252
  br label %str_loop_cond42
str_loop_cond42:
  %t253 = load i32, ptr %t252
  %t254 = icmp slt i32 %t253, 13
  br i1 %t254, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t255 = icmp slt i32 %t253, 13
  br i1 %t255, label %str_copy44, label %str_pad45
str_copy44:
  %t256 = getelementptr i8, ptr %t238, i32 %t253
  %t257 = load i8, ptr %t256
  %t258 = getelementptr i8, ptr %t44, i32 %t253
  store i8 %t257, ptr %t258
  br label %str_loop_inc46
str_pad45:
  %t259 = getelementptr i8, ptr %t44, i32 %t253
  store i8 32, ptr %t259
  br label %str_loop_inc46
str_loop_inc46:
  %t260 = add i32 %t253, 1
  store i32 %t260, ptr %t252
  br label %str_loop_cond42
str_loop_end47:
  %t261 = alloca i8, i32 5
  %t262 = getelementptr i8, ptr %t261, i32 0
  store i8 88, ptr %t262
  %t263 = getelementptr i8, ptr %t261, i32 1
  store i8 88, ptr %t263
  %t264 = getelementptr i8, ptr %t261, i32 2
  store i8 88, ptr %t264
  %t265 = getelementptr i8, ptr %t261, i32 3
  store i8 88, ptr %t265
  %t266 = getelementptr i8, ptr %t261, i32 4
  store i8 88, ptr %t266
  %t267 = alloca i32
  store i32 0, ptr %t267
  br label %str_loop_cond48
str_loop_cond48:
  %t268 = load i32, ptr %t267
  %t269 = icmp slt i32 %t268, 5
  br i1 %t269, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t270 = icmp slt i32 %t268, 5
  br i1 %t270, label %str_copy50, label %str_pad51
str_copy50:
  %t271 = getelementptr i8, ptr %t261, i32 %t268
  %t272 = load i8, ptr %t271
  %t273 = getelementptr i8, ptr %t38, i32 %t268
  store i8 %t272, ptr %t273
  br label %str_loop_inc52
str_pad51:
  %t274 = getelementptr i8, ptr %t38, i32 %t268
  store i8 32, ptr %t274
  br label %str_loop_inc52
str_loop_inc52:
  %t275 = add i32 %t268, 1
  store i32 %t275, ptr %t267
  br label %str_loop_cond48
str_loop_end53:
  %t276 = alloca i8, i32 31
  %t277 = getelementptr i8, ptr %t276, i32 0
  store i8 32, ptr %t277
  %t278 = getelementptr i8, ptr %t276, i32 1
  store i8 32, ptr %t278
  %t279 = getelementptr i8, ptr %t276, i32 2
  store i8 32, ptr %t279
  %t280 = getelementptr i8, ptr %t276, i32 3
  store i8 32, ptr %t280
  %t281 = getelementptr i8, ptr %t276, i32 4
  store i8 32, ptr %t281
  %t282 = getelementptr i8, ptr %t276, i32 5
  store i8 32, ptr %t282
  %t283 = getelementptr i8, ptr %t276, i32 6
  store i8 32, ptr %t283
  %t284 = getelementptr i8, ptr %t276, i32 7
  store i8 32, ptr %t284
  %t285 = getelementptr i8, ptr %t276, i32 8
  store i8 32, ptr %t285
  %t286 = getelementptr i8, ptr %t276, i32 9
  store i8 32, ptr %t286
  %t287 = getelementptr i8, ptr %t276, i32 10
  store i8 32, ptr %t287
  %t288 = getelementptr i8, ptr %t276, i32 11
  store i8 32, ptr %t288
  %t289 = getelementptr i8, ptr %t276, i32 12
  store i8 32, ptr %t289
  %t290 = getelementptr i8, ptr %t276, i32 13
  store i8 32, ptr %t290
  %t291 = getelementptr i8, ptr %t276, i32 14
  store i8 32, ptr %t291
  %t292 = getelementptr i8, ptr %t276, i32 15
  store i8 32, ptr %t292
  %t293 = getelementptr i8, ptr %t276, i32 16
  store i8 32, ptr %t293
  %t294 = getelementptr i8, ptr %t276, i32 17
  store i8 32, ptr %t294
  %t295 = getelementptr i8, ptr %t276, i32 18
  store i8 32, ptr %t295
  %t296 = getelementptr i8, ptr %t276, i32 19
  store i8 32, ptr %t296
  %t297 = getelementptr i8, ptr %t276, i32 20
  store i8 32, ptr %t297
  %t298 = getelementptr i8, ptr %t276, i32 21
  store i8 32, ptr %t298
  %t299 = getelementptr i8, ptr %t276, i32 22
  store i8 32, ptr %t299
  %t300 = getelementptr i8, ptr %t276, i32 23
  store i8 32, ptr %t300
  %t301 = getelementptr i8, ptr %t276, i32 24
  store i8 32, ptr %t301
  %t302 = getelementptr i8, ptr %t276, i32 25
  store i8 32, ptr %t302
  %t303 = getelementptr i8, ptr %t276, i32 26
  store i8 32, ptr %t303
  %t304 = getelementptr i8, ptr %t276, i32 27
  store i8 32, ptr %t304
  %t305 = getelementptr i8, ptr %t276, i32 28
  store i8 32, ptr %t305
  %t306 = getelementptr i8, ptr %t276, i32 29
  store i8 32, ptr %t306
  %t307 = getelementptr i8, ptr %t276, i32 30
  store i8 32, ptr %t307
  %t308 = alloca i32
  store i32 0, ptr %t308
  br label %str_loop_cond54
str_loop_cond54:
  %t309 = load i32, ptr %t308
  %t310 = icmp slt i32 %t309, 31
  br i1 %t310, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t311 = icmp slt i32 %t309, 31
  br i1 %t311, label %str_copy56, label %str_pad57
str_copy56:
  %t312 = getelementptr i8, ptr %t276, i32 %t309
  %t313 = load i8, ptr %t312
  %t314 = getelementptr i8, ptr %t43, i32 %t309
  store i8 %t313, ptr %t314
  br label %str_loop_inc58
str_pad57:
  %t315 = getelementptr i8, ptr %t43, i32 %t309
  store i8 32, ptr %t315
  br label %str_loop_inc58
str_loop_inc58:
  %t316 = add i32 %t309, 1
  store i32 %t316, ptr %t308
  br label %str_loop_cond54
str_loop_end59:
  store i32 0, ptr %t45
  store i32 0, ptr %t46
  store i32 0, ptr %t47
  store i32 0, ptr %t48
  store i32 0, ptr %t49
  store i32 0, ptr %t50
  store i32 0, ptr %t51
  store i32 05, ptr %t52
  store i32 06, ptr %t53
  store i32 24, ptr %t54
  %t317 = alloca i8, i32 15
  %t318 = getelementptr i8, ptr %t317, i32 0
  store i8 32, ptr %t318
  %t319 = getelementptr i8, ptr %t317, i32 1
  store i8 32, ptr %t319
  %t320 = getelementptr i8, ptr %t317, i32 2
  store i8 32, ptr %t320
  %t321 = getelementptr i8, ptr %t317, i32 3
  store i8 32, ptr %t321
  %t322 = getelementptr i8, ptr %t317, i32 4
  store i8 32, ptr %t322
  %t323 = getelementptr i8, ptr %t317, i32 5
  store i8 32, ptr %t323
  %t324 = getelementptr i8, ptr %t317, i32 6
  store i8 32, ptr %t324
  %t325 = getelementptr i8, ptr %t317, i32 7
  store i8 32, ptr %t325
  %t326 = getelementptr i8, ptr %t317, i32 8
  store i8 68, ptr %t326
  %t327 = getelementptr i8, ptr %t317, i32 9
  store i8 73, ptr %t327
  %t328 = getelementptr i8, ptr %t317, i32 10
  store i8 82, ptr %t328
  %t329 = getelementptr i8, ptr %t317, i32 11
  store i8 70, ptr %t329
  %t330 = getelementptr i8, ptr %t317, i32 12
  store i8 73, ptr %t330
  %t331 = getelementptr i8, ptr %t317, i32 13
  store i8 76, ptr %t331
  %t332 = getelementptr i8, ptr %t317, i32 14
  store i8 69, ptr %t332
  %t333 = alloca i32
  store i32 0, ptr %t333
  br label %str_loop_cond60
str_loop_cond60:
  %t334 = load i32, ptr %t333
  %t335 = icmp slt i32 %t334, 15
  br i1 %t335, label %str_loop_body61, label %str_loop_end65
str_loop_body61:
  %t336 = icmp slt i32 %t334, 15
  br i1 %t336, label %str_copy62, label %str_pad63
str_copy62:
  %t337 = getelementptr i8, ptr %t317, i32 %t334
  %t338 = load i8, ptr %t337
  %t339 = getelementptr i8, ptr %t34, i32 %t334
  store i8 %t338, ptr %t339
  br label %str_loop_inc64
str_pad63:
  %t340 = getelementptr i8, ptr %t34, i32 %t334
  store i8 32, ptr %t340
  br label %str_loop_inc64
str_loop_inc64:
  %t341 = add i32 %t334, 1
  store i32 %t341, ptr %t333
  br label %str_loop_cond60
str_loop_end65:
  %t342 = load i32, ptr %t53
  store i32 %t342, ptr %t55
  %t343 = load i32, ptr %t54
  store i32 %t343, ptr %t56
  store i32 26, ptr %t49
  %t344 = alloca i8, i32 5
  %t345 = getelementptr i8, ptr %t344, i32 0
  store i8 70, ptr %t345
  %t346 = getelementptr i8, ptr %t344, i32 1
  store i8 77, ptr %t346
  %t347 = getelementptr i8, ptr %t344, i32 2
  store i8 57, ptr %t347
  %t348 = getelementptr i8, ptr %t344, i32 3
  store i8 49, ptr %t348
  %t349 = getelementptr i8, ptr %t344, i32 4
  store i8 50, ptr %t349
  %t350 = alloca i32
  store i32 0, ptr %t350
  br label %str_loop_cond66
str_loop_cond66:
  %t351 = load i32, ptr %t350
  %t352 = icmp slt i32 %t351, 5
  br i1 %t352, label %str_loop_body67, label %str_loop_end71
str_loop_body67:
  %t353 = icmp slt i32 %t351, 5
  br i1 %t353, label %str_copy68, label %str_pad69
str_copy68:
  %t354 = getelementptr i8, ptr %t344, i32 %t351
  %t355 = load i8, ptr %t354
  %t356 = getelementptr i8, ptr %t38, i32 %t351
  store i8 %t355, ptr %t356
  br label %str_loop_inc70
str_pad69:
  %t357 = getelementptr i8, ptr %t38, i32 %t351
  store i8 32, ptr %t357
  br label %str_loop_inc70
str_loop_inc70:
  %t358 = add i32 %t351, 1
  store i32 %t358, ptr %t350
  br label %str_loop_cond66
str_loop_end71:
  %t359 = alloca i8, i32 25
  %t360 = getelementptr i8, ptr %t359, i32 0
  store i8 82, ptr %t360
  %t361 = getelementptr i8, ptr %t359, i32 1
  store i8 69, ptr %t361
  %t362 = getelementptr i8, ptr %t359, i32 2
  store i8 67, ptr %t362
  %t363 = getelementptr i8, ptr %t359, i32 3
  store i8 79, ptr %t363
  %t364 = getelementptr i8, ptr %t359, i32 4
  store i8 82, ptr %t364
  %t365 = getelementptr i8, ptr %t359, i32 5
  store i8 68, ptr %t365
  %t366 = getelementptr i8, ptr %t359, i32 6
  store i8 32, ptr %t366
  %t367 = getelementptr i8, ptr %t359, i32 7
  store i8 49, ptr %t367
  %t368 = getelementptr i8, ptr %t359, i32 8
  store i8 32, ptr %t368
  %t369 = getelementptr i8, ptr %t359, i32 9
  store i8 45, ptr %t369
  %t370 = getelementptr i8, ptr %t359, i32 10
  store i8 32, ptr %t370
  %t371 = getelementptr i8, ptr %t359, i32 11
  store i8 69, ptr %t371
  %t372 = getelementptr i8, ptr %t359, i32 12
  store i8 82, ptr %t372
  %t373 = getelementptr i8, ptr %t359, i32 13
  store i8 82, ptr %t373
  %t374 = getelementptr i8, ptr %t359, i32 14
  store i8 32, ptr %t374
  %t375 = getelementptr i8, ptr %t359, i32 15
  store i8 80, ptr %t375
  %t376 = getelementptr i8, ptr %t359, i32 16
  store i8 65, ptr %t376
  %t377 = getelementptr i8, ptr %t359, i32 17
  store i8 84, ptr %t377
  %t378 = getelementptr i8, ptr %t359, i32 18
  store i8 72, ptr %t378
  %t379 = getelementptr i8, ptr %t359, i32 19
  store i8 32, ptr %t379
  %t380 = getelementptr i8, ptr %t359, i32 20
  store i8 84, ptr %t380
  %t381 = getelementptr i8, ptr %t359, i32 21
  store i8 65, ptr %t381
  %t382 = getelementptr i8, ptr %t359, i32 22
  store i8 75, ptr %t382
  %t383 = getelementptr i8, ptr %t359, i32 23
  store i8 69, ptr %t383
  %t384 = getelementptr i8, ptr %t359, i32 24
  store i8 78, ptr %t384
  %t385 = alloca i32
  store i32 0, ptr %t385
  br label %str_loop_cond72
str_loop_cond72:
  %t386 = load i32, ptr %t385
  %t387 = icmp slt i32 %t386, 31
  br i1 %t387, label %str_loop_body73, label %str_loop_end77
str_loop_body73:
  %t388 = icmp slt i32 %t386, 25
  br i1 %t388, label %str_copy74, label %str_pad75
str_copy74:
  %t389 = getelementptr i8, ptr %t359, i32 %t386
  %t390 = load i8, ptr %t389
  %t391 = getelementptr i8, ptr %t17, i32 %t386
  store i8 %t390, ptr %t391
  br label %str_loop_inc76
str_pad75:
  %t392 = getelementptr i8, ptr %t17, i32 %t386
  store i8 32, ptr %t392
  br label %str_loop_inc76
str_loop_inc76:
  %t393 = add i32 %t386, 1
  store i32 %t393, ptr %t385
  br label %str_loop_cond72
str_loop_end77:
  %t394 = alloca i8, i32 25
  %t395 = getelementptr i8, ptr %t394, i32 0
  store i8 82, ptr %t395
  %t396 = getelementptr i8, ptr %t394, i32 1
  store i8 69, ptr %t396
  %t397 = getelementptr i8, ptr %t394, i32 2
  store i8 67, ptr %t397
  %t398 = getelementptr i8, ptr %t394, i32 3
  store i8 79, ptr %t398
  %t399 = getelementptr i8, ptr %t394, i32 4
  store i8 82, ptr %t399
  %t400 = getelementptr i8, ptr %t394, i32 5
  store i8 68, ptr %t400
  %t401 = getelementptr i8, ptr %t394, i32 6
  store i8 32, ptr %t401
  %t402 = getelementptr i8, ptr %t394, i32 7
  store i8 50, ptr %t402
  %t403 = getelementptr i8, ptr %t394, i32 8
  store i8 32, ptr %t403
  %t404 = getelementptr i8, ptr %t394, i32 9
  store i8 45, ptr %t404
  %t405 = getelementptr i8, ptr %t394, i32 10
  store i8 32, ptr %t405
  %t406 = getelementptr i8, ptr %t394, i32 11
  store i8 69, ptr %t406
  %t407 = getelementptr i8, ptr %t394, i32 12
  store i8 82, ptr %t407
  %t408 = getelementptr i8, ptr %t394, i32 13
  store i8 82, ptr %t408
  %t409 = getelementptr i8, ptr %t394, i32 14
  store i8 32, ptr %t409
  %t410 = getelementptr i8, ptr %t394, i32 15
  store i8 80, ptr %t410
  %t411 = getelementptr i8, ptr %t394, i32 16
  store i8 65, ptr %t411
  %t412 = getelementptr i8, ptr %t394, i32 17
  store i8 84, ptr %t412
  %t413 = getelementptr i8, ptr %t394, i32 18
  store i8 72, ptr %t413
  %t414 = getelementptr i8, ptr %t394, i32 19
  store i8 32, ptr %t414
  %t415 = getelementptr i8, ptr %t394, i32 20
  store i8 84, ptr %t415
  %t416 = getelementptr i8, ptr %t394, i32 21
  store i8 65, ptr %t416
  %t417 = getelementptr i8, ptr %t394, i32 22
  store i8 75, ptr %t417
  %t418 = getelementptr i8, ptr %t394, i32 23
  store i8 69, ptr %t418
  %t419 = getelementptr i8, ptr %t394, i32 24
  store i8 78, ptr %t419
  %t420 = alloca i32
  store i32 0, ptr %t420
  br label %str_loop_cond78
str_loop_cond78:
  %t421 = load i32, ptr %t420
  %t422 = icmp slt i32 %t421, 31
  br i1 %t422, label %str_loop_body79, label %str_loop_end83
str_loop_body79:
  %t423 = icmp slt i32 %t421, 25
  br i1 %t423, label %str_copy80, label %str_pad81
str_copy80:
  %t424 = getelementptr i8, ptr %t394, i32 %t421
  %t425 = load i8, ptr %t424
  %t426 = getelementptr i8, ptr %t18, i32 %t421
  store i8 %t425, ptr %t426
  br label %str_loop_inc82
str_pad81:
  %t427 = getelementptr i8, ptr %t18, i32 %t421
  store i8 32, ptr %t427
  br label %str_loop_inc82
str_loop_inc82:
  %t428 = add i32 %t421, 1
  store i32 %t428, ptr %t420
  br label %str_loop_cond78
str_loop_end83:
  %t429 = alloca i8, i32 25
  %t430 = getelementptr i8, ptr %t429, i32 0
  store i8 82, ptr %t430
  %t431 = getelementptr i8, ptr %t429, i32 1
  store i8 69, ptr %t431
  %t432 = getelementptr i8, ptr %t429, i32 2
  store i8 67, ptr %t432
  %t433 = getelementptr i8, ptr %t429, i32 3
  store i8 79, ptr %t433
  %t434 = getelementptr i8, ptr %t429, i32 4
  store i8 82, ptr %t434
  %t435 = getelementptr i8, ptr %t429, i32 5
  store i8 68, ptr %t435
  %t436 = getelementptr i8, ptr %t429, i32 6
  store i8 32, ptr %t436
  %t437 = getelementptr i8, ptr %t429, i32 7
  store i8 51, ptr %t437
  %t438 = getelementptr i8, ptr %t429, i32 8
  store i8 32, ptr %t438
  %t439 = getelementptr i8, ptr %t429, i32 9
  store i8 45, ptr %t439
  %t440 = getelementptr i8, ptr %t429, i32 10
  store i8 32, ptr %t440
  %t441 = getelementptr i8, ptr %t429, i32 11
  store i8 69, ptr %t441
  %t442 = getelementptr i8, ptr %t429, i32 12
  store i8 82, ptr %t442
  %t443 = getelementptr i8, ptr %t429, i32 13
  store i8 82, ptr %t443
  %t444 = getelementptr i8, ptr %t429, i32 14
  store i8 32, ptr %t444
  %t445 = getelementptr i8, ptr %t429, i32 15
  store i8 80, ptr %t445
  %t446 = getelementptr i8, ptr %t429, i32 16
  store i8 65, ptr %t446
  %t447 = getelementptr i8, ptr %t429, i32 17
  store i8 84, ptr %t447
  %t448 = getelementptr i8, ptr %t429, i32 18
  store i8 72, ptr %t448
  %t449 = getelementptr i8, ptr %t429, i32 19
  store i8 32, ptr %t449
  %t450 = getelementptr i8, ptr %t429, i32 20
  store i8 84, ptr %t450
  %t451 = getelementptr i8, ptr %t429, i32 21
  store i8 65, ptr %t451
  %t452 = getelementptr i8, ptr %t429, i32 22
  store i8 75, ptr %t452
  %t453 = getelementptr i8, ptr %t429, i32 23
  store i8 69, ptr %t453
  %t454 = getelementptr i8, ptr %t429, i32 24
  store i8 78, ptr %t454
  %t455 = alloca i32
  store i32 0, ptr %t455
  br label %str_loop_cond84
str_loop_cond84:
  %t456 = load i32, ptr %t455
  %t457 = icmp slt i32 %t456, 31
  br i1 %t457, label %str_loop_body85, label %str_loop_end89
str_loop_body85:
  %t458 = icmp slt i32 %t456, 25
  br i1 %t458, label %str_copy86, label %str_pad87
str_copy86:
  %t459 = getelementptr i8, ptr %t429, i32 %t456
  %t460 = load i8, ptr %t459
  %t461 = getelementptr i8, ptr %t19, i32 %t456
  store i8 %t460, ptr %t461
  br label %str_loop_inc88
str_pad87:
  %t462 = getelementptr i8, ptr %t19, i32 %t456
  store i8 32, ptr %t462
  br label %str_loop_inc88
str_loop_inc88:
  %t463 = add i32 %t456, 1
  store i32 %t463, ptr %t455
  br label %str_loop_cond84
str_loop_end89:
  %t464 = alloca i8, i32 25
  %t465 = getelementptr i8, ptr %t464, i32 0
  store i8 82, ptr %t465
  %t466 = getelementptr i8, ptr %t464, i32 1
  store i8 69, ptr %t466
  %t467 = getelementptr i8, ptr %t464, i32 2
  store i8 67, ptr %t467
  %t468 = getelementptr i8, ptr %t464, i32 3
  store i8 79, ptr %t468
  %t469 = getelementptr i8, ptr %t464, i32 4
  store i8 82, ptr %t469
  %t470 = getelementptr i8, ptr %t464, i32 5
  store i8 68, ptr %t470
  %t471 = getelementptr i8, ptr %t464, i32 6
  store i8 32, ptr %t471
  %t472 = getelementptr i8, ptr %t464, i32 7
  store i8 52, ptr %t472
  %t473 = getelementptr i8, ptr %t464, i32 8
  store i8 32, ptr %t473
  %t474 = getelementptr i8, ptr %t464, i32 9
  store i8 45, ptr %t474
  %t475 = getelementptr i8, ptr %t464, i32 10
  store i8 32, ptr %t475
  %t476 = getelementptr i8, ptr %t464, i32 11
  store i8 69, ptr %t476
  %t477 = getelementptr i8, ptr %t464, i32 12
  store i8 82, ptr %t477
  %t478 = getelementptr i8, ptr %t464, i32 13
  store i8 82, ptr %t478
  %t479 = getelementptr i8, ptr %t464, i32 14
  store i8 32, ptr %t479
  %t480 = getelementptr i8, ptr %t464, i32 15
  store i8 80, ptr %t480
  %t481 = getelementptr i8, ptr %t464, i32 16
  store i8 65, ptr %t481
  %t482 = getelementptr i8, ptr %t464, i32 17
  store i8 84, ptr %t482
  %t483 = getelementptr i8, ptr %t464, i32 18
  store i8 72, ptr %t483
  %t484 = getelementptr i8, ptr %t464, i32 19
  store i8 32, ptr %t484
  %t485 = getelementptr i8, ptr %t464, i32 20
  store i8 84, ptr %t485
  %t486 = getelementptr i8, ptr %t464, i32 21
  store i8 65, ptr %t486
  %t487 = getelementptr i8, ptr %t464, i32 22
  store i8 75, ptr %t487
  %t488 = getelementptr i8, ptr %t464, i32 23
  store i8 69, ptr %t488
  %t489 = getelementptr i8, ptr %t464, i32 24
  store i8 78, ptr %t489
  %t490 = alloca i32
  store i32 0, ptr %t490
  br label %str_loop_cond90
str_loop_cond90:
  %t491 = load i32, ptr %t490
  %t492 = icmp slt i32 %t491, 31
  br i1 %t492, label %str_loop_body91, label %str_loop_end95
str_loop_body91:
  %t493 = icmp slt i32 %t491, 25
  br i1 %t493, label %str_copy92, label %str_pad93
str_copy92:
  %t494 = getelementptr i8, ptr %t464, i32 %t491
  %t495 = load i8, ptr %t494
  %t496 = getelementptr i8, ptr %t20, i32 %t491
  store i8 %t495, ptr %t496
  br label %str_loop_inc94
str_pad93:
  %t497 = getelementptr i8, ptr %t20, i32 %t491
  store i8 32, ptr %t497
  br label %str_loop_inc94
str_loop_inc94:
  %t498 = add i32 %t491, 1
  store i32 %t498, ptr %t490
  br label %str_loop_cond90
str_loop_end95:
  %t499 = alloca i8, i32 25
  %t500 = getelementptr i8, ptr %t499, i32 0
  store i8 82, ptr %t500
  %t501 = getelementptr i8, ptr %t499, i32 1
  store i8 69, ptr %t501
  %t502 = getelementptr i8, ptr %t499, i32 2
  store i8 67, ptr %t502
  %t503 = getelementptr i8, ptr %t499, i32 3
  store i8 79, ptr %t503
  %t504 = getelementptr i8, ptr %t499, i32 4
  store i8 82, ptr %t504
  %t505 = getelementptr i8, ptr %t499, i32 5
  store i8 68, ptr %t505
  %t506 = getelementptr i8, ptr %t499, i32 6
  store i8 32, ptr %t506
  %t507 = getelementptr i8, ptr %t499, i32 7
  store i8 53, ptr %t507
  %t508 = getelementptr i8, ptr %t499, i32 8
  store i8 32, ptr %t508
  %t509 = getelementptr i8, ptr %t499, i32 9
  store i8 45, ptr %t509
  %t510 = getelementptr i8, ptr %t499, i32 10
  store i8 32, ptr %t510
  %t511 = getelementptr i8, ptr %t499, i32 11
  store i8 69, ptr %t511
  %t512 = getelementptr i8, ptr %t499, i32 12
  store i8 82, ptr %t512
  %t513 = getelementptr i8, ptr %t499, i32 13
  store i8 82, ptr %t513
  %t514 = getelementptr i8, ptr %t499, i32 14
  store i8 32, ptr %t514
  %t515 = getelementptr i8, ptr %t499, i32 15
  store i8 80, ptr %t515
  %t516 = getelementptr i8, ptr %t499, i32 16
  store i8 65, ptr %t516
  %t517 = getelementptr i8, ptr %t499, i32 17
  store i8 84, ptr %t517
  %t518 = getelementptr i8, ptr %t499, i32 18
  store i8 72, ptr %t518
  %t519 = getelementptr i8, ptr %t499, i32 19
  store i8 32, ptr %t519
  %t520 = getelementptr i8, ptr %t499, i32 20
  store i8 84, ptr %t520
  %t521 = getelementptr i8, ptr %t499, i32 21
  store i8 65, ptr %t521
  %t522 = getelementptr i8, ptr %t499, i32 22
  store i8 75, ptr %t522
  %t523 = getelementptr i8, ptr %t499, i32 23
  store i8 69, ptr %t523
  %t524 = getelementptr i8, ptr %t499, i32 24
  store i8 78, ptr %t524
  %t525 = alloca i32
  store i32 0, ptr %t525
  br label %str_loop_cond96
str_loop_cond96:
  %t526 = load i32, ptr %t525
  %t527 = icmp slt i32 %t526, 31
  br i1 %t527, label %str_loop_body97, label %str_loop_end101
str_loop_body97:
  %t528 = icmp slt i32 %t526, 25
  br i1 %t528, label %str_copy98, label %str_pad99
str_copy98:
  %t529 = getelementptr i8, ptr %t499, i32 %t526
  %t530 = load i8, ptr %t529
  %t531 = getelementptr i8, ptr %t21, i32 %t526
  store i8 %t530, ptr %t531
  br label %str_loop_inc100
str_pad99:
  %t532 = getelementptr i8, ptr %t21, i32 %t526
  store i8 32, ptr %t532
  br label %str_loop_inc100
str_loop_inc100:
  %t533 = add i32 %t526, 1
  store i32 %t533, ptr %t525
  br label %str_loop_cond96
str_loop_end101:
  %t534 = alloca i8, i32 29
  %t535 = getelementptr i8, ptr %t534, i32 0
  store i8 82, ptr %t535
  %t536 = getelementptr i8, ptr %t534, i32 1
  store i8 69, ptr %t536
  %t537 = getelementptr i8, ptr %t534, i32 2
  store i8 67, ptr %t537
  %t538 = getelementptr i8, ptr %t534, i32 3
  store i8 79, ptr %t538
  %t539 = getelementptr i8, ptr %t534, i32 4
  store i8 82, ptr %t539
  %t540 = getelementptr i8, ptr %t534, i32 5
  store i8 68, ptr %t540
  %t541 = getelementptr i8, ptr %t534, i32 6
  store i8 32, ptr %t541
  %t542 = getelementptr i8, ptr %t534, i32 7
  store i8 52, ptr %t542
  %t543 = getelementptr i8, ptr %t534, i32 8
  store i8 32, ptr %t543
  %t544 = getelementptr i8, ptr %t534, i32 9
  store i8 43, ptr %t544
  %t545 = getelementptr i8, ptr %t534, i32 10
  store i8 32, ptr %t545
  %t546 = getelementptr i8, ptr %t534, i32 11
  store i8 53, ptr %t546
  %t547 = getelementptr i8, ptr %t534, i32 12
  store i8 32, ptr %t547
  %t548 = getelementptr i8, ptr %t534, i32 13
  store i8 45, ptr %t548
  %t549 = getelementptr i8, ptr %t534, i32 14
  store i8 32, ptr %t549
  %t550 = getelementptr i8, ptr %t534, i32 15
  store i8 69, ptr %t550
  %t551 = getelementptr i8, ptr %t534, i32 16
  store i8 82, ptr %t551
  %t552 = getelementptr i8, ptr %t534, i32 17
  store i8 82, ptr %t552
  %t553 = getelementptr i8, ptr %t534, i32 18
  store i8 32, ptr %t553
  %t554 = getelementptr i8, ptr %t534, i32 19
  store i8 80, ptr %t554
  %t555 = getelementptr i8, ptr %t534, i32 20
  store i8 65, ptr %t555
  %t556 = getelementptr i8, ptr %t534, i32 21
  store i8 84, ptr %t556
  %t557 = getelementptr i8, ptr %t534, i32 22
  store i8 72, ptr %t557
  %t558 = getelementptr i8, ptr %t534, i32 23
  store i8 32, ptr %t558
  %t559 = getelementptr i8, ptr %t534, i32 24
  store i8 84, ptr %t559
  %t560 = getelementptr i8, ptr %t534, i32 25
  store i8 65, ptr %t560
  %t561 = getelementptr i8, ptr %t534, i32 26
  store i8 75, ptr %t561
  %t562 = getelementptr i8, ptr %t534, i32 27
  store i8 69, ptr %t562
  %t563 = getelementptr i8, ptr %t534, i32 28
  store i8 78, ptr %t563
  %t564 = alloca i32
  store i32 0, ptr %t564
  br label %str_loop_cond102
str_loop_cond102:
  %t565 = load i32, ptr %t564
  %t566 = icmp slt i32 %t565, 31
  br i1 %t566, label %str_loop_body103, label %str_loop_end107
str_loop_body103:
  %t567 = icmp slt i32 %t565, 29
  br i1 %t567, label %str_copy104, label %str_pad105
str_copy104:
  %t568 = getelementptr i8, ptr %t534, i32 %t565
  %t569 = load i8, ptr %t568
  %t570 = getelementptr i8, ptr %t22, i32 %t565
  store i8 %t569, ptr %t570
  br label %str_loop_inc106
str_pad105:
  %t571 = getelementptr i8, ptr %t22, i32 %t565
  store i8 32, ptr %t571
  br label %str_loop_inc106
str_loop_inc106:
  %t572 = add i32 %t565, 1
  store i32 %t572, ptr %t564
  br label %str_loop_cond102
str_loop_end107:
  %t573 = load i32, ptr %t53
  %t574 = getelementptr [3 x i8], ptr @str0, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t573, ptr %t574, ptr null, ptr null, i32 0, i32 0)
  br label %bb26
bb26:
  %t575 = load i32, ptr %t53
  %t576 = getelementptr [69 x i8], ptr @str1, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t575, ptr %t576, ptr null, ptr null, i32 0, i32 0)
  br label %bb27
bb27:
  %t577 = load i32, ptr %t53
  %t578 = getelementptr [56 x i8], ptr @str2, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t577, ptr %t578, ptr null, ptr null, i32 0, i32 0)
  br label %bb28
bb28:
  %t579 = load i32, ptr %t53
  %t580 = getelementptr [34 x i8], ptr @str3, i32 0, i32 0
  %t581 = alloca i32, i32 4
  %t582 = getelementptr i32, ptr %t581, i32 0
  store i32 13, ptr %t582
  %t583 = getelementptr i32, ptr %t581, i32 1
  store i32 13, ptr %t583
  %t584 = getelementptr i32, ptr %t581, i32 2
  store i32 17, ptr %t584
  %t585 = getelementptr i32, ptr %t581, i32 3
  store i32 17, ptr %t585
  %t586 = alloca ptr, i32 6
  %t587 = getelementptr ptr, ptr %t586, i32 0
  store ptr %t582, ptr %t587
  %t588 = getelementptr ptr, ptr %t586, i32 1
  store ptr %t583, ptr %t588
  %t589 = getelementptr ptr, ptr %t586, i32 2
  store ptr %t35, ptr %t589
  %t590 = getelementptr ptr, ptr %t586, i32 3
  store ptr %t584, ptr %t590
  %t591 = getelementptr ptr, ptr %t586, i32 4
  store ptr %t585, ptr %t591
  %t592 = getelementptr ptr, ptr %t586, i32 5
  store ptr %t36, ptr %t592
  %t593 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t579, ptr %t580, ptr %t586, ptr %t593, i32 6, i32 0)
  br label %bb29
bb29:
  %t594 = load i32, ptr %t53
  %t595 = getelementptr [50 x i8], ptr @str5, i32 0, i32 0
  %t596 = alloca i32, i32 4
  %t597 = getelementptr i32, ptr %t596, i32 0
  store i32 5, ptr %t597
  %t598 = getelementptr i32, ptr %t596, i32 1
  store i32 5, ptr %t598
  %t599 = getelementptr i32, ptr %t596, i32 2
  store i32 5, ptr %t599
  %t600 = getelementptr i32, ptr %t596, i32 3
  store i32 5, ptr %t600
  %t601 = alloca ptr, i32 6
  %t602 = getelementptr ptr, ptr %t601, i32 0
  store ptr %t597, ptr %t602
  %t603 = getelementptr ptr, ptr %t601, i32 1
  store ptr %t598, ptr %t603
  %t604 = getelementptr ptr, ptr %t601, i32 2
  store ptr %t38, ptr %t604
  %t605 = getelementptr ptr, ptr %t601, i32 3
  store ptr %t599, ptr %t605
  %t606 = getelementptr ptr, ptr %t601, i32 4
  store ptr %t600, ptr %t606
  %t607 = getelementptr ptr, ptr %t601, i32 5
  store ptr %t38, ptr %t607
  %t608 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t594, ptr %t595, ptr %t601, ptr %t608, i32 6, i32 0)
  br label %bb30
bb30:
  %t609 = load i32, ptr %t53
  %t610 = getelementptr [52 x i8], ptr @str6, i32 0, i32 0
  %t611 = alloca i32, i32 4
  %t612 = getelementptr i32, ptr %t611, i32 0
  store i32 17, ptr %t612
  %t613 = getelementptr i32, ptr %t611, i32 1
  store i32 17, ptr %t613
  %t614 = getelementptr i32, ptr %t611, i32 2
  store i32 20, ptr %t614
  %t615 = getelementptr i32, ptr %t611, i32 3
  store i32 20, ptr %t615
  %t616 = alloca ptr, i32 6
  %t617 = getelementptr ptr, ptr %t616, i32 0
  store ptr %t612, ptr %t617
  %t618 = getelementptr ptr, ptr %t616, i32 1
  store ptr %t613, ptr %t618
  %t619 = getelementptr ptr, ptr %t616, i32 2
  store ptr %t37, ptr %t619
  %t620 = getelementptr ptr, ptr %t616, i32 3
  store ptr %t614, ptr %t620
  %t621 = getelementptr ptr, ptr %t616, i32 4
  store ptr %t615, ptr %t621
  %t622 = getelementptr ptr, ptr %t616, i32 5
  store ptr %t39, ptr %t622
  %t623 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t609, ptr %t610, ptr %t616, ptr %t623, i32 6, i32 0)
  br label %bb31
bb31:
  %t624 = load i32, ptr %t55
  %t625 = getelementptr [110 x i8], ptr @str7, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t624, ptr %t625, ptr null, ptr null, i32 0, i32 0)
  br label %L41200
L41200:
  br label %bb33
bb33:
  %t626 = load i32, ptr %t53
  %t627 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t626, ptr %t627, ptr null, ptr null, i32 0, i32 0)
  br label %bb34
bb34:
  %t628 = load i32, ptr %t53
  %t629 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t628, ptr %t629, ptr null, ptr null, i32 0, i32 0)
  br label %bb35
bb35:
  %t630 = load i32, ptr %t53
  %t631 = getelementptr [58 x i8], ptr @str9, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t630, ptr %t631, ptr null, ptr null, i32 0, i32 0)
  br label %bb36
bb36:
  %t632 = load i32, ptr %t53
  %t633 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t632, ptr %t633, ptr null, ptr null, i32 0, i32 0)
  br label %bb37
bb37:
  %t634 = load i32, ptr %t53
  %t635 = load i32, ptr %t49
  %t636 = getelementptr [78 x i8], ptr @str11, i32 0, i32 0
  %t637 = alloca i32, i32 1
  %t638 = getelementptr i32, ptr %t637, i32 0
  store i32 %t635, ptr %t638
  %t639 = alloca ptr, i32 1
  %t640 = getelementptr ptr, ptr %t639, i32 0
  store ptr %t638, ptr %t640
  %t641 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t634, ptr %t636, ptr %t639, ptr %t641, i32 1, i32 0)
  br label %bb38
bb38:
  store float 9.999999747378752e-5, ptr %t57
  store double 1.0e-4, ptr %t30
  %t642 = sext i32 10 to i64
  %t643 = sext i32 10 to i64
  %t644 = mul i64 1, %t643
  %t645 = sext i32 10 to i64
  %t646 = sext i32 10 to i64
  %t647 = mul i64 1, %t646
  %t648 = sext i32 10 to i64
  %t649 = sext i32 10 to i64
  %t650 = mul i64 1, %t649
  %t651 = sext i32 10 to i64
  %t652 = sext i32 10 to i64
  %t653 = mul i64 1, %t652
  %t654 = sext i32 10 to i64
  %t655 = sext i32 10 to i64
  %t656 = mul i64 1, %t655
  %t657 = sext i32 15 to i64
  %t658 = sext i32 15 to i64
  %t659 = mul i64 1, %t658
  %t660 = sext i32 10 to i64
  %t661 = sext i32 10 to i64
  %t662 = mul i64 1, %t661
  %t663 = sext i32 10 to i64
  %t664 = sext i32 10 to i64
  %t665 = mul i64 1, %t664
  %t666 = sext i32 20 to i64
  %t667 = sext i32 20 to i64
  call void @sn913_(ptr %t0, ptr %t1, ptr %t26, ptr %t27, ptr %t32, ptr %t33, ptr %t5, ptr %t6, i64 %t666, i64 %t667)
  br label %bb41
bb41:
  %t668 = load i32, ptr %t56
  %t669 = getelementptr [7 x i8], ptr @str13, i32 0, i32 0
  %t670 = getelementptr [10 x i8], ptr @str14, i32 0, i32 0
  %t671 = getelementptr [4 x i8], ptr @str15, i32 0, i32 0
  %t672 = call i32 @col6forge_open_ex(i32 %t668, ptr %t34, i32 15, ptr %t669, i32 6, ptr %t670, i32 9, ptr null, i32 0, ptr %t671, i32 3, i32 120, i32 1)
  br label %bb42
bb42:
  store i32 1, ptr %t58
  %t673 = load i32, ptr %t56
  call void @col6forge_inquire_unit(i32 %t673, ptr null, ptr null, ptr null, ptr null, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr %t59, ptr %t60, ptr null)
  br label %bb44
bb44:
  %t674 = load i32, ptr %t59
  %t675 = icmp ne i32 %t674, 120
  br i1 %t675, label %if_then108, label %bb45
if_then108:
  br label %L33020
bb45:
  %t676 = load i32, ptr %t60
  %t677 = icmp ne i32 %t676, 1
  br i1 %t677, label %if_then109, label %bb46
if_then109:
  br label %L33020
bb46:
  %t678 = load i32, ptr %t55
  %t679 = load i32, ptr %t58
  %t680 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t681 = alloca i32, i32 1
  %t682 = getelementptr i32, ptr %t681, i32 0
  store i32 %t679, ptr %t682
  %t683 = alloca ptr, i32 1
  %t684 = getelementptr ptr, ptr %t683, i32 0
  store ptr %t682, ptr %t684
  %t685 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t678, ptr %t680, ptr %t683, ptr %t685, i32 1, i32 0)
  br label %bb47
bb47:
  %t686 = load i32, ptr %t45
  %t687 = add i32 %t686, 1
  store i32 %t687, ptr %t45
  br label %L33030
L33020:
  %t688 = alloca i8, i32 16
  %t689 = getelementptr i8, ptr %t688, i32 0
  store i8 69, ptr %t689
  %t690 = getelementptr i8, ptr %t688, i32 1
  store i8 82, ptr %t690
  %t691 = getelementptr i8, ptr %t688, i32 2
  store i8 82, ptr %t691
  %t692 = getelementptr i8, ptr %t688, i32 3
  store i8 79, ptr %t692
  %t693 = getelementptr i8, ptr %t688, i32 4
  store i8 82, ptr %t693
  %t694 = getelementptr i8, ptr %t688, i32 5
  store i8 32, ptr %t694
  %t695 = getelementptr i8, ptr %t688, i32 6
  store i8 73, ptr %t695
  %t696 = getelementptr i8, ptr %t688, i32 7
  store i8 78, ptr %t696
  %t697 = getelementptr i8, ptr %t688, i32 8
  store i8 32, ptr %t697
  %t698 = getelementptr i8, ptr %t688, i32 9
  store i8 73, ptr %t698
  %t699 = getelementptr i8, ptr %t688, i32 10
  store i8 78, ptr %t699
  %t700 = getelementptr i8, ptr %t688, i32 11
  store i8 81, ptr %t700
  %t701 = getelementptr i8, ptr %t688, i32 12
  store i8 85, ptr %t701
  %t702 = getelementptr i8, ptr %t688, i32 13
  store i8 73, ptr %t702
  %t703 = getelementptr i8, ptr %t688, i32 14
  store i8 82, ptr %t703
  %t704 = getelementptr i8, ptr %t688, i32 15
  store i8 69, ptr %t704
  %t705 = alloca i32
  store i32 0, ptr %t705
  br label %str_loop_cond110
str_loop_cond110:
  %t706 = load i32, ptr %t705
  %t707 = icmp slt i32 %t706, 31
  br i1 %t707, label %str_loop_body111, label %str_loop_end115
str_loop_body111:
  %t708 = icmp slt i32 %t706, 16
  br i1 %t708, label %str_copy112, label %str_pad113
str_copy112:
  %t709 = getelementptr i8, ptr %t688, i32 %t706
  %t710 = load i8, ptr %t709
  %t711 = getelementptr i8, ptr %t16, i32 %t706
  store i8 %t710, ptr %t711
  br label %str_loop_inc114
str_pad113:
  %t712 = getelementptr i8, ptr %t16, i32 %t706
  store i8 32, ptr %t712
  br label %str_loop_inc114
str_loop_inc114:
  %t713 = add i32 %t706, 1
  store i32 %t713, ptr %t705
  br label %str_loop_cond110
str_loop_end115:
  br label %bb50
bb50:
  %t714 = load i32, ptr %t55
  %t715 = load i32, ptr %t58
  %t716 = load i32, ptr %t58
  %t717 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t718 = alloca i32, i32 3
  %t719 = getelementptr i32, ptr %t718, i32 0
  store i32 %t716, ptr %t719
  %t720 = getelementptr i32, ptr %t718, i32 1
  store i32 31, ptr %t720
  %t721 = getelementptr i32, ptr %t718, i32 2
  store i32 31, ptr %t721
  %t722 = alloca ptr, i32 4
  %t723 = getelementptr ptr, ptr %t722, i32 0
  store ptr %t719, ptr %t723
  %t724 = getelementptr ptr, ptr %t722, i32 1
  store ptr %t720, ptr %t724
  %t725 = getelementptr ptr, ptr %t722, i32 2
  store ptr %t721, ptr %t725
  %t726 = getelementptr ptr, ptr %t722, i32 3
  store ptr %t16, ptr %t726
  %t727 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t714, ptr %t717, ptr %t722, ptr %t727, i32 4, i32 0)
  br label %L55010
L55010:
  br label %bb52
bb52:
  %t728 = load i32, ptr %t46
  %t729 = add i32 %t728, 1
  store i32 %t729, ptr %t46
  %t730 = load i32, ptr %t55
  %t731 = load i32, ptr %t59
  %t732 = load i32, ptr %t59
  %t733 = load i32, ptr %t60
  %t734 = getelementptr [50 x i8], ptr @str19, i32 0, i32 0
  %t735 = alloca i32, i32 2
  %t736 = getelementptr i32, ptr %t735, i32 0
  store i32 %t732, ptr %t736
  %t737 = getelementptr i32, ptr %t735, i32 1
  store i32 %t733, ptr %t737
  %t738 = alloca ptr, i32 2
  %t739 = getelementptr ptr, ptr %t738, i32 0
  store ptr %t736, ptr %t739
  %t740 = getelementptr ptr, ptr %t738, i32 1
  store ptr %t737, ptr %t740
  %t741 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t730, ptr %t734, ptr %t738, ptr %t741, i32 2, i32 0)
  br label %L55020
L55020:
  br label %bb55
bb55:
  %t742 = load i32, ptr %t55
  %t743 = getelementptr [55 x i8], ptr @str21, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t742, ptr %t743, ptr null, ptr null, i32 0, i32 0)
  br label %L55030
L55030:
  br label %L33030
L33030:
  store i32 2, ptr %t58
  br label %bb58
bb58:
  store i32 1, ptr %t59
  %t744 = load i32, ptr %t59
  %t745 = sext i32 %t744 to i64
  %t746 = sub i64 %t745, 1
  %t747 = mul i64 %t746, 1
  %t748 = add i64 0, %t747
  %t749 = getelementptr float, ptr %t0, i64 %t748
  %t750 = load float, ptr %t749
  store float %t750, ptr %t61
  %t751 = load i32, ptr %t59
  %t752 = add i32 %t751, 1
  %t753 = sext i32 %t752 to i64
  %t754 = sub i64 %t753, 1
  %t755 = mul i64 %t754, 1
  %t756 = add i64 0, %t755
  %t757 = getelementptr float, ptr %t0, i64 %t756
  %t758 = load float, ptr %t757
  store float %t758, ptr %t62
  %t759 = load i32, ptr %t59
  %t760 = sext i32 %t759 to i64
  %t761 = sub i64 %t760, 1
  %t762 = mul i64 %t761, 1
  %t763 = add i64 0, %t762
  %t764 = mul i64 %t763, 20
  %t765 = getelementptr i8, ptr %t5, i64 %t764
  %t766 = alloca i32
  store i32 0, ptr %t766
  br label %str_loop_cond116
str_loop_cond116:
  %t767 = load i32, ptr %t766
  %t768 = icmp slt i32 %t767, 20
  br i1 %t768, label %str_loop_body117, label %str_loop_end121
str_loop_body117:
  %t769 = icmp slt i32 %t767, 20
  br i1 %t769, label %str_copy118, label %str_pad119
str_copy118:
  %t770 = getelementptr i8, ptr %t765, i32 %t767
  %t771 = load i8, ptr %t770
  %t772 = getelementptr i8, ptr %t2, i32 %t767
  store i8 %t771, ptr %t772
  br label %str_loop_inc120
str_pad119:
  %t773 = getelementptr i8, ptr %t2, i32 %t767
  store i8 32, ptr %t773
  br label %str_loop_inc120
str_loop_inc120:
  %t774 = add i32 %t767, 1
  store i32 %t774, ptr %t766
  br label %str_loop_cond116
str_loop_end121:
  %t775 = load i32, ptr %t59
  %t776 = sext i32 %t775 to i64
  %t777 = sub i64 %t776, 1
  %t778 = mul i64 %t777, 1
  %t779 = add i64 0, %t778
  %t780 = getelementptr i32, ptr %t26, i64 %t779
  %t781 = load i32, ptr %t780
  %t782 = trunc i32 %t781 to i1
  %t783 = zext i1 %t782 to i32
  store i32 %t783, ptr %t23
  %t784 = load i32, ptr %t59
  %t785 = sext i32 %t784 to i64
  %t786 = sub i64 %t785, 1
  %t787 = mul i64 %t786, 1
  %t788 = add i64 0, %t787
  %t789 = getelementptr double, ptr %t32, i64 %t788
  %t790 = load double, ptr %t789
  store double %t790, ptr %t28
  %t791 = load i32, ptr %t56
  %t792 = call i32 @col6forge_stream_rec_guard(i32 %t791)
  %t793 = load i32, ptr %t56
  %t794 = load i32, ptr %t59
  %t795 = load float, ptr %t61
  %t796 = load float, ptr %t62
  %t797 = load double, ptr %t28
  %t798 = load i32, ptr %t23
  %t799 = trunc i32 %t798 to i1
  %t800 = fpext float %t795 to double
  %t801 = call ptr @col6forge_fmt_f(i32 10, i32 5, i32 0, double %t800)
  %t802 = fpext float %t796 to double
  %t803 = call ptr @col6forge_fmt_e(i32 14, i32 6, i32 0, i32 0, i32 0, double %t802)
  %t804 = call ptr @col6forge_fmt_d(i32 14, i32 8, i32 0, i32 0, i32 0, double %t797)
  %t805 = select i1 %t799, i32 84, i32 70
  %t806 = getelementptr [36 x i8], ptr @str22, i32 0, i32 0
  %t807 = alloca i32, i32 4
  %t808 = getelementptr i32, ptr %t807, i32 0
  store i32 %t794, ptr %t808
  %t809 = getelementptr i32, ptr %t807, i32 1
  store i32 %t805, ptr %t809
  %t810 = getelementptr i32, ptr %t807, i32 2
  store i32 20, ptr %t810
  %t811 = getelementptr i32, ptr %t807, i32 3
  store i32 20, ptr %t811
  %t812 = alloca ptr, i32 8
  %t813 = getelementptr ptr, ptr %t812, i32 0
  store ptr %t808, ptr %t813
  %t814 = getelementptr ptr, ptr %t812, i32 1
  store ptr %t801, ptr %t814
  %t815 = getelementptr ptr, ptr %t812, i32 2
  store ptr %t803, ptr %t815
  %t816 = getelementptr ptr, ptr %t812, i32 3
  store ptr %t804, ptr %t816
  %t817 = getelementptr ptr, ptr %t812, i32 4
  store ptr %t809, ptr %t817
  %t818 = getelementptr ptr, ptr %t812, i32 5
  store ptr %t810, ptr %t818
  %t819 = getelementptr ptr, ptr %t812, i32 6
  store ptr %t811, ptr %t819
  %t820 = getelementptr ptr, ptr %t812, i32 7
  store ptr %t2, ptr %t820
  %t821 = getelementptr [9 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t793, i32 1, i32 120, ptr %t806, ptr %t812, ptr %t821, i32 8)
  br label %L41204
L41204:
  br label %bb66
bb66:
  %t822 = load i32, ptr %t55
  %t823 = load i32, ptr %t58
  %t824 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t825 = alloca i32, i32 1
  %t826 = getelementptr i32, ptr %t825, i32 0
  store i32 %t823, ptr %t826
  %t827 = alloca ptr, i32 1
  %t828 = getelementptr ptr, ptr %t827, i32 0
  store ptr %t826, ptr %t828
  %t829 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t822, ptr %t824, ptr %t827, ptr %t829, i32 1, i32 0)
  br label %bb67
bb67:
  %t830 = load i32, ptr %t45
  %t831 = add i32 %t830, 1
  store i32 %t831, ptr %t45
  br label %L33050
L33040:
  %t832 = load i32, ptr %t55
  %t833 = load i32, ptr %t58
  %t834 = load i32, ptr %t58
  %t835 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t836 = alloca i32, i32 3
  %t837 = getelementptr i32, ptr %t836, i32 0
  store i32 %t834, ptr %t837
  %t838 = getelementptr i32, ptr %t836, i32 1
  store i32 31, ptr %t838
  %t839 = getelementptr i32, ptr %t836, i32 2
  store i32 31, ptr %t839
  %t840 = alloca ptr, i32 4
  %t841 = getelementptr ptr, ptr %t840, i32 0
  store ptr %t837, ptr %t841
  %t842 = getelementptr ptr, ptr %t840, i32 1
  store ptr %t838, ptr %t842
  %t843 = getelementptr ptr, ptr %t840, i32 2
  store ptr %t839, ptr %t843
  %t844 = getelementptr ptr, ptr %t840, i32 3
  store ptr %t17, ptr %t844
  %t845 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t832, ptr %t835, ptr %t840, ptr %t845, i32 4, i32 0)
  br label %bb70
bb70:
  %t846 = load i32, ptr %t46
  %t847 = add i32 %t846, 1
  store i32 %t847, ptr %t46
  br label %L33050
L33050:
  store i32 3, ptr %t58
  br label %bb72
bb72:
  %t848 = load i32, ptr %t59
  %t849 = add i32 %t848, 1
  store i32 %t849, ptr %t59
  %t850 = load i32, ptr %t59
  %t851 = sext i32 %t850 to i64
  %t852 = sub i64 %t851, 1
  %t853 = mul i64 %t852, 1
  %t854 = add i64 0, %t853
  %t855 = getelementptr float, ptr %t0, i64 %t854
  %t856 = load float, ptr %t855
  store float %t856, ptr %t61
  %t857 = load i32, ptr %t59
  %t858 = add i32 %t857, 1
  %t859 = sext i32 %t858 to i64
  %t860 = sub i64 %t859, 1
  %t861 = mul i64 %t860, 1
  %t862 = add i64 0, %t861
  %t863 = getelementptr float, ptr %t0, i64 %t862
  %t864 = load float, ptr %t863
  store float %t864, ptr %t62
  %t865 = load i32, ptr %t59
  %t866 = sext i32 %t865 to i64
  %t867 = sub i64 %t866, 1
  %t868 = mul i64 %t867, 1
  %t869 = add i64 0, %t868
  %t870 = mul i64 %t869, 20
  %t871 = getelementptr i8, ptr %t5, i64 %t870
  %t872 = alloca i32
  store i32 0, ptr %t872
  br label %str_loop_cond122
str_loop_cond122:
  %t873 = load i32, ptr %t872
  %t874 = icmp slt i32 %t873, 20
  br i1 %t874, label %str_loop_body123, label %str_loop_end127
str_loop_body123:
  %t875 = icmp slt i32 %t873, 20
  br i1 %t875, label %str_copy124, label %str_pad125
str_copy124:
  %t876 = getelementptr i8, ptr %t871, i32 %t873
  %t877 = load i8, ptr %t876
  %t878 = getelementptr i8, ptr %t2, i32 %t873
  store i8 %t877, ptr %t878
  br label %str_loop_inc126
str_pad125:
  %t879 = getelementptr i8, ptr %t2, i32 %t873
  store i8 32, ptr %t879
  br label %str_loop_inc126
str_loop_inc126:
  %t880 = add i32 %t873, 1
  store i32 %t880, ptr %t872
  br label %str_loop_cond122
str_loop_end127:
  %t881 = load i32, ptr %t59
  %t882 = sext i32 %t881 to i64
  %t883 = sub i64 %t882, 1
  %t884 = mul i64 %t883, 1
  %t885 = add i64 0, %t884
  %t886 = getelementptr i32, ptr %t26, i64 %t885
  %t887 = load i32, ptr %t886
  %t888 = trunc i32 %t887 to i1
  %t889 = zext i1 %t888 to i32
  store i32 %t889, ptr %t23
  %t890 = load i32, ptr %t59
  %t891 = sext i32 %t890 to i64
  %t892 = sub i64 %t891, 1
  %t893 = mul i64 %t892, 1
  %t894 = add i64 0, %t893
  %t895 = getelementptr double, ptr %t32, i64 %t894
  %t896 = load double, ptr %t895
  store double %t896, ptr %t28
  %t897 = load i32, ptr %t56
  %t898 = call i32 @col6forge_stream_rec_guard(i32 %t897)
  %t899 = load i32, ptr %t56
  %t900 = load float, ptr %t62
  %t901 = load double, ptr %t28
  %t902 = load i32, ptr %t59
  %t903 = load float, ptr %t61
  %t904 = load i32, ptr %t23
  %t905 = trunc i32 %t904 to i1
  %t906 = fpext float %t900 to double
  %t907 = call ptr @col6forge_fmt_e(i32 12, i32 6, i32 0, i32 0, i32 0, double %t906)
  %t908 = call ptr @col6forge_fmt_d(i32 15, i32 7, i32 0, i32 0, i32 0, double %t901)
  %t909 = fpext float %t903 to double
  %t910 = call ptr @col6forge_fmt_f(i32 11, i32 5, i32 0, double %t909)
  %t911 = select i1 %t905, i32 84, i32 70
  %t912 = getelementptr [36 x i8], ptr @str24, i32 0, i32 0
  %t913 = alloca i32, i32 4
  %t914 = getelementptr i32, ptr %t913, i32 0
  store i32 %t902, ptr %t914
  %t915 = getelementptr i32, ptr %t913, i32 1
  store i32 %t911, ptr %t915
  %t916 = getelementptr i32, ptr %t913, i32 2
  store i32 25, ptr %t916
  %t917 = getelementptr i32, ptr %t913, i32 3
  store i32 20, ptr %t917
  %t918 = alloca ptr, i32 8
  %t919 = getelementptr ptr, ptr %t918, i32 0
  store ptr %t907, ptr %t919
  %t920 = getelementptr ptr, ptr %t918, i32 1
  store ptr %t908, ptr %t920
  %t921 = getelementptr ptr, ptr %t918, i32 2
  store ptr %t914, ptr %t921
  %t922 = getelementptr ptr, ptr %t918, i32 3
  store ptr %t910, ptr %t922
  %t923 = getelementptr ptr, ptr %t918, i32 4
  store ptr %t915, ptr %t923
  %t924 = getelementptr ptr, ptr %t918, i32 5
  store ptr %t916, ptr %t924
  %t925 = getelementptr ptr, ptr %t918, i32 6
  store ptr %t917, ptr %t925
  %t926 = getelementptr ptr, ptr %t918, i32 7
  store ptr %t2, ptr %t926
  %t927 = getelementptr [9 x i8], ptr @str25, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t899, i32 2, i32 120, ptr %t912, ptr %t918, ptr %t927, i32 8)
  br label %L41205
L41205:
  br label %bb80
bb80:
  %t928 = load i32, ptr %t55
  %t929 = load i32, ptr %t58
  %t930 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t931 = alloca i32, i32 1
  %t932 = getelementptr i32, ptr %t931, i32 0
  store i32 %t929, ptr %t932
  %t933 = alloca ptr, i32 1
  %t934 = getelementptr ptr, ptr %t933, i32 0
  store ptr %t932, ptr %t934
  %t935 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t928, ptr %t930, ptr %t933, ptr %t935, i32 1, i32 0)
  br label %bb81
bb81:
  %t936 = load i32, ptr %t45
  %t937 = add i32 %t936, 1
  store i32 %t937, ptr %t45
  br label %L33070
L33060:
  %t938 = load i32, ptr %t55
  %t939 = load i32, ptr %t58
  %t940 = load i32, ptr %t58
  %t941 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t942 = alloca i32, i32 3
  %t943 = getelementptr i32, ptr %t942, i32 0
  store i32 %t940, ptr %t943
  %t944 = getelementptr i32, ptr %t942, i32 1
  store i32 31, ptr %t944
  %t945 = getelementptr i32, ptr %t942, i32 2
  store i32 31, ptr %t945
  %t946 = alloca ptr, i32 4
  %t947 = getelementptr ptr, ptr %t946, i32 0
  store ptr %t943, ptr %t947
  %t948 = getelementptr ptr, ptr %t946, i32 1
  store ptr %t944, ptr %t948
  %t949 = getelementptr ptr, ptr %t946, i32 2
  store ptr %t945, ptr %t949
  %t950 = getelementptr ptr, ptr %t946, i32 3
  store ptr %t18, ptr %t950
  %t951 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t938, ptr %t941, ptr %t946, ptr %t951, i32 4, i32 0)
  br label %bb84
bb84:
  %t952 = load i32, ptr %t46
  %t953 = add i32 %t952, 1
  store i32 %t953, ptr %t46
  br label %L33070
L33070:
  store i32 4, ptr %t58
  br label %bb86
bb86:
  %t954 = load i32, ptr %t59
  %t955 = add i32 %t954, 1
  store i32 %t955, ptr %t59
  %t956 = load i32, ptr %t59
  %t957 = sext i32 %t956 to i64
  %t958 = sub i64 %t957, 1
  %t959 = mul i64 %t958, 1
  %t960 = add i64 0, %t959
  %t961 = getelementptr float, ptr %t0, i64 %t960
  %t962 = load float, ptr %t961
  store float %t962, ptr %t61
  %t963 = load i32, ptr %t59
  %t964 = add i32 %t963, 1
  %t965 = sext i32 %t964 to i64
  %t966 = sub i64 %t965, 1
  %t967 = mul i64 %t966, 1
  %t968 = add i64 0, %t967
  %t969 = getelementptr float, ptr %t0, i64 %t968
  %t970 = load float, ptr %t969
  store float %t970, ptr %t62
  %t971 = load i32, ptr %t59
  %t972 = sext i32 %t971 to i64
  %t973 = sub i64 %t972, 1
  %t974 = mul i64 %t973, 1
  %t975 = add i64 0, %t974
  %t976 = mul i64 %t975, 20
  %t977 = getelementptr i8, ptr %t5, i64 %t976
  %t978 = alloca i32
  store i32 0, ptr %t978
  br label %str_loop_cond128
str_loop_cond128:
  %t979 = load i32, ptr %t978
  %t980 = icmp slt i32 %t979, 20
  br i1 %t980, label %str_loop_body129, label %str_loop_end133
str_loop_body129:
  %t981 = icmp slt i32 %t979, 20
  br i1 %t981, label %str_copy130, label %str_pad131
str_copy130:
  %t982 = getelementptr i8, ptr %t977, i32 %t979
  %t983 = load i8, ptr %t982
  %t984 = getelementptr i8, ptr %t2, i32 %t979
  store i8 %t983, ptr %t984
  br label %str_loop_inc132
str_pad131:
  %t985 = getelementptr i8, ptr %t2, i32 %t979
  store i8 32, ptr %t985
  br label %str_loop_inc132
str_loop_inc132:
  %t986 = add i32 %t979, 1
  store i32 %t986, ptr %t978
  br label %str_loop_cond128
str_loop_end133:
  %t987 = load i32, ptr %t59
  %t988 = sext i32 %t987 to i64
  %t989 = sub i64 %t988, 1
  %t990 = mul i64 %t989, 1
  %t991 = add i64 0, %t990
  %t992 = getelementptr i32, ptr %t26, i64 %t991
  %t993 = load i32, ptr %t992
  %t994 = trunc i32 %t993 to i1
  %t995 = zext i1 %t994 to i32
  store i32 %t995, ptr %t23
  %t996 = load i32, ptr %t59
  %t997 = sext i32 %t996 to i64
  %t998 = sub i64 %t997, 1
  %t999 = mul i64 %t998, 1
  %t1000 = add i64 0, %t999
  %t1001 = getelementptr double, ptr %t32, i64 %t1000
  %t1002 = load double, ptr %t1001
  store double %t1002, ptr %t28
  %t1003 = load i32, ptr %t56
  %t1004 = call i32 @col6forge_stream_rec_guard(i32 %t1003)
  %t1005 = load i32, ptr %t56
  %t1006 = load i32, ptr %t59
  %t1007 = load float, ptr %t62
  %t1008 = load float, ptr %t61
  %t1009 = load double, ptr %t28
  %t1010 = load i32, ptr %t23
  %t1011 = trunc i32 %t1010 to i1
  %t1012 = fpext float %t1007 to double
  %t1013 = call ptr @col6forge_fmt_f(i32 10, i32 5, i32 0, double %t1012)
  %t1014 = fpext float %t1008 to double
  %t1015 = call ptr @col6forge_fmt_e(i32 14, i32 6, i32 0, i32 0, i32 0, double %t1014)
  %t1016 = call ptr @col6forge_fmt_d(i32 14, i32 8, i32 0, i32 0, i32 0, double %t1009)
  %t1017 = select i1 %t1011, i32 84, i32 70
  %t1018 = getelementptr [36 x i8], ptr @str26, i32 0, i32 0
  %t1019 = alloca i32, i32 4
  %t1020 = getelementptr i32, ptr %t1019, i32 0
  store i32 %t1006, ptr %t1020
  %t1021 = getelementptr i32, ptr %t1019, i32 1
  store i32 %t1017, ptr %t1021
  %t1022 = getelementptr i32, ptr %t1019, i32 2
  store i32 20, ptr %t1022
  %t1023 = getelementptr i32, ptr %t1019, i32 3
  store i32 20, ptr %t1023
  %t1024 = alloca ptr, i32 8
  %t1025 = getelementptr ptr, ptr %t1024, i32 0
  store ptr %t1020, ptr %t1025
  %t1026 = getelementptr ptr, ptr %t1024, i32 1
  store ptr %t1013, ptr %t1026
  %t1027 = getelementptr ptr, ptr %t1024, i32 2
  store ptr %t1015, ptr %t1027
  %t1028 = getelementptr ptr, ptr %t1024, i32 3
  store ptr %t1016, ptr %t1028
  %t1029 = getelementptr ptr, ptr %t1024, i32 4
  store ptr %t1021, ptr %t1029
  %t1030 = getelementptr ptr, ptr %t1024, i32 5
  store ptr %t1022, ptr %t1030
  %t1031 = getelementptr ptr, ptr %t1024, i32 6
  store ptr %t1023, ptr %t1031
  %t1032 = getelementptr ptr, ptr %t1024, i32 7
  store ptr %t2, ptr %t1032
  %t1033 = getelementptr [9 x i8], ptr @str23, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t1005, i32 3, i32 120, ptr %t1018, ptr %t1024, ptr %t1033, i32 8)
  br label %L41206
L41206:
  br label %bb94
bb94:
  %t1034 = load i32, ptr %t55
  %t1035 = load i32, ptr %t58
  %t1036 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t1037 = alloca i32, i32 1
  %t1038 = getelementptr i32, ptr %t1037, i32 0
  store i32 %t1035, ptr %t1038
  %t1039 = alloca ptr, i32 1
  %t1040 = getelementptr ptr, ptr %t1039, i32 0
  store ptr %t1038, ptr %t1040
  %t1041 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1034, ptr %t1036, ptr %t1039, ptr %t1041, i32 1, i32 0)
  br label %bb95
bb95:
  %t1042 = load i32, ptr %t45
  %t1043 = add i32 %t1042, 1
  store i32 %t1043, ptr %t45
  br label %L33090
L33080:
  %t1044 = load i32, ptr %t55
  %t1045 = load i32, ptr %t58
  %t1046 = load i32, ptr %t58
  %t1047 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1048 = alloca i32, i32 3
  %t1049 = getelementptr i32, ptr %t1048, i32 0
  store i32 %t1046, ptr %t1049
  %t1050 = getelementptr i32, ptr %t1048, i32 1
  store i32 31, ptr %t1050
  %t1051 = getelementptr i32, ptr %t1048, i32 2
  store i32 31, ptr %t1051
  %t1052 = alloca ptr, i32 4
  %t1053 = getelementptr ptr, ptr %t1052, i32 0
  store ptr %t1049, ptr %t1053
  %t1054 = getelementptr ptr, ptr %t1052, i32 1
  store ptr %t1050, ptr %t1054
  %t1055 = getelementptr ptr, ptr %t1052, i32 2
  store ptr %t1051, ptr %t1055
  %t1056 = getelementptr ptr, ptr %t1052, i32 3
  store ptr %t19, ptr %t1056
  %t1057 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1044, ptr %t1047, ptr %t1052, ptr %t1057, i32 4, i32 0)
  br label %bb98
bb98:
  %t1058 = load i32, ptr %t46
  %t1059 = add i32 %t1058, 1
  store i32 %t1059, ptr %t46
  br label %L33090
L33090:
  store i32 5, ptr %t58
  br label %bb100
bb100:
  %t1060 = load i32, ptr %t59
  %t1061 = add i32 %t1060, 1
  store i32 %t1061, ptr %t59
  %t1062 = load i32, ptr %t59
  %t1063 = sext i32 %t1062 to i64
  %t1064 = sub i64 %t1063, 1
  %t1065 = mul i64 %t1064, 1
  %t1066 = add i64 0, %t1065
  %t1067 = getelementptr float, ptr %t0, i64 %t1066
  %t1068 = load float, ptr %t1067
  store float %t1068, ptr %t61
  %t1069 = load i32, ptr %t59
  %t1070 = add i32 %t1069, 1
  %t1071 = sext i32 %t1070 to i64
  %t1072 = sub i64 %t1071, 1
  %t1073 = mul i64 %t1072, 1
  %t1074 = add i64 0, %t1073
  %t1075 = getelementptr float, ptr %t0, i64 %t1074
  %t1076 = load float, ptr %t1075
  store float %t1076, ptr %t62
  %t1077 = load i32, ptr %t59
  %t1078 = sext i32 %t1077 to i64
  %t1079 = sub i64 %t1078, 1
  %t1080 = mul i64 %t1079, 1
  %t1081 = add i64 0, %t1080
  %t1082 = mul i64 %t1081, 20
  %t1083 = getelementptr i8, ptr %t5, i64 %t1082
  %t1084 = alloca i32
  store i32 0, ptr %t1084
  br label %str_loop_cond134
str_loop_cond134:
  %t1085 = load i32, ptr %t1084
  %t1086 = icmp slt i32 %t1085, 20
  br i1 %t1086, label %str_loop_body135, label %str_loop_end139
str_loop_body135:
  %t1087 = icmp slt i32 %t1085, 20
  br i1 %t1087, label %str_copy136, label %str_pad137
str_copy136:
  %t1088 = getelementptr i8, ptr %t1083, i32 %t1085
  %t1089 = load i8, ptr %t1088
  %t1090 = getelementptr i8, ptr %t2, i32 %t1085
  store i8 %t1089, ptr %t1090
  br label %str_loop_inc138
str_pad137:
  %t1091 = getelementptr i8, ptr %t2, i32 %t1085
  store i8 32, ptr %t1091
  br label %str_loop_inc138
str_loop_inc138:
  %t1092 = add i32 %t1085, 1
  store i32 %t1092, ptr %t1084
  br label %str_loop_cond134
str_loop_end139:
  %t1093 = load i32, ptr %t59
  %t1094 = sext i32 %t1093 to i64
  %t1095 = sub i64 %t1094, 1
  %t1096 = mul i64 %t1095, 1
  %t1097 = add i64 0, %t1096
  %t1098 = getelementptr i32, ptr %t26, i64 %t1097
  %t1099 = load i32, ptr %t1098
  %t1100 = trunc i32 %t1099 to i1
  %t1101 = zext i1 %t1100 to i32
  store i32 %t1101, ptr %t23
  %t1102 = load i32, ptr %t59
  %t1103 = sext i32 %t1102 to i64
  %t1104 = sub i64 %t1103, 1
  %t1105 = mul i64 %t1104, 1
  %t1106 = add i64 0, %t1105
  %t1107 = getelementptr double, ptr %t32, i64 %t1106
  %t1108 = load double, ptr %t1107
  store double %t1108, ptr %t28
  %t1109 = load i32, ptr %t56
  %t1110 = call i32 @col6forge_stream_rec_guard(i32 %t1109)
  %t1111 = load i32, ptr %t56
  %t1112 = load i32, ptr %t59
  %t1113 = load float, ptr %t61
  %t1114 = load double, ptr %t28
  %t1115 = load i32, ptr %t23
  %t1116 = trunc i32 %t1115 to i1
  %t1117 = load float, ptr %t62
  %t1118 = load float, ptr %t62
  %t1119 = load double, ptr %t28
  %t1120 = load i32, ptr %t23
  %t1121 = trunc i32 %t1120 to i1
  %t1122 = load i32, ptr %t59
  %t1123 = load float, ptr %t61
  %t1124 = fpext float %t1113 to double
  %t1125 = call ptr @col6forge_fmt_f(i32 10, i32 5, i32 0, double %t1124)
  %t1126 = call ptr @col6forge_fmt_d(i32 14, i32 8, i32 0, i32 0, i32 0, double %t1114)
  %t1127 = select i1 %t1116, i32 84, i32 70
  %t1128 = fpext float %t1117 to double
  %t1129 = call ptr @col6forge_fmt_e(i32 14, i32 6, i32 0, i32 0, i32 0, double %t1128)
  %t1130 = fpext float %t1118 to double
  %t1131 = call ptr @col6forge_fmt_e(i32 12, i32 6, i32 0, i32 0, i32 0, double %t1130)
  %t1132 = call ptr @col6forge_fmt_d(i32 15, i32 7, i32 0, i32 0, i32 0, double %t1119)
  %t1133 = select i1 %t1121, i32 84, i32 70
  %t1134 = fpext float %t1123 to double
  %t1135 = call ptr @col6forge_fmt_f(i32 11, i32 5, i32 0, double %t1134)
  %t1136 = getelementptr [66 x i8], ptr @str27, i32 0, i32 0
  %t1137 = alloca i32, i32 8
  %t1138 = getelementptr i32, ptr %t1137, i32 0
  store i32 %t1112, ptr %t1138
  %t1139 = getelementptr i32, ptr %t1137, i32 1
  store i32 %t1127, ptr %t1139
  %t1140 = getelementptr i32, ptr %t1137, i32 2
  store i32 20, ptr %t1140
  %t1141 = getelementptr i32, ptr %t1137, i32 3
  store i32 20, ptr %t1141
  %t1142 = getelementptr i32, ptr %t1137, i32 4
  store i32 %t1133, ptr %t1142
  %t1143 = getelementptr i32, ptr %t1137, i32 5
  store i32 %t1122, ptr %t1143
  %t1144 = getelementptr i32, ptr %t1137, i32 6
  store i32 25, ptr %t1144
  %t1145 = getelementptr i32, ptr %t1137, i32 7
  store i32 20, ptr %t1145
  %t1146 = alloca ptr, i32 16
  %t1147 = getelementptr ptr, ptr %t1146, i32 0
  store ptr %t1138, ptr %t1147
  %t1148 = getelementptr ptr, ptr %t1146, i32 1
  store ptr %t1125, ptr %t1148
  %t1149 = getelementptr ptr, ptr %t1146, i32 2
  store ptr %t1126, ptr %t1149
  %t1150 = getelementptr ptr, ptr %t1146, i32 3
  store ptr %t1139, ptr %t1150
  %t1151 = getelementptr ptr, ptr %t1146, i32 4
  store ptr %t1140, ptr %t1151
  %t1152 = getelementptr ptr, ptr %t1146, i32 5
  store ptr %t1141, ptr %t1152
  %t1153 = getelementptr ptr, ptr %t1146, i32 6
  store ptr %t2, ptr %t1153
  %t1154 = getelementptr ptr, ptr %t1146, i32 7
  store ptr %t1129, ptr %t1154
  %t1155 = getelementptr ptr, ptr %t1146, i32 8
  store ptr %t1131, ptr %t1155
  %t1156 = getelementptr ptr, ptr %t1146, i32 9
  store ptr %t1132, ptr %t1156
  %t1157 = getelementptr ptr, ptr %t1146, i32 10
  store ptr %t1142, ptr %t1157
  %t1158 = getelementptr ptr, ptr %t1146, i32 11
  store ptr %t1143, ptr %t1158
  %t1159 = getelementptr ptr, ptr %t1146, i32 12
  store ptr %t1135, ptr %t1159
  %t1160 = getelementptr ptr, ptr %t1146, i32 13
  store ptr %t1144, ptr %t1160
  %t1161 = getelementptr ptr, ptr %t1146, i32 14
  store ptr %t1145, ptr %t1161
  %t1162 = getelementptr ptr, ptr %t1146, i32 15
  store ptr %t2, ptr %t1162
  %t1163 = getelementptr [17 x i8], ptr @str28, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t1111, i32 4, i32 120, ptr %t1136, ptr %t1146, ptr %t1163, i32 16)
  br label %L41207
L41207:
  br label %bb108
bb108:
  %t1164 = load i32, ptr %t55
  %t1165 = load i32, ptr %t58
  %t1166 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t1167 = alloca i32, i32 1
  %t1168 = getelementptr i32, ptr %t1167, i32 0
  store i32 %t1165, ptr %t1168
  %t1169 = alloca ptr, i32 1
  %t1170 = getelementptr ptr, ptr %t1169, i32 0
  store ptr %t1168, ptr %t1170
  %t1171 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1164, ptr %t1166, ptr %t1169, ptr %t1171, i32 1, i32 0)
  br label %bb109
bb109:
  %t1172 = load i32, ptr %t45
  %t1173 = add i32 %t1172, 1
  store i32 %t1173, ptr %t45
  br label %L33290
L33100:
  %t1174 = load i32, ptr %t55
  %t1175 = load i32, ptr %t58
  %t1176 = load i32, ptr %t58
  %t1177 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1178 = alloca i32, i32 3
  %t1179 = getelementptr i32, ptr %t1178, i32 0
  store i32 %t1176, ptr %t1179
  %t1180 = getelementptr i32, ptr %t1178, i32 1
  store i32 31, ptr %t1180
  %t1181 = getelementptr i32, ptr %t1178, i32 2
  store i32 31, ptr %t1181
  %t1182 = alloca ptr, i32 4
  %t1183 = getelementptr ptr, ptr %t1182, i32 0
  store ptr %t1179, ptr %t1183
  %t1184 = getelementptr ptr, ptr %t1182, i32 1
  store ptr %t1180, ptr %t1184
  %t1185 = getelementptr ptr, ptr %t1182, i32 2
  store ptr %t1181, ptr %t1185
  %t1186 = getelementptr ptr, ptr %t1182, i32 3
  store ptr %t22, ptr %t1186
  %t1187 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1174, ptr %t1177, ptr %t1182, ptr %t1187, i32 4, i32 0)
  br label %bb112
bb112:
  %t1188 = load i32, ptr %t46
  %t1189 = add i32 %t1188, 1
  store i32 %t1189, ptr %t46
  br label %L33290
L33290:
  store i32 6, ptr %t58
  br label %bb114
bb114:
  %t1190 = load i32, ptr %t56
  call void @col6forge_inquire_unit(i32 %t1190, ptr null, ptr null, ptr null, ptr null, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr null, i32 0, ptr %t59, ptr %t60, ptr null)
  br label %bb115
bb115:
  %t1191 = load i32, ptr %t59
  %t1192 = icmp ne i32 %t1191, 120
  br i1 %t1192, label %if_then140, label %bb116
if_then140:
  br label %L33300
bb116:
  %t1193 = load i32, ptr %t60
  %t1194 = icmp ne i32 %t1193, 6
  br i1 %t1194, label %if_then141, label %bb117
if_then141:
  br label %L33300
bb117:
  %t1195 = load i32, ptr %t55
  %t1196 = load i32, ptr %t58
  %t1197 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t1198 = alloca i32, i32 1
  %t1199 = getelementptr i32, ptr %t1198, i32 0
  store i32 %t1196, ptr %t1199
  %t1200 = alloca ptr, i32 1
  %t1201 = getelementptr ptr, ptr %t1200, i32 0
  store ptr %t1199, ptr %t1201
  %t1202 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1195, ptr %t1197, ptr %t1200, ptr %t1202, i32 1, i32 0)
  br label %bb118
bb118:
  %t1203 = load i32, ptr %t45
  %t1204 = add i32 %t1203, 1
  store i32 %t1204, ptr %t45
  br label %L33110
L33300:
  %t1205 = alloca i8, i32 16
  %t1206 = getelementptr i8, ptr %t1205, i32 0
  store i8 69, ptr %t1206
  %t1207 = getelementptr i8, ptr %t1205, i32 1
  store i8 82, ptr %t1207
  %t1208 = getelementptr i8, ptr %t1205, i32 2
  store i8 82, ptr %t1208
  %t1209 = getelementptr i8, ptr %t1205, i32 3
  store i8 79, ptr %t1209
  %t1210 = getelementptr i8, ptr %t1205, i32 4
  store i8 82, ptr %t1210
  %t1211 = getelementptr i8, ptr %t1205, i32 5
  store i8 32, ptr %t1211
  %t1212 = getelementptr i8, ptr %t1205, i32 6
  store i8 73, ptr %t1212
  %t1213 = getelementptr i8, ptr %t1205, i32 7
  store i8 78, ptr %t1213
  %t1214 = getelementptr i8, ptr %t1205, i32 8
  store i8 32, ptr %t1214
  %t1215 = getelementptr i8, ptr %t1205, i32 9
  store i8 73, ptr %t1215
  %t1216 = getelementptr i8, ptr %t1205, i32 10
  store i8 78, ptr %t1216
  %t1217 = getelementptr i8, ptr %t1205, i32 11
  store i8 81, ptr %t1217
  %t1218 = getelementptr i8, ptr %t1205, i32 12
  store i8 85, ptr %t1218
  %t1219 = getelementptr i8, ptr %t1205, i32 13
  store i8 73, ptr %t1219
  %t1220 = getelementptr i8, ptr %t1205, i32 14
  store i8 82, ptr %t1220
  %t1221 = getelementptr i8, ptr %t1205, i32 15
  store i8 69, ptr %t1221
  %t1222 = alloca i32
  store i32 0, ptr %t1222
  br label %str_loop_cond142
str_loop_cond142:
  %t1223 = load i32, ptr %t1222
  %t1224 = icmp slt i32 %t1223, 31
  br i1 %t1224, label %str_loop_body143, label %str_loop_end147
str_loop_body143:
  %t1225 = icmp slt i32 %t1223, 16
  br i1 %t1225, label %str_copy144, label %str_pad145
str_copy144:
  %t1226 = getelementptr i8, ptr %t1205, i32 %t1223
  %t1227 = load i8, ptr %t1226
  %t1228 = getelementptr i8, ptr %t16, i32 %t1223
  store i8 %t1227, ptr %t1228
  br label %str_loop_inc146
str_pad145:
  %t1229 = getelementptr i8, ptr %t16, i32 %t1223
  store i8 32, ptr %t1229
  br label %str_loop_inc146
str_loop_inc146:
  %t1230 = add i32 %t1223, 1
  store i32 %t1230, ptr %t1222
  br label %str_loop_cond142
str_loop_end147:
  br label %bb121
bb121:
  %t1231 = load i32, ptr %t55
  %t1232 = load i32, ptr %t58
  %t1233 = load i32, ptr %t58
  %t1234 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1235 = alloca i32, i32 3
  %t1236 = getelementptr i32, ptr %t1235, i32 0
  store i32 %t1233, ptr %t1236
  %t1237 = getelementptr i32, ptr %t1235, i32 1
  store i32 31, ptr %t1237
  %t1238 = getelementptr i32, ptr %t1235, i32 2
  store i32 31, ptr %t1238
  %t1239 = alloca ptr, i32 4
  %t1240 = getelementptr ptr, ptr %t1239, i32 0
  store ptr %t1236, ptr %t1240
  %t1241 = getelementptr ptr, ptr %t1239, i32 1
  store ptr %t1237, ptr %t1241
  %t1242 = getelementptr ptr, ptr %t1239, i32 2
  store ptr %t1238, ptr %t1242
  %t1243 = getelementptr ptr, ptr %t1239, i32 3
  store ptr %t16, ptr %t1243
  %t1244 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1231, ptr %t1234, ptr %t1239, ptr %t1244, i32 4, i32 0)
  br label %bb122
bb122:
  %t1245 = load i32, ptr %t46
  %t1246 = add i32 %t1245, 1
  store i32 %t1246, ptr %t46
  %t1247 = load i32, ptr %t55
  %t1248 = load i32, ptr %t59
  %t1249 = load i32, ptr %t59
  %t1250 = load i32, ptr %t60
  %t1251 = getelementptr [50 x i8], ptr @str19, i32 0, i32 0
  %t1252 = alloca i32, i32 2
  %t1253 = getelementptr i32, ptr %t1252, i32 0
  store i32 %t1249, ptr %t1253
  %t1254 = getelementptr i32, ptr %t1252, i32 1
  store i32 %t1250, ptr %t1254
  %t1255 = alloca ptr, i32 2
  %t1256 = getelementptr ptr, ptr %t1255, i32 0
  store ptr %t1253, ptr %t1256
  %t1257 = getelementptr ptr, ptr %t1255, i32 1
  store ptr %t1254, ptr %t1257
  %t1258 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1247, ptr %t1251, ptr %t1255, ptr %t1258, i32 2, i32 0)
  br label %bb124
bb124:
  %t1259 = load i32, ptr %t55
  %t1260 = getelementptr [55 x i8], ptr @str29, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1259, ptr %t1260, ptr null, ptr null, i32 0, i32 0)
  br label %L55040
L55040:
  br label %L33110
L33110:
  store i32 7, ptr %t58
  br label %bb127
bb127:
  store i32 1, ptr %t59
  %t1261 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1261, i32 270, i32 7)
  %t1262 = load i32, ptr %t56
  %t1263 = load i32, ptr %t59
  %t1264 = getelementptr [35 x i8], ptr @str31, i32 0, i32 0
  %t1265 = alloca ptr, i32 7
  %t1266 = getelementptr ptr, ptr %t1265, i32 0
  store ptr %t60, ptr %t1266
  %t1267 = getelementptr ptr, ptr %t1265, i32 1
  store ptr %t61, ptr %t1267
  %t1268 = getelementptr ptr, ptr %t1265, i32 2
  store ptr %t62, ptr %t1268
  %t1269 = getelementptr ptr, ptr %t1265, i32 3
  store ptr %t28, ptr %t1269
  %t1270 = getelementptr ptr, ptr %t1265, i32 4
  store ptr %t23, ptr %t1270
  %t1271 = getelementptr ptr, ptr %t1265, i32 5
  store ptr %t2, ptr %t1271
  %t1272 = getelementptr ptr, ptr %t1265, i32 6
  store ptr %t7, ptr %t1272
  %t1273 = getelementptr [8 x i8], ptr @str32, i32 0, i32 0
  %t1274 = call i32 @col6forge_read_direct_internal_core(i32 %t1262, i32 %t1263, i32 120, ptr %t1264, ptr %t1265, ptr %t1273, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t1275 = icmp sgt i32 0, 0
  br i1 %t1275, label %L33120, label %iochk148
iochk148:
  br label %L41210
L41210:
  br label %bb130
bb130:
  store i32 1, ptr %t63
  br label %L33220
L33120:
  %t1276 = load i32, ptr %t55
  %t1277 = load i32, ptr %t58
  %t1278 = load i32, ptr %t58
  %t1279 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1280 = alloca i32, i32 3
  %t1281 = getelementptr i32, ptr %t1280, i32 0
  store i32 %t1278, ptr %t1281
  %t1282 = getelementptr i32, ptr %t1280, i32 1
  store i32 31, ptr %t1282
  %t1283 = getelementptr i32, ptr %t1280, i32 2
  store i32 31, ptr %t1283
  %t1284 = alloca ptr, i32 4
  %t1285 = getelementptr ptr, ptr %t1284, i32 0
  store ptr %t1281, ptr %t1285
  %t1286 = getelementptr ptr, ptr %t1284, i32 1
  store ptr %t1282, ptr %t1286
  %t1287 = getelementptr ptr, ptr %t1284, i32 2
  store ptr %t1283, ptr %t1287
  %t1288 = getelementptr ptr, ptr %t1284, i32 3
  store ptr %t17, ptr %t1288
  %t1289 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1276, ptr %t1279, ptr %t1284, ptr %t1289, i32 4, i32 0)
  br label %bb133
bb133:
  %t1290 = load i32, ptr %t46
  %t1291 = add i32 %t1290, 1
  store i32 %t1291, ptr %t46
  br label %L33130
L33130:
  store i32 8, ptr %t58
  br label %bb135
bb135:
  store i32 2, ptr %t59
  %t1292 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1292, i32 283, i32 7)
  %t1293 = load i32, ptr %t56
  %t1294 = load i32, ptr %t59
  %t1295 = call ptr @malloc(i64 25)
  %t1296 = getelementptr [34 x i8], ptr @str33, i32 0, i32 0
  %t1297 = alloca ptr, i32 7
  %t1298 = getelementptr ptr, ptr %t1297, i32 0
  store ptr %t62, ptr %t1298
  %t1299 = getelementptr ptr, ptr %t1297, i32 1
  store ptr %t28, ptr %t1299
  %t1300 = getelementptr ptr, ptr %t1297, i32 2
  store ptr %t60, ptr %t1300
  %t1301 = getelementptr ptr, ptr %t1297, i32 3
  store ptr %t61, ptr %t1301
  %t1302 = getelementptr ptr, ptr %t1297, i32 4
  store ptr %t23, ptr %t1302
  %t1303 = getelementptr ptr, ptr %t1297, i32 5
  store ptr %t1295, ptr %t1303
  %t1304 = getelementptr ptr, ptr %t1297, i32 6
  store ptr %t10, ptr %t1304
  %t1305 = getelementptr [8 x i8], ptr @str34, i32 0, i32 0
  %t1306 = call i32 @col6forge_read_direct_internal_core(i32 %t1293, i32 %t1294, i32 120, ptr %t1296, ptr %t1297, ptr %t1305, i32 7, i32 0)
  %t1307 = getelementptr i8, ptr %t1295, i32 5
  call void @llvm.memcpy.p0.p0.i32(ptr %t2, ptr %t1307, i32 20, i1 false)
  call void @free(ptr %t1295)
  call void @col6forge_clear_runtime_source_context()
  %t1308 = icmp sgt i32 0, 0
  br i1 %t1308, label %L33140, label %iochk149
iochk149:
  br label %L41238
L41238:
  br label %bb138
bb138:
  store i32 2, ptr %t63
  br label %L33230
L33140:
  %t1309 = load i32, ptr %t55
  %t1310 = load i32, ptr %t58
  %t1311 = load i32, ptr %t58
  %t1312 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1313 = alloca i32, i32 3
  %t1314 = getelementptr i32, ptr %t1313, i32 0
  store i32 %t1311, ptr %t1314
  %t1315 = getelementptr i32, ptr %t1313, i32 1
  store i32 31, ptr %t1315
  %t1316 = getelementptr i32, ptr %t1313, i32 2
  store i32 31, ptr %t1316
  %t1317 = alloca ptr, i32 4
  %t1318 = getelementptr ptr, ptr %t1317, i32 0
  store ptr %t1314, ptr %t1318
  %t1319 = getelementptr ptr, ptr %t1317, i32 1
  store ptr %t1315, ptr %t1319
  %t1320 = getelementptr ptr, ptr %t1317, i32 2
  store ptr %t1316, ptr %t1320
  %t1321 = getelementptr ptr, ptr %t1317, i32 3
  store ptr %t18, ptr %t1321
  %t1322 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1309, ptr %t1312, ptr %t1317, ptr %t1322, i32 4, i32 0)
  br label %bb141
bb141:
  %t1323 = load i32, ptr %t46
  %t1324 = add i32 %t1323, 1
  store i32 %t1324, ptr %t46
  br label %L33150
L33150:
  store i32 9, ptr %t58
  br label %bb143
bb143:
  store i32 3, ptr %t59
  %t1325 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1325, i32 296, i32 7)
  %t1326 = load i32, ptr %t56
  %t1327 = load i32, ptr %t59
  %t1328 = getelementptr [35 x i8], ptr @str31, i32 0, i32 0
  %t1329 = alloca ptr, i32 7
  %t1330 = getelementptr ptr, ptr %t1329, i32 0
  store ptr %t64, ptr %t1330
  %t1331 = getelementptr ptr, ptr %t1329, i32 1
  store ptr %t65, ptr %t1331
  %t1332 = getelementptr ptr, ptr %t1329, i32 2
  store ptr %t66, ptr %t1332
  %t1333 = getelementptr ptr, ptr %t1329, i32 3
  store ptr %t29, ptr %t1333
  %t1334 = getelementptr ptr, ptr %t1329, i32 4
  store ptr %t24, ptr %t1334
  %t1335 = getelementptr ptr, ptr %t1329, i32 5
  store ptr %t3, ptr %t1335
  %t1336 = getelementptr ptr, ptr %t1329, i32 6
  store ptr %t8, ptr %t1336
  %t1337 = getelementptr [8 x i8], ptr @str32, i32 0, i32 0
  %t1338 = call i32 @col6forge_read_direct_internal_core(i32 %t1326, i32 %t1327, i32 120, ptr %t1328, ptr %t1329, ptr %t1337, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t1339 = icmp sgt i32 0, 0
  br i1 %t1339, label %L33160, label %iochk150
iochk150:
  br label %bb145
bb145:
  store i32 3, ptr %t63
  br label %L33240
L33160:
  %t1340 = load i32, ptr %t55
  %t1341 = load i32, ptr %t58
  %t1342 = load i32, ptr %t58
  %t1343 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1344 = alloca i32, i32 3
  %t1345 = getelementptr i32, ptr %t1344, i32 0
  store i32 %t1342, ptr %t1345
  %t1346 = getelementptr i32, ptr %t1344, i32 1
  store i32 31, ptr %t1346
  %t1347 = getelementptr i32, ptr %t1344, i32 2
  store i32 31, ptr %t1347
  %t1348 = alloca ptr, i32 4
  %t1349 = getelementptr ptr, ptr %t1348, i32 0
  store ptr %t1345, ptr %t1349
  %t1350 = getelementptr ptr, ptr %t1348, i32 1
  store ptr %t1346, ptr %t1350
  %t1351 = getelementptr ptr, ptr %t1348, i32 2
  store ptr %t1347, ptr %t1351
  %t1352 = getelementptr ptr, ptr %t1348, i32 3
  store ptr %t19, ptr %t1352
  %t1353 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1340, ptr %t1343, ptr %t1348, ptr %t1353, i32 4, i32 0)
  br label %bb148
bb148:
  %t1354 = load i32, ptr %t46
  %t1355 = add i32 %t1354, 1
  store i32 %t1355, ptr %t46
  br label %L33170
L33170:
  store i32 10, ptr %t58
  br label %bb150
bb150:
  store i32 4, ptr %t59
  %t1356 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1356, i32 308, i32 7)
  %t1357 = load i32, ptr %t56
  %t1358 = load i32, ptr %t59
  %t1359 = getelementptr [35 x i8], ptr @str35, i32 0, i32 0
  %t1360 = alloca ptr, i32 7
  %t1361 = getelementptr ptr, ptr %t1360, i32 0
  store ptr %t67, ptr %t1361
  %t1362 = getelementptr ptr, ptr %t1360, i32 1
  store ptr %t68, ptr %t1362
  %t1363 = getelementptr ptr, ptr %t1360, i32 2
  store ptr %t31, ptr %t1363
  %t1364 = getelementptr ptr, ptr %t1360, i32 3
  store ptr %t25, ptr %t1364
  %t1365 = getelementptr ptr, ptr %t1360, i32 4
  store ptr %t4, ptr %t1365
  %t1366 = getelementptr ptr, ptr %t1360, i32 5
  store ptr %t69, ptr %t1366
  %t1367 = getelementptr ptr, ptr %t1360, i32 6
  store ptr %t9, ptr %t1367
  %t1368 = getelementptr [8 x i8], ptr @str36, i32 0, i32 0
  %t1369 = call i32 @col6forge_read_direct_internal_core(i32 %t1357, i32 %t1358, i32 120, ptr %t1359, ptr %t1360, ptr %t1368, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t1370 = icmp sgt i32 0, 0
  br i1 %t1370, label %L33180, label %iochk151
iochk151:
  br label %L41241
L41241:
  br label %bb153
bb153:
  store i32 4, ptr %t63
  br label %L33250
L33180:
  %t1371 = load i32, ptr %t55
  %t1372 = load i32, ptr %t58
  %t1373 = load i32, ptr %t58
  %t1374 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1375 = alloca i32, i32 3
  %t1376 = getelementptr i32, ptr %t1375, i32 0
  store i32 %t1373, ptr %t1376
  %t1377 = getelementptr i32, ptr %t1375, i32 1
  store i32 31, ptr %t1377
  %t1378 = getelementptr i32, ptr %t1375, i32 2
  store i32 31, ptr %t1378
  %t1379 = alloca ptr, i32 4
  %t1380 = getelementptr ptr, ptr %t1379, i32 0
  store ptr %t1376, ptr %t1380
  %t1381 = getelementptr ptr, ptr %t1379, i32 1
  store ptr %t1377, ptr %t1381
  %t1382 = getelementptr ptr, ptr %t1379, i32 2
  store ptr %t1378, ptr %t1382
  %t1383 = getelementptr ptr, ptr %t1379, i32 3
  store ptr %t20, ptr %t1383
  %t1384 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1371, ptr %t1374, ptr %t1379, ptr %t1384, i32 4, i32 0)
  br label %bb156
bb156:
  %t1385 = load i32, ptr %t46
  %t1386 = add i32 %t1385, 1
  store i32 %t1386, ptr %t46
  br label %L33190
L33190:
  store i32 11, ptr %t58
  br label %bb158
bb158:
  store i32 5, ptr %t59
  store i32 4, ptr %t70
  %t1387 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1387, i32 322, i32 7)
  %t1388 = load i32, ptr %t56
  %t1389 = load i32, ptr %t59
  %t1390 = call ptr @malloc(i64 25)
  %t1391 = getelementptr [34 x i8], ptr @str37, i32 0, i32 0
  %t1392 = alloca ptr, i32 7
  %t1393 = getelementptr ptr, ptr %t1392, i32 0
  store ptr %t62, ptr %t1393
  %t1394 = getelementptr ptr, ptr %t1392, i32 1
  store ptr %t28, ptr %t1394
  %t1395 = getelementptr ptr, ptr %t1392, i32 2
  store ptr %t23, ptr %t1395
  %t1396 = getelementptr ptr, ptr %t1392, i32 3
  store ptr %t60, ptr %t1396
  %t1397 = getelementptr ptr, ptr %t1392, i32 4
  store ptr %t61, ptr %t1397
  %t1398 = getelementptr ptr, ptr %t1392, i32 5
  store ptr %t1390, ptr %t1398
  %t1399 = getelementptr ptr, ptr %t1392, i32 6
  store ptr %t10, ptr %t1399
  %t1400 = getelementptr [8 x i8], ptr @str38, i32 0, i32 0
  %t1401 = call i32 @col6forge_read_direct_internal_core(i32 %t1388, i32 %t1389, i32 120, ptr %t1391, ptr %t1392, ptr %t1400, i32 7, i32 0)
  %t1402 = getelementptr i8, ptr %t1390, i32 5
  call void @llvm.memcpy.p0.p0.i32(ptr %t2, ptr %t1402, i32 20, i1 false)
  call void @free(ptr %t1390)
  call void @col6forge_clear_runtime_source_context()
  %t1403 = icmp sgt i32 0, 0
  br i1 %t1403, label %L33200, label %iochk152
iochk152:
  br label %L41218
L41218:
  br label %bb162
bb162:
  store i32 5, ptr %t63
  br label %L33260
L33200:
  %t1404 = load i32, ptr %t55
  %t1405 = load i32, ptr %t58
  %t1406 = load i32, ptr %t58
  %t1407 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1408 = alloca i32, i32 3
  %t1409 = getelementptr i32, ptr %t1408, i32 0
  store i32 %t1406, ptr %t1409
  %t1410 = getelementptr i32, ptr %t1408, i32 1
  store i32 31, ptr %t1410
  %t1411 = getelementptr i32, ptr %t1408, i32 2
  store i32 31, ptr %t1411
  %t1412 = alloca ptr, i32 4
  %t1413 = getelementptr ptr, ptr %t1412, i32 0
  store ptr %t1409, ptr %t1413
  %t1414 = getelementptr ptr, ptr %t1412, i32 1
  store ptr %t1410, ptr %t1414
  %t1415 = getelementptr ptr, ptr %t1412, i32 2
  store ptr %t1411, ptr %t1415
  %t1416 = getelementptr ptr, ptr %t1412, i32 3
  store ptr %t21, ptr %t1416
  %t1417 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1404, ptr %t1407, ptr %t1412, ptr %t1417, i32 4, i32 0)
  br label %bb165
bb165:
  %t1418 = load i32, ptr %t46
  %t1419 = add i32 %t1418, 1
  store i32 %t1419, ptr %t46
  br label %L33210
L33210:
  store i32 12, ptr %t58
  br label %bb167
bb167:
  store i32 3, ptr %t59
  %t1420 = load i32, ptr %t59
  %t1421 = sext i32 %t1420 to i64
  %t1422 = sub i64 %t1421, 1
  %t1423 = mul i64 %t1422, 1
  %t1424 = add i64 0, %t1423
  %t1425 = getelementptr float, ptr %t1, i64 %t1424
  %t1426 = load float, ptr %t1425
  store float %t1426, ptr %t61
  %t1427 = load i32, ptr %t59
  %t1428 = add i32 %t1427, 1
  %t1429 = sext i32 %t1428 to i64
  %t1430 = sub i64 %t1429, 1
  %t1431 = mul i64 %t1430, 1
  %t1432 = add i64 0, %t1431
  %t1433 = getelementptr float, ptr %t1, i64 %t1432
  %t1434 = load float, ptr %t1433
  store float %t1434, ptr %t62
  %t1435 = load i32, ptr %t59
  %t1436 = sext i32 %t1435 to i64
  %t1437 = sub i64 %t1436, 1
  %t1438 = mul i64 %t1437, 1
  %t1439 = add i64 0, %t1438
  %t1440 = mul i64 %t1439, 20
  %t1441 = getelementptr i8, ptr %t6, i64 %t1440
  %t1442 = alloca i32
  store i32 0, ptr %t1442
  br label %str_loop_cond153
str_loop_cond153:
  %t1443 = load i32, ptr %t1442
  %t1444 = icmp slt i32 %t1443, 20
  br i1 %t1444, label %str_loop_body154, label %str_loop_end158
str_loop_body154:
  %t1445 = icmp slt i32 %t1443, 20
  br i1 %t1445, label %str_copy155, label %str_pad156
str_copy155:
  %t1446 = getelementptr i8, ptr %t1441, i32 %t1443
  %t1447 = load i8, ptr %t1446
  %t1448 = getelementptr i8, ptr %t2, i32 %t1443
  store i8 %t1447, ptr %t1448
  br label %str_loop_inc157
str_pad156:
  %t1449 = getelementptr i8, ptr %t2, i32 %t1443
  store i8 32, ptr %t1449
  br label %str_loop_inc157
str_loop_inc157:
  %t1450 = add i32 %t1443, 1
  store i32 %t1450, ptr %t1442
  br label %str_loop_cond153
str_loop_end158:
  %t1451 = load i32, ptr %t59
  %t1452 = sext i32 %t1451 to i64
  %t1453 = sub i64 %t1452, 1
  %t1454 = mul i64 %t1453, 1
  %t1455 = add i64 0, %t1454
  %t1456 = getelementptr i32, ptr %t27, i64 %t1455
  %t1457 = load i32, ptr %t1456
  %t1458 = trunc i32 %t1457 to i1
  %t1459 = zext i1 %t1458 to i32
  store i32 %t1459, ptr %t23
  %t1460 = load i32, ptr %t59
  %t1461 = sext i32 %t1460 to i64
  %t1462 = sub i64 %t1461, 1
  %t1463 = mul i64 %t1462, 1
  %t1464 = add i64 0, %t1463
  %t1465 = getelementptr double, ptr %t33, i64 %t1464
  %t1466 = load double, ptr %t1465
  store double %t1466, ptr %t28
  %t1467 = load i32, ptr %t56
  %t1468 = call i32 @col6forge_stream_rec_guard(i32 %t1467)
  %t1469 = load i32, ptr %t56
  %t1470 = load i32, ptr %t59
  %t1471 = load float, ptr %t61
  %t1472 = load float, ptr %t62
  %t1473 = load double, ptr %t28
  %t1474 = load i32, ptr %t23
  %t1475 = trunc i32 %t1474 to i1
  %t1476 = fpext float %t1471 to double
  %t1477 = call ptr @col6forge_fmt_f(i32 11, i32 5, i32 0, double %t1476)
  %t1478 = fpext float %t1472 to double
  %t1479 = call ptr @col6forge_fmt_e(i32 13, i32 6, i32 0, i32 0, i32 0, double %t1478)
  %t1480 = call ptr @col6forge_fmt_d(i32 14, i32 8, i32 0, i32 0, i32 0, double %t1473)
  %t1481 = select i1 %t1475, i32 84, i32 70
  %t1482 = getelementptr [36 x i8], ptr @str39, i32 0, i32 0
  %t1483 = alloca i32, i32 4
  %t1484 = getelementptr i32, ptr %t1483, i32 0
  store i32 %t1470, ptr %t1484
  %t1485 = getelementptr i32, ptr %t1483, i32 1
  store i32 20, ptr %t1485
  %t1486 = getelementptr i32, ptr %t1483, i32 2
  store i32 20, ptr %t1486
  %t1487 = getelementptr i32, ptr %t1483, i32 3
  store i32 %t1481, ptr %t1487
  %t1488 = alloca ptr, i32 8
  %t1489 = getelementptr ptr, ptr %t1488, i32 0
  store ptr %t1484, ptr %t1489
  %t1490 = getelementptr ptr, ptr %t1488, i32 1
  store ptr %t1477, ptr %t1490
  %t1491 = getelementptr ptr, ptr %t1488, i32 2
  store ptr %t1479, ptr %t1491
  %t1492 = getelementptr ptr, ptr %t1488, i32 3
  store ptr %t1480, ptr %t1492
  %t1493 = getelementptr ptr, ptr %t1488, i32 4
  store ptr %t1485, ptr %t1493
  %t1494 = getelementptr ptr, ptr %t1488, i32 5
  store ptr %t1486, ptr %t1494
  %t1495 = getelementptr ptr, ptr %t1488, i32 6
  store ptr %t2, ptr %t1495
  %t1496 = getelementptr ptr, ptr %t1488, i32 7
  store ptr %t1487, ptr %t1496
  %t1497 = getelementptr [9 x i8], ptr @str40, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t1469, i32 3, i32 120, ptr %t1482, ptr %t1488, ptr %t1497, i32 8)
  br label %L41251
L41251:
  br label %bb175
bb175:
  %t1498 = load i32, ptr %t55
  %t1499 = load i32, ptr %t58
  %t1500 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t1501 = alloca i32, i32 1
  %t1502 = getelementptr i32, ptr %t1501, i32 0
  store i32 %t1499, ptr %t1502
  %t1503 = alloca ptr, i32 1
  %t1504 = getelementptr ptr, ptr %t1503, i32 0
  store ptr %t1502, ptr %t1504
  %t1505 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1498, ptr %t1500, ptr %t1503, ptr %t1505, i32 1, i32 0)
  br label %bb176
bb176:
  %t1506 = load i32, ptr %t45
  %t1507 = add i32 %t1506, 1
  store i32 %t1507, ptr %t45
  br label %L33320
L33310:
  %t1508 = load i32, ptr %t55
  %t1509 = load i32, ptr %t58
  %t1510 = load i32, ptr %t58
  %t1511 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1512 = alloca i32, i32 3
  %t1513 = getelementptr i32, ptr %t1512, i32 0
  store i32 %t1510, ptr %t1513
  %t1514 = getelementptr i32, ptr %t1512, i32 1
  store i32 31, ptr %t1514
  %t1515 = getelementptr i32, ptr %t1512, i32 2
  store i32 31, ptr %t1515
  %t1516 = alloca ptr, i32 4
  %t1517 = getelementptr ptr, ptr %t1516, i32 0
  store ptr %t1513, ptr %t1517
  %t1518 = getelementptr ptr, ptr %t1516, i32 1
  store ptr %t1514, ptr %t1518
  %t1519 = getelementptr ptr, ptr %t1516, i32 2
  store ptr %t1515, ptr %t1519
  %t1520 = getelementptr ptr, ptr %t1516, i32 3
  store ptr %t19, ptr %t1520
  %t1521 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1508, ptr %t1511, ptr %t1516, ptr %t1521, i32 4, i32 0)
  br label %bb179
bb179:
  %t1522 = load i32, ptr %t46
  %t1523 = add i32 %t1522, 1
  store i32 %t1523, ptr %t46
  br label %L33320
L33320:
  store i32 13, ptr %t58
  br label %bb181
bb181:
  store i32 5, ptr %t59
  %t1524 = load i32, ptr %t59
  %t1525 = sext i32 %t1524 to i64
  %t1526 = sub i64 %t1525, 1
  %t1527 = mul i64 %t1526, 1
  %t1528 = add i64 0, %t1527
  %t1529 = getelementptr float, ptr %t1, i64 %t1528
  %t1530 = load float, ptr %t1529
  store float %t1530, ptr %t61
  %t1531 = load i32, ptr %t59
  %t1532 = sub i32 %t1531, 1
  %t1533 = sext i32 %t1532 to i64
  %t1534 = sub i64 %t1533, 1
  %t1535 = mul i64 %t1534, 1
  %t1536 = add i64 0, %t1535
  %t1537 = getelementptr float, ptr %t1, i64 %t1536
  %t1538 = load float, ptr %t1537
  store float %t1538, ptr %t62
  %t1539 = load i32, ptr %t59
  %t1540 = sext i32 %t1539 to i64
  %t1541 = sub i64 %t1540, 1
  %t1542 = mul i64 %t1541, 1
  %t1543 = add i64 0, %t1542
  %t1544 = mul i64 %t1543, 20
  %t1545 = getelementptr i8, ptr %t6, i64 %t1544
  %t1546 = alloca i32
  store i32 0, ptr %t1546
  br label %str_loop_cond159
str_loop_cond159:
  %t1547 = load i32, ptr %t1546
  %t1548 = icmp slt i32 %t1547, 20
  br i1 %t1548, label %str_loop_body160, label %str_loop_end164
str_loop_body160:
  %t1549 = icmp slt i32 %t1547, 20
  br i1 %t1549, label %str_copy161, label %str_pad162
str_copy161:
  %t1550 = getelementptr i8, ptr %t1545, i32 %t1547
  %t1551 = load i8, ptr %t1550
  %t1552 = getelementptr i8, ptr %t2, i32 %t1547
  store i8 %t1551, ptr %t1552
  br label %str_loop_inc163
str_pad162:
  %t1553 = getelementptr i8, ptr %t2, i32 %t1547
  store i8 32, ptr %t1553
  br label %str_loop_inc163
str_loop_inc163:
  %t1554 = add i32 %t1547, 1
  store i32 %t1554, ptr %t1546
  br label %str_loop_cond159
str_loop_end164:
  %t1555 = load i32, ptr %t59
  %t1556 = sext i32 %t1555 to i64
  %t1557 = sub i64 %t1556, 1
  %t1558 = mul i64 %t1557, 1
  %t1559 = add i64 0, %t1558
  %t1560 = getelementptr i32, ptr %t27, i64 %t1559
  %t1561 = load i32, ptr %t1560
  %t1562 = trunc i32 %t1561 to i1
  %t1563 = zext i1 %t1562 to i32
  store i32 %t1563, ptr %t23
  %t1564 = load i32, ptr %t59
  %t1565 = sext i32 %t1564 to i64
  %t1566 = sub i64 %t1565, 1
  %t1567 = mul i64 %t1566, 1
  %t1568 = add i64 0, %t1567
  %t1569 = getelementptr double, ptr %t33, i64 %t1568
  %t1570 = load double, ptr %t1569
  store double %t1570, ptr %t28
  %t1571 = load i32, ptr %t56
  %t1572 = call i32 @col6forge_stream_rec_guard(i32 %t1571)
  %t1573 = load i32, ptr %t56
  %t1574 = load float, ptr %t61
  %t1575 = load i32, ptr %t59
  %t1576 = load double, ptr %t28
  %t1577 = load float, ptr %t62
  %t1578 = load i32, ptr %t23
  %t1579 = trunc i32 %t1578 to i1
  %t1580 = fpext float %t1574 to double
  %t1581 = call ptr @col6forge_fmt_f(i32 10, i32 5, i32 0, double %t1580)
  %t1582 = call ptr @col6forge_fmt_d(i32 14, i32 8, i32 0, i32 0, i32 0, double %t1576)
  %t1583 = fpext float %t1577 to double
  %t1584 = call ptr @col6forge_fmt_e(i32 14, i32 6, i32 0, i32 0, i32 0, double %t1583)
  %t1585 = select i1 %t1579, i32 84, i32 70
  %t1586 = getelementptr [36 x i8], ptr @str41, i32 0, i32 0
  %t1587 = alloca i32, i32 4
  %t1588 = getelementptr i32, ptr %t1587, i32 0
  store i32 %t1575, ptr %t1588
  %t1589 = getelementptr i32, ptr %t1587, i32 1
  store i32 20, ptr %t1589
  %t1590 = getelementptr i32, ptr %t1587, i32 2
  store i32 20, ptr %t1590
  %t1591 = getelementptr i32, ptr %t1587, i32 3
  store i32 %t1585, ptr %t1591
  %t1592 = alloca ptr, i32 8
  %t1593 = getelementptr ptr, ptr %t1592, i32 0
  store ptr %t1581, ptr %t1593
  %t1594 = getelementptr ptr, ptr %t1592, i32 1
  store ptr %t1588, ptr %t1594
  %t1595 = getelementptr ptr, ptr %t1592, i32 2
  store ptr %t1589, ptr %t1595
  %t1596 = getelementptr ptr, ptr %t1592, i32 3
  store ptr %t1590, ptr %t1596
  %t1597 = getelementptr ptr, ptr %t1592, i32 4
  store ptr %t2, ptr %t1597
  %t1598 = getelementptr ptr, ptr %t1592, i32 5
  store ptr %t1582, ptr %t1598
  %t1599 = getelementptr ptr, ptr %t1592, i32 6
  store ptr %t1584, ptr %t1599
  %t1600 = getelementptr ptr, ptr %t1592, i32 7
  store ptr %t1591, ptr %t1600
  %t1601 = getelementptr [9 x i8], ptr @str42, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t1573, i32 5, i32 120, ptr %t1586, ptr %t1592, ptr %t1601, i32 8)
  br label %L41252
L41252:
  br label %bb189
bb189:
  %t1602 = load i32, ptr %t55
  %t1603 = load i32, ptr %t58
  %t1604 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t1605 = alloca i32, i32 1
  %t1606 = getelementptr i32, ptr %t1605, i32 0
  store i32 %t1603, ptr %t1606
  %t1607 = alloca ptr, i32 1
  %t1608 = getelementptr ptr, ptr %t1607, i32 0
  store ptr %t1606, ptr %t1608
  %t1609 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1602, ptr %t1604, ptr %t1607, ptr %t1609, i32 1, i32 0)
  br label %bb190
bb190:
  %t1610 = load i32, ptr %t45
  %t1611 = add i32 %t1610, 1
  store i32 %t1611, ptr %t45
  br label %L33340
L33330:
  %t1612 = load i32, ptr %t55
  %t1613 = load i32, ptr %t58
  %t1614 = load i32, ptr %t58
  %t1615 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1616 = alloca i32, i32 3
  %t1617 = getelementptr i32, ptr %t1616, i32 0
  store i32 %t1614, ptr %t1617
  %t1618 = getelementptr i32, ptr %t1616, i32 1
  store i32 31, ptr %t1618
  %t1619 = getelementptr i32, ptr %t1616, i32 2
  store i32 31, ptr %t1619
  %t1620 = alloca ptr, i32 4
  %t1621 = getelementptr ptr, ptr %t1620, i32 0
  store ptr %t1617, ptr %t1621
  %t1622 = getelementptr ptr, ptr %t1620, i32 1
  store ptr %t1618, ptr %t1622
  %t1623 = getelementptr ptr, ptr %t1620, i32 2
  store ptr %t1619, ptr %t1623
  %t1624 = getelementptr ptr, ptr %t1620, i32 3
  store ptr %t21, ptr %t1624
  %t1625 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1612, ptr %t1615, ptr %t1620, ptr %t1625, i32 4, i32 0)
  br label %bb193
bb193:
  %t1626 = load i32, ptr %t46
  %t1627 = add i32 %t1626, 1
  store i32 %t1627, ptr %t46
  br label %L33340
L33340:
  %t1628 = load i32, ptr %t56
  %t1629 = call i32 @col6forge_close_ex(i32 %t1628, ptr null, i32 0)
  br label %bb195
bb195:
  %t1630 = load i32, ptr %t56
  %t1631 = getelementptr [7 x i8], ptr @str13, i32 0, i32 0
  %t1632 = getelementptr [10 x i8], ptr @str14, i32 0, i32 0
  %t1633 = getelementptr [4 x i8], ptr @str43, i32 0, i32 0
  %t1634 = call i32 @col6forge_open_ex(i32 %t1630, ptr %t34, i32 15, ptr %t1631, i32 6, ptr %t1632, i32 9, ptr null, i32 0, ptr %t1633, i32 3, i32 120, i32 1)
  br label %bb196
bb196:
  store i32 14, ptr %t58
  store i32 4, ptr %t59
  %t1635 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1635, i32 379, i32 7)
  %t1636 = load i32, ptr %t56
  %t1637 = load i32, ptr %t59
  %t1638 = getelementptr [35 x i8], ptr @str35, i32 0, i32 0
  %t1639 = alloca ptr, i32 7
  %t1640 = getelementptr ptr, ptr %t1639, i32 0
  store ptr %t67, ptr %t1640
  %t1641 = getelementptr ptr, ptr %t1639, i32 1
  store ptr %t68, ptr %t1641
  %t1642 = getelementptr ptr, ptr %t1639, i32 2
  store ptr %t31, ptr %t1642
  %t1643 = getelementptr ptr, ptr %t1639, i32 3
  store ptr %t25, ptr %t1643
  %t1644 = getelementptr ptr, ptr %t1639, i32 4
  store ptr %t4, ptr %t1644
  %t1645 = getelementptr ptr, ptr %t1639, i32 5
  store ptr %t69, ptr %t1645
  %t1646 = getelementptr ptr, ptr %t1639, i32 6
  store ptr %t9, ptr %t1646
  %t1647 = getelementptr [8 x i8], ptr @str36, i32 0, i32 0
  %t1648 = call i32 @col6forge_read_direct_internal_core(i32 %t1636, i32 %t1637, i32 120, ptr %t1638, ptr %t1639, ptr %t1647, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t1649 = icmp sgt i32 0, 0
  br i1 %t1649, label %L33350, label %iochk165
iochk165:
  br label %bb199
bb199:
  store i32 6, ptr %t63
  br label %L33250
L33350:
  %t1650 = load i32, ptr %t55
  %t1651 = load i32, ptr %t58
  %t1652 = load i32, ptr %t58
  %t1653 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1654 = alloca i32, i32 3
  %t1655 = getelementptr i32, ptr %t1654, i32 0
  store i32 %t1652, ptr %t1655
  %t1656 = getelementptr i32, ptr %t1654, i32 1
  store i32 31, ptr %t1656
  %t1657 = getelementptr i32, ptr %t1654, i32 2
  store i32 31, ptr %t1657
  %t1658 = alloca ptr, i32 4
  %t1659 = getelementptr ptr, ptr %t1658, i32 0
  store ptr %t1655, ptr %t1659
  %t1660 = getelementptr ptr, ptr %t1658, i32 1
  store ptr %t1656, ptr %t1660
  %t1661 = getelementptr ptr, ptr %t1658, i32 2
  store ptr %t1657, ptr %t1661
  %t1662 = getelementptr ptr, ptr %t1658, i32 3
  store ptr %t20, ptr %t1662
  %t1663 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1650, ptr %t1653, ptr %t1658, ptr %t1663, i32 4, i32 0)
  br label %bb202
bb202:
  %t1664 = load i32, ptr %t46
  %t1665 = add i32 %t1664, 1
  store i32 %t1665, ptr %t46
  br label %L33360
L33360:
  store i32 15, ptr %t58
  br label %bb204
bb204:
  store i32 5, ptr %t59
  %t1666 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1666, i32 391, i32 7)
  %t1667 = load i32, ptr %t56
  %t1668 = load i32, ptr %t59
  %t1669 = getelementptr [35 x i8], ptr @str44, i32 0, i32 0
  %t1670 = alloca ptr, i32 7
  %t1671 = getelementptr ptr, ptr %t1670, i32 0
  store ptr %t61, ptr %t1671
  %t1672 = getelementptr ptr, ptr %t1670, i32 1
  store ptr %t60, ptr %t1672
  %t1673 = getelementptr ptr, ptr %t1670, i32 2
  store ptr %t2, ptr %t1673
  %t1674 = getelementptr ptr, ptr %t1670, i32 3
  store ptr %t28, ptr %t1674
  %t1675 = getelementptr ptr, ptr %t1670, i32 4
  store ptr %t62, ptr %t1675
  %t1676 = getelementptr ptr, ptr %t1670, i32 5
  store ptr %t23, ptr %t1676
  %t1677 = getelementptr ptr, ptr %t1670, i32 6
  store ptr %t7, ptr %t1677
  %t1678 = getelementptr [8 x i8], ptr @str45, i32 0, i32 0
  %t1679 = call i32 @col6forge_read_direct_internal_core(i32 %t1667, i32 %t1668, i32 120, ptr %t1669, ptr %t1670, ptr %t1678, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t1680 = icmp sgt i32 0, 0
  br i1 %t1680, label %L33370, label %iochk166
iochk166:
  br label %L41254
L41254:
  br label %bb207
bb207:
  store i32 7, ptr %t63
  %t1681 = load i32, ptr %t60
  %t1682 = load i32, ptr %t59
  %t1683 = icmp ne i32 %t1681, %t1682
  br i1 %t1683, label %if_then167, label %bb209
if_then167:
  br label %L41221
bb209:
  %t1684 = load float, ptr %t61
  %t1685 = load i32, ptr %t59
  %t1686 = sext i32 %t1685 to i64
  %t1687 = sub i64 %t1686, 1
  %t1688 = mul i64 %t1687, 1
  %t1689 = add i64 0, %t1688
  %t1690 = getelementptr float, ptr %t1, i64 %t1689
  %t1691 = load float, ptr %t1690
  %t1692 = load float, ptr %t57
  %t1693 = fsub float %t1691, %t1692
  %t1694 = fcmp olt float %t1684, %t1693
  %t1695 = load float, ptr %t61
  %t1696 = load i32, ptr %t59
  %t1697 = sext i32 %t1696 to i64
  %t1698 = sub i64 %t1697, 1
  %t1699 = mul i64 %t1698, 1
  %t1700 = add i64 0, %t1699
  %t1701 = getelementptr float, ptr %t1, i64 %t1700
  %t1702 = load float, ptr %t1701
  %t1703 = load float, ptr %t57
  %t1704 = fadd float %t1702, %t1703
  %t1705 = fcmp ogt float %t1695, %t1704
  %t1706 = or i1 %t1694, %t1705
  br i1 %t1706, label %if_then168, label %bb210
if_then168:
  br label %L41223
bb210:
  %t1707 = load float, ptr %t62
  %t1708 = load i32, ptr %t59
  %t1709 = sub i32 %t1708, 1
  %t1710 = sext i32 %t1709 to i64
  %t1711 = sub i64 %t1710, 1
  %t1712 = mul i64 %t1711, 1
  %t1713 = add i64 0, %t1712
  %t1714 = getelementptr float, ptr %t1, i64 %t1713
  %t1715 = load float, ptr %t1714
  %t1716 = load float, ptr %t57
  %t1717 = fsub float %t1715, %t1716
  %t1718 = fcmp olt float %t1707, %t1717
  %t1719 = load float, ptr %t62
  %t1720 = load i32, ptr %t59
  %t1721 = sub i32 %t1720, 1
  %t1722 = sext i32 %t1721 to i64
  %t1723 = sub i64 %t1722, 1
  %t1724 = mul i64 %t1723, 1
  %t1725 = add i64 0, %t1724
  %t1726 = getelementptr float, ptr %t1, i64 %t1725
  %t1727 = load float, ptr %t1726
  %t1728 = load float, ptr %t57
  %t1729 = fadd float %t1727, %t1728
  %t1730 = fcmp ogt float %t1719, %t1729
  %t1731 = or i1 %t1718, %t1730
  br i1 %t1731, label %if_then169, label %bb211
if_then169:
  br label %L41225
bb211:
  %t1732 = load i32, ptr %t59
  %t1733 = sext i32 %t1732 to i64
  %t1734 = sub i64 %t1733, 1
  %t1735 = mul i64 %t1734, 1
  %t1736 = add i64 0, %t1735
  %t1737 = mul i64 %t1736, 20
  %t1738 = getelementptr i8, ptr %t6, i64 %t1737
  %t1739 = call i32 @col6forge_char_compare(ptr %t2, i32 20, ptr %t1738, i32 20)
  %t1740 = icmp ne i32 %t1739, 0
  br i1 %t1740, label %if_then170, label %bb212
if_then170:
  br label %L41229
bb212:
  %t1741 = load i32, ptr %t23
  %t1742 = trunc i32 %t1741 to i1
  %t1743 = load i32, ptr %t59
  %t1744 = sext i32 %t1743 to i64
  %t1745 = sub i64 %t1744, 1
  %t1746 = mul i64 %t1745, 1
  %t1747 = add i64 0, %t1746
  %t1748 = getelementptr i32, ptr %t27, i64 %t1747
  %t1749 = load i32, ptr %t1748
  %t1750 = trunc i32 %t1749 to i1
  %t1751 = xor i1 %t1750, true
  %t1752 = and i1 %t1742, %t1751
  %t1753 = load i32, ptr %t23
  %t1754 = trunc i32 %t1753 to i1
  %t1755 = xor i1 %t1754, true
  %t1756 = load i32, ptr %t59
  %t1757 = sext i32 %t1756 to i64
  %t1758 = sub i64 %t1757, 1
  %t1759 = mul i64 %t1758, 1
  %t1760 = add i64 0, %t1759
  %t1761 = getelementptr i32, ptr %t27, i64 %t1760
  %t1762 = load i32, ptr %t1761
  %t1763 = trunc i32 %t1762 to i1
  %t1764 = and i1 %t1755, %t1763
  %t1765 = or i1 %t1752, %t1764
  br i1 %t1765, label %if_then171, label %bb213
if_then171:
  br label %L41233
bb213:
  %t1766 = load double, ptr %t28
  %t1767 = load i32, ptr %t59
  %t1768 = sext i32 %t1767 to i64
  %t1769 = sub i64 %t1768, 1
  %t1770 = mul i64 %t1769, 1
  %t1771 = add i64 0, %t1770
  %t1772 = getelementptr double, ptr %t33, i64 %t1771
  %t1773 = load double, ptr %t1772
  %t1774 = load double, ptr %t30
  %t1775 = fsub double %t1773, %t1774
  %t1776 = fcmp olt double %t1766, %t1775
  %t1777 = load double, ptr %t28
  %t1778 = load i32, ptr %t59
  %t1779 = sext i32 %t1778 to i64
  %t1780 = sub i64 %t1779, 1
  %t1781 = mul i64 %t1780, 1
  %t1782 = add i64 0, %t1781
  %t1783 = getelementptr double, ptr %t33, i64 %t1782
  %t1784 = load double, ptr %t1783
  %t1785 = load double, ptr %t30
  %t1786 = fadd double %t1784, %t1785
  %t1787 = fcmp ogt double %t1777, %t1786
  %t1788 = or i1 %t1776, %t1787
  br i1 %t1788, label %if_then172, label %bb214
if_then172:
  br label %L41227
bb214:
  %t1789 = alloca i8, i32 47
  %t1790 = getelementptr i8, ptr %t1789, i32 0
  store i8 32, ptr %t1790
  %t1791 = getelementptr i8, ptr %t1789, i32 1
  store i8 32, ptr %t1791
  %t1792 = getelementptr i8, ptr %t1789, i32 2
  store i8 32, ptr %t1792
  %t1793 = getelementptr i8, ptr %t1789, i32 3
  store i8 32, ptr %t1793
  %t1794 = getelementptr i8, ptr %t1789, i32 4
  store i8 32, ptr %t1794
  %t1795 = getelementptr i8, ptr %t1789, i32 5
  store i8 32, ptr %t1795
  %t1796 = getelementptr i8, ptr %t1789, i32 6
  store i8 32, ptr %t1796
  %t1797 = getelementptr i8, ptr %t1789, i32 7
  store i8 32, ptr %t1797
  %t1798 = getelementptr i8, ptr %t1789, i32 8
  store i8 32, ptr %t1798
  %t1799 = getelementptr i8, ptr %t1789, i32 9
  store i8 32, ptr %t1799
  %t1800 = getelementptr i8, ptr %t1789, i32 10
  store i8 32, ptr %t1800
  %t1801 = getelementptr i8, ptr %t1789, i32 11
  store i8 32, ptr %t1801
  %t1802 = getelementptr i8, ptr %t1789, i32 12
  store i8 32, ptr %t1802
  %t1803 = getelementptr i8, ptr %t1789, i32 13
  store i8 32, ptr %t1803
  %t1804 = getelementptr i8, ptr %t1789, i32 14
  store i8 32, ptr %t1804
  %t1805 = getelementptr i8, ptr %t1789, i32 15
  store i8 32, ptr %t1805
  %t1806 = getelementptr i8, ptr %t1789, i32 16
  store i8 32, ptr %t1806
  %t1807 = getelementptr i8, ptr %t1789, i32 17
  store i8 32, ptr %t1807
  %t1808 = getelementptr i8, ptr %t1789, i32 18
  store i8 32, ptr %t1808
  %t1809 = getelementptr i8, ptr %t1789, i32 19
  store i8 32, ptr %t1809
  %t1810 = getelementptr i8, ptr %t1789, i32 20
  store i8 32, ptr %t1810
  %t1811 = getelementptr i8, ptr %t1789, i32 21
  store i8 32, ptr %t1811
  %t1812 = getelementptr i8, ptr %t1789, i32 22
  store i8 32, ptr %t1812
  %t1813 = getelementptr i8, ptr %t1789, i32 23
  store i8 32, ptr %t1813
  %t1814 = getelementptr i8, ptr %t1789, i32 24
  store i8 32, ptr %t1814
  %t1815 = getelementptr i8, ptr %t1789, i32 25
  store i8 32, ptr %t1815
  %t1816 = getelementptr i8, ptr %t1789, i32 26
  store i8 32, ptr %t1816
  %t1817 = getelementptr i8, ptr %t1789, i32 27
  store i8 32, ptr %t1817
  %t1818 = getelementptr i8, ptr %t1789, i32 28
  store i8 32, ptr %t1818
  %t1819 = getelementptr i8, ptr %t1789, i32 29
  store i8 32, ptr %t1819
  %t1820 = getelementptr i8, ptr %t1789, i32 30
  store i8 32, ptr %t1820
  %t1821 = getelementptr i8, ptr %t1789, i32 31
  store i8 32, ptr %t1821
  %t1822 = getelementptr i8, ptr %t1789, i32 32
  store i8 32, ptr %t1822
  %t1823 = getelementptr i8, ptr %t1789, i32 33
  store i8 32, ptr %t1823
  %t1824 = getelementptr i8, ptr %t1789, i32 34
  store i8 32, ptr %t1824
  %t1825 = getelementptr i8, ptr %t1789, i32 35
  store i8 83, ptr %t1825
  %t1826 = getelementptr i8, ptr %t1789, i32 36
  store i8 84, ptr %t1826
  %t1827 = getelementptr i8, ptr %t1789, i32 37
  store i8 79, ptr %t1827
  %t1828 = getelementptr i8, ptr %t1789, i32 38
  store i8 80, ptr %t1828
  %t1829 = getelementptr i8, ptr %t1789, i32 39
  store i8 32, ptr %t1829
  %t1830 = getelementptr i8, ptr %t1789, i32 40
  store i8 32, ptr %t1830
  %t1831 = getelementptr i8, ptr %t1789, i32 41
  store i8 82, ptr %t1831
  %t1832 = getelementptr i8, ptr %t1789, i32 42
  store i8 69, ptr %t1832
  %t1833 = getelementptr i8, ptr %t1789, i32 43
  store i8 67, ptr %t1833
  %t1834 = getelementptr i8, ptr %t1789, i32 44
  store i8 79, ptr %t1834
  %t1835 = getelementptr i8, ptr %t1789, i32 45
  store i8 82, ptr %t1835
  %t1836 = getelementptr i8, ptr %t1789, i32 46
  store i8 68, ptr %t1836
  %t1837 = call i32 @col6forge_char_compare(ptr %t7, i32 47, ptr %t1789, i32 47)
  %t1838 = icmp ne i32 %t1837, 0
  br i1 %t1838, label %if_then173, label %bb215
if_then173:
  br label %L41231
bb215:
  %t1839 = load i32, ptr %t55
  %t1840 = load i32, ptr %t58
  %t1841 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t1842 = alloca i32, i32 1
  %t1843 = getelementptr i32, ptr %t1842, i32 0
  store i32 %t1840, ptr %t1843
  %t1844 = alloca ptr, i32 1
  %t1845 = getelementptr ptr, ptr %t1844, i32 0
  store ptr %t1843, ptr %t1845
  %t1846 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1839, ptr %t1841, ptr %t1844, ptr %t1846, i32 1, i32 0)
  br label %bb216
bb216:
  %t1847 = load i32, ptr %t45
  %t1848 = add i32 %t1847, 1
  store i32 %t1848, ptr %t45
  br label %L33380
L33370:
  %t1849 = load i32, ptr %t55
  %t1850 = load i32, ptr %t58
  %t1851 = load i32, ptr %t58
  %t1852 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1853 = alloca i32, i32 3
  %t1854 = getelementptr i32, ptr %t1853, i32 0
  store i32 %t1851, ptr %t1854
  %t1855 = getelementptr i32, ptr %t1853, i32 1
  store i32 31, ptr %t1855
  %t1856 = getelementptr i32, ptr %t1853, i32 2
  store i32 31, ptr %t1856
  %t1857 = alloca ptr, i32 4
  %t1858 = getelementptr ptr, ptr %t1857, i32 0
  store ptr %t1854, ptr %t1858
  %t1859 = getelementptr ptr, ptr %t1857, i32 1
  store ptr %t1855, ptr %t1859
  %t1860 = getelementptr ptr, ptr %t1857, i32 2
  store ptr %t1856, ptr %t1860
  %t1861 = getelementptr ptr, ptr %t1857, i32 3
  store ptr %t21, ptr %t1861
  %t1862 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1849, ptr %t1852, ptr %t1857, ptr %t1862, i32 4, i32 0)
  br label %bb219
bb219:
  %t1863 = load i32, ptr %t46
  %t1864 = add i32 %t1863, 1
  store i32 %t1864, ptr %t46
  br label %L33380
L33380:
  store i32 16, ptr %t58
  br label %bb221
bb221:
  store i32 2, ptr %t59
  %t1865 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1865, i32 414, i32 7)
  %t1866 = load i32, ptr %t56
  %t1867 = load i32, ptr %t59
  %t1868 = call ptr @malloc(i64 25)
  %t1869 = getelementptr [34 x i8], ptr @str33, i32 0, i32 0
  %t1870 = alloca ptr, i32 7
  %t1871 = getelementptr ptr, ptr %t1870, i32 0
  store ptr %t62, ptr %t1871
  %t1872 = getelementptr ptr, ptr %t1870, i32 1
  store ptr %t28, ptr %t1872
  %t1873 = getelementptr ptr, ptr %t1870, i32 2
  store ptr %t60, ptr %t1873
  %t1874 = getelementptr ptr, ptr %t1870, i32 3
  store ptr %t61, ptr %t1874
  %t1875 = getelementptr ptr, ptr %t1870, i32 4
  store ptr %t23, ptr %t1875
  %t1876 = getelementptr ptr, ptr %t1870, i32 5
  store ptr %t1868, ptr %t1876
  %t1877 = getelementptr ptr, ptr %t1870, i32 6
  store ptr %t10, ptr %t1877
  %t1878 = getelementptr [8 x i8], ptr @str34, i32 0, i32 0
  %t1879 = call i32 @col6forge_read_direct_internal_core(i32 %t1866, i32 %t1867, i32 120, ptr %t1869, ptr %t1870, ptr %t1878, i32 7, i32 0)
  %t1880 = getelementptr i8, ptr %t1868, i32 5
  call void @llvm.memcpy.p0.p0.i32(ptr %t2, ptr %t1880, i32 20, i1 false)
  call void @free(ptr %t1868)
  call void @col6forge_clear_runtime_source_context()
  %t1881 = icmp sgt i32 0, 0
  br i1 %t1881, label %L33390, label %iochk174
iochk174:
  br label %bb223
bb223:
  store i32 8, ptr %t63
  br label %L33230
L33390:
  %t1882 = load i32, ptr %t55
  %t1883 = load i32, ptr %t58
  %t1884 = load i32, ptr %t58
  %t1885 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t1886 = alloca i32, i32 3
  %t1887 = getelementptr i32, ptr %t1886, i32 0
  store i32 %t1884, ptr %t1887
  %t1888 = getelementptr i32, ptr %t1886, i32 1
  store i32 31, ptr %t1888
  %t1889 = getelementptr i32, ptr %t1886, i32 2
  store i32 31, ptr %t1889
  %t1890 = alloca ptr, i32 4
  %t1891 = getelementptr ptr, ptr %t1890, i32 0
  store ptr %t1887, ptr %t1891
  %t1892 = getelementptr ptr, ptr %t1890, i32 1
  store ptr %t1888, ptr %t1892
  %t1893 = getelementptr ptr, ptr %t1890, i32 2
  store ptr %t1889, ptr %t1893
  %t1894 = getelementptr ptr, ptr %t1890, i32 3
  store ptr %t18, ptr %t1894
  %t1895 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t1882, ptr %t1885, ptr %t1890, ptr %t1895, i32 4, i32 0)
  br label %bb226
bb226:
  %t1896 = load i32, ptr %t46
  %t1897 = add i32 %t1896, 1
  store i32 %t1897, ptr %t46
  br label %L33400
L33400:
  store i32 17, ptr %t58
  br label %bb228
bb228:
  store i32 3, ptr %t59
  %t1898 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t1898, i32 426, i32 7)
  %t1899 = load i32, ptr %t56
  %t1900 = getelementptr [35 x i8], ptr @str46, i32 0, i32 0
  %t1901 = alloca ptr, i32 7
  %t1902 = getelementptr ptr, ptr %t1901, i32 0
  store ptr %t60, ptr %t1902
  %t1903 = getelementptr ptr, ptr %t1901, i32 1
  store ptr %t61, ptr %t1903
  %t1904 = getelementptr ptr, ptr %t1901, i32 2
  store ptr %t62, ptr %t1904
  %t1905 = getelementptr ptr, ptr %t1901, i32 3
  store ptr %t28, ptr %t1905
  %t1906 = getelementptr ptr, ptr %t1901, i32 4
  store ptr %t2, ptr %t1906
  %t1907 = getelementptr ptr, ptr %t1901, i32 5
  store ptr %t23, ptr %t1907
  %t1908 = getelementptr ptr, ptr %t1901, i32 6
  store ptr %t7, ptr %t1908
  %t1909 = getelementptr [8 x i8], ptr @str47, i32 0, i32 0
  %t1910 = call i32 @col6forge_read_direct_internal_core(i32 %t1899, i32 3, i32 120, ptr %t1900, ptr %t1901, ptr %t1909, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t1911 = icmp sgt i32 0, 0
  br i1 %t1911, label %L33410, label %iochk175
iochk175:
  br label %L41256
L41256:
  br label %bb231
bb231:
  store i32 9, ptr %t63
  %t1912 = load i32, ptr %t60
  %t1913 = load i32, ptr %t59
  %t1914 = icmp ne i32 %t1912, %t1913
  br i1 %t1914, label %if_then176, label %bb233
if_then176:
  br label %L41221
bb233:
  %t1915 = load float, ptr %t61
  %t1916 = load i32, ptr %t59
  %t1917 = sext i32 %t1916 to i64
  %t1918 = sub i64 %t1917, 1
  %t1919 = mul i64 %t1918, 1
  %t1920 = add i64 0, %t1919
  %t1921 = getelementptr float, ptr %t1, i64 %t1920
  %t1922 = load float, ptr %t1921
  %t1923 = load float, ptr %t57
  %t1924 = fsub float %t1922, %t1923
  %t1925 = fcmp olt float %t1915, %t1924
  %t1926 = load float, ptr %t61
  %t1927 = load i32, ptr %t59
  %t1928 = sext i32 %t1927 to i64
  %t1929 = sub i64 %t1928, 1
  %t1930 = mul i64 %t1929, 1
  %t1931 = add i64 0, %t1930
  %t1932 = getelementptr float, ptr %t1, i64 %t1931
  %t1933 = load float, ptr %t1932
  %t1934 = load float, ptr %t57
  %t1935 = fadd float %t1933, %t1934
  %t1936 = fcmp ogt float %t1926, %t1935
  %t1937 = or i1 %t1925, %t1936
  br i1 %t1937, label %if_then177, label %bb234
if_then177:
  br label %L41223
bb234:
  %t1938 = load float, ptr %t62
  %t1939 = load i32, ptr %t59
  %t1940 = add i32 %t1939, 1
  %t1941 = sext i32 %t1940 to i64
  %t1942 = sub i64 %t1941, 1
  %t1943 = mul i64 %t1942, 1
  %t1944 = add i64 0, %t1943
  %t1945 = getelementptr float, ptr %t1, i64 %t1944
  %t1946 = load float, ptr %t1945
  %t1947 = load float, ptr %t57
  %t1948 = fsub float %t1946, %t1947
  %t1949 = fcmp olt float %t1938, %t1948
  %t1950 = load float, ptr %t62
  %t1951 = load i32, ptr %t59
  %t1952 = add i32 %t1951, 1
  %t1953 = sext i32 %t1952 to i64
  %t1954 = sub i64 %t1953, 1
  %t1955 = mul i64 %t1954, 1
  %t1956 = add i64 0, %t1955
  %t1957 = getelementptr float, ptr %t1, i64 %t1956
  %t1958 = load float, ptr %t1957
  %t1959 = load float, ptr %t57
  %t1960 = fadd float %t1958, %t1959
  %t1961 = fcmp ogt float %t1950, %t1960
  %t1962 = or i1 %t1949, %t1961
  br i1 %t1962, label %if_then178, label %bb235
if_then178:
  br label %L41225
bb235:
  %t1963 = load i32, ptr %t59
  %t1964 = sext i32 %t1963 to i64
  %t1965 = sub i64 %t1964, 1
  %t1966 = mul i64 %t1965, 1
  %t1967 = add i64 0, %t1966
  %t1968 = mul i64 %t1967, 20
  %t1969 = getelementptr i8, ptr %t6, i64 %t1968
  %t1970 = call i32 @col6forge_char_compare(ptr %t2, i32 20, ptr %t1969, i32 20)
  %t1971 = icmp ne i32 %t1970, 0
  br i1 %t1971, label %if_then179, label %bb236
if_then179:
  br label %L41229
bb236:
  %t1972 = load i32, ptr %t23
  %t1973 = trunc i32 %t1972 to i1
  %t1974 = load i32, ptr %t59
  %t1975 = sext i32 %t1974 to i64
  %t1976 = sub i64 %t1975, 1
  %t1977 = mul i64 %t1976, 1
  %t1978 = add i64 0, %t1977
  %t1979 = getelementptr i32, ptr %t27, i64 %t1978
  %t1980 = load i32, ptr %t1979
  %t1981 = trunc i32 %t1980 to i1
  %t1982 = xor i1 %t1981, true
  %t1983 = and i1 %t1973, %t1982
  %t1984 = load i32, ptr %t23
  %t1985 = trunc i32 %t1984 to i1
  %t1986 = xor i1 %t1985, true
  %t1987 = load i32, ptr %t59
  %t1988 = sext i32 %t1987 to i64
  %t1989 = sub i64 %t1988, 1
  %t1990 = mul i64 %t1989, 1
  %t1991 = add i64 0, %t1990
  %t1992 = getelementptr i32, ptr %t27, i64 %t1991
  %t1993 = load i32, ptr %t1992
  %t1994 = trunc i32 %t1993 to i1
  %t1995 = and i1 %t1986, %t1994
  %t1996 = or i1 %t1983, %t1995
  br i1 %t1996, label %if_then180, label %bb237
if_then180:
  br label %L41233
bb237:
  %t1997 = load double, ptr %t28
  %t1998 = load i32, ptr %t59
  %t1999 = sext i32 %t1998 to i64
  %t2000 = sub i64 %t1999, 1
  %t2001 = mul i64 %t2000, 1
  %t2002 = add i64 0, %t2001
  %t2003 = getelementptr double, ptr %t33, i64 %t2002
  %t2004 = load double, ptr %t2003
  %t2005 = load double, ptr %t30
  %t2006 = fsub double %t2004, %t2005
  %t2007 = fcmp olt double %t1997, %t2006
  %t2008 = load double, ptr %t28
  %t2009 = load i32, ptr %t59
  %t2010 = sext i32 %t2009 to i64
  %t2011 = sub i64 %t2010, 1
  %t2012 = mul i64 %t2011, 1
  %t2013 = add i64 0, %t2012
  %t2014 = getelementptr double, ptr %t33, i64 %t2013
  %t2015 = load double, ptr %t2014
  %t2016 = load double, ptr %t30
  %t2017 = fadd double %t2015, %t2016
  %t2018 = fcmp ogt double %t2008, %t2017
  %t2019 = or i1 %t2007, %t2018
  br i1 %t2019, label %if_then181, label %bb238
if_then181:
  br label %L41227
bb238:
  %t2020 = alloca i8, i32 47
  %t2021 = getelementptr i8, ptr %t2020, i32 0
  store i8 32, ptr %t2021
  %t2022 = getelementptr i8, ptr %t2020, i32 1
  store i8 32, ptr %t2022
  %t2023 = getelementptr i8, ptr %t2020, i32 2
  store i8 32, ptr %t2023
  %t2024 = getelementptr i8, ptr %t2020, i32 3
  store i8 32, ptr %t2024
  %t2025 = getelementptr i8, ptr %t2020, i32 4
  store i8 32, ptr %t2025
  %t2026 = getelementptr i8, ptr %t2020, i32 5
  store i8 32, ptr %t2026
  %t2027 = getelementptr i8, ptr %t2020, i32 6
  store i8 32, ptr %t2027
  %t2028 = getelementptr i8, ptr %t2020, i32 7
  store i8 32, ptr %t2028
  %t2029 = getelementptr i8, ptr %t2020, i32 8
  store i8 32, ptr %t2029
  %t2030 = getelementptr i8, ptr %t2020, i32 9
  store i8 32, ptr %t2030
  %t2031 = getelementptr i8, ptr %t2020, i32 10
  store i8 32, ptr %t2031
  %t2032 = getelementptr i8, ptr %t2020, i32 11
  store i8 32, ptr %t2032
  %t2033 = getelementptr i8, ptr %t2020, i32 12
  store i8 32, ptr %t2033
  %t2034 = getelementptr i8, ptr %t2020, i32 13
  store i8 32, ptr %t2034
  %t2035 = getelementptr i8, ptr %t2020, i32 14
  store i8 32, ptr %t2035
  %t2036 = getelementptr i8, ptr %t2020, i32 15
  store i8 32, ptr %t2036
  %t2037 = getelementptr i8, ptr %t2020, i32 16
  store i8 32, ptr %t2037
  %t2038 = getelementptr i8, ptr %t2020, i32 17
  store i8 32, ptr %t2038
  %t2039 = getelementptr i8, ptr %t2020, i32 18
  store i8 32, ptr %t2039
  %t2040 = getelementptr i8, ptr %t2020, i32 19
  store i8 32, ptr %t2040
  %t2041 = getelementptr i8, ptr %t2020, i32 20
  store i8 32, ptr %t2041
  %t2042 = getelementptr i8, ptr %t2020, i32 21
  store i8 32, ptr %t2042
  %t2043 = getelementptr i8, ptr %t2020, i32 22
  store i8 32, ptr %t2043
  %t2044 = getelementptr i8, ptr %t2020, i32 23
  store i8 32, ptr %t2044
  %t2045 = getelementptr i8, ptr %t2020, i32 24
  store i8 32, ptr %t2045
  %t2046 = getelementptr i8, ptr %t2020, i32 25
  store i8 32, ptr %t2046
  %t2047 = getelementptr i8, ptr %t2020, i32 26
  store i8 32, ptr %t2047
  %t2048 = getelementptr i8, ptr %t2020, i32 27
  store i8 32, ptr %t2048
  %t2049 = getelementptr i8, ptr %t2020, i32 28
  store i8 32, ptr %t2049
  %t2050 = getelementptr i8, ptr %t2020, i32 29
  store i8 32, ptr %t2050
  %t2051 = getelementptr i8, ptr %t2020, i32 30
  store i8 32, ptr %t2051
  %t2052 = getelementptr i8, ptr %t2020, i32 31
  store i8 32, ptr %t2052
  %t2053 = getelementptr i8, ptr %t2020, i32 32
  store i8 32, ptr %t2053
  %t2054 = getelementptr i8, ptr %t2020, i32 33
  store i8 32, ptr %t2054
  %t2055 = getelementptr i8, ptr %t2020, i32 34
  store i8 32, ptr %t2055
  %t2056 = getelementptr i8, ptr %t2020, i32 35
  store i8 78, ptr %t2056
  %t2057 = getelementptr i8, ptr %t2020, i32 36
  store i8 69, ptr %t2057
  %t2058 = getelementptr i8, ptr %t2020, i32 37
  store i8 87, ptr %t2058
  %t2059 = getelementptr i8, ptr %t2020, i32 38
  store i8 32, ptr %t2059
  %t2060 = getelementptr i8, ptr %t2020, i32 39
  store i8 32, ptr %t2060
  %t2061 = getelementptr i8, ptr %t2020, i32 40
  store i8 82, ptr %t2061
  %t2062 = getelementptr i8, ptr %t2020, i32 41
  store i8 69, ptr %t2062
  %t2063 = getelementptr i8, ptr %t2020, i32 42
  store i8 67, ptr %t2063
  %t2064 = getelementptr i8, ptr %t2020, i32 43
  store i8 79, ptr %t2064
  %t2065 = getelementptr i8, ptr %t2020, i32 44
  store i8 82, ptr %t2065
  %t2066 = getelementptr i8, ptr %t2020, i32 45
  store i8 68, ptr %t2066
  %t2067 = getelementptr i8, ptr %t2020, i32 46
  store i8 32, ptr %t2067
  %t2068 = call i32 @col6forge_char_compare(ptr %t7, i32 47, ptr %t2020, i32 47)
  %t2069 = icmp ne i32 %t2068, 0
  br i1 %t2069, label %if_then182, label %bb239
if_then182:
  br label %L41231
bb239:
  %t2070 = load i32, ptr %t55
  %t2071 = load i32, ptr %t58
  %t2072 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2073 = alloca i32, i32 1
  %t2074 = getelementptr i32, ptr %t2073, i32 0
  store i32 %t2071, ptr %t2074
  %t2075 = alloca ptr, i32 1
  %t2076 = getelementptr ptr, ptr %t2075, i32 0
  store ptr %t2074, ptr %t2076
  %t2077 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2070, ptr %t2072, ptr %t2075, ptr %t2077, i32 1, i32 0)
  br label %bb240
bb240:
  %t2078 = load i32, ptr %t45
  %t2079 = add i32 %t2078, 1
  store i32 %t2079, ptr %t45
  br label %L33420
L33410:
  %t2080 = load i32, ptr %t55
  %t2081 = load i32, ptr %t58
  %t2082 = load i32, ptr %t58
  %t2083 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2084 = alloca i32, i32 3
  %t2085 = getelementptr i32, ptr %t2084, i32 0
  store i32 %t2082, ptr %t2085
  %t2086 = getelementptr i32, ptr %t2084, i32 1
  store i32 31, ptr %t2086
  %t2087 = getelementptr i32, ptr %t2084, i32 2
  store i32 31, ptr %t2087
  %t2088 = alloca ptr, i32 4
  %t2089 = getelementptr ptr, ptr %t2088, i32 0
  store ptr %t2085, ptr %t2089
  %t2090 = getelementptr ptr, ptr %t2088, i32 1
  store ptr %t2086, ptr %t2090
  %t2091 = getelementptr ptr, ptr %t2088, i32 2
  store ptr %t2087, ptr %t2091
  %t2092 = getelementptr ptr, ptr %t2088, i32 3
  store ptr %t19, ptr %t2092
  %t2093 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2080, ptr %t2083, ptr %t2088, ptr %t2093, i32 4, i32 0)
  br label %bb243
bb243:
  %t2094 = load i32, ptr %t46
  %t2095 = add i32 %t2094, 1
  store i32 %t2095, ptr %t46
  br label %L33420
L33420:
  store i32 18, ptr %t58
  br label %bb245
bb245:
  store i32 1, ptr %t59
  %t2096 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2096, i32 450, i32 7)
  %t2097 = load i32, ptr %t56
  %t2098 = load i32, ptr %t59
  %t2099 = getelementptr [35 x i8], ptr @str31, i32 0, i32 0
  %t2100 = alloca ptr, i32 7
  %t2101 = getelementptr ptr, ptr %t2100, i32 0
  store ptr %t60, ptr %t2101
  %t2102 = getelementptr ptr, ptr %t2100, i32 1
  store ptr %t61, ptr %t2102
  %t2103 = getelementptr ptr, ptr %t2100, i32 2
  store ptr %t62, ptr %t2103
  %t2104 = getelementptr ptr, ptr %t2100, i32 3
  store ptr %t28, ptr %t2104
  %t2105 = getelementptr ptr, ptr %t2100, i32 4
  store ptr %t23, ptr %t2105
  %t2106 = getelementptr ptr, ptr %t2100, i32 5
  store ptr %t2, ptr %t2106
  %t2107 = getelementptr ptr, ptr %t2100, i32 6
  store ptr %t7, ptr %t2107
  %t2108 = getelementptr [8 x i8], ptr @str32, i32 0, i32 0
  %t2109 = call i32 @col6forge_read_direct_internal_core(i32 %t2097, i32 %t2098, i32 120, ptr %t2099, ptr %t2100, ptr %t2108, i32 7, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t2110 = icmp sgt i32 0, 0
  br i1 %t2110, label %L33430, label %iochk183
iochk183:
  br label %bb247
bb247:
  store i32 10, ptr %t63
  br label %L33220
L33430:
  %t2111 = load i32, ptr %t55
  %t2112 = load i32, ptr %t58
  %t2113 = load i32, ptr %t58
  %t2114 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2115 = alloca i32, i32 3
  %t2116 = getelementptr i32, ptr %t2115, i32 0
  store i32 %t2113, ptr %t2116
  %t2117 = getelementptr i32, ptr %t2115, i32 1
  store i32 31, ptr %t2117
  %t2118 = getelementptr i32, ptr %t2115, i32 2
  store i32 31, ptr %t2118
  %t2119 = alloca ptr, i32 4
  %t2120 = getelementptr ptr, ptr %t2119, i32 0
  store ptr %t2116, ptr %t2120
  %t2121 = getelementptr ptr, ptr %t2119, i32 1
  store ptr %t2117, ptr %t2121
  %t2122 = getelementptr ptr, ptr %t2119, i32 2
  store ptr %t2118, ptr %t2122
  %t2123 = getelementptr ptr, ptr %t2119, i32 3
  store ptr %t17, ptr %t2123
  %t2124 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2111, ptr %t2114, ptr %t2119, ptr %t2124, i32 4, i32 0)
  br label %bb250
bb250:
  %t2125 = load i32, ptr %t46
  %t2126 = add i32 %t2125, 1
  store i32 %t2126, ptr %t46
  br label %L33440
L33440:
  store i32 19, ptr %t58
  br label %L41258
L41258:
  store i32 4, ptr %t59
  br label %bb253
bb253:
  %t2127 = load i32, ptr %t59
  %t2128 = add i32 %t2127, 1
  store i32 %t2128, ptr %t60
  %t2129 = load i32, ptr %t59
  %t2130 = sext i32 %t2129 to i64
  %t2131 = sub i64 %t2130, 1
  %t2132 = mul i64 %t2131, 1
  %t2133 = add i64 0, %t2132
  %t2134 = getelementptr float, ptr %t0, i64 %t2133
  %t2135 = load float, ptr %t2134
  store float %t2135, ptr %t61
  %t2136 = load i32, ptr %t59
  %t2137 = add i32 %t2136, 1
  %t2138 = sext i32 %t2137 to i64
  %t2139 = sub i64 %t2138, 1
  %t2140 = mul i64 %t2139, 1
  %t2141 = add i64 0, %t2140
  %t2142 = getelementptr float, ptr %t0, i64 %t2141
  %t2143 = load float, ptr %t2142
  store float %t2143, ptr %t62
  %t2144 = load i32, ptr %t59
  %t2145 = sext i32 %t2144 to i64
  %t2146 = sub i64 %t2145, 1
  %t2147 = mul i64 %t2146, 1
  %t2148 = add i64 0, %t2147
  %t2149 = getelementptr float, ptr %t0, i64 %t2148
  %t2150 = load float, ptr %t2149
  %t2151 = fadd float %t2150, 2.3399999141693115e0
  store float %t2151, ptr %t68
  %t2152 = load i32, ptr %t59
  %t2153 = sext i32 %t2152 to i64
  %t2154 = sub i64 %t2153, 1
  %t2155 = mul i64 %t2154, 1
  %t2156 = add i64 0, %t2155
  %t2157 = getelementptr double, ptr %t32, i64 %t2156
  %t2158 = load double, ptr %t2157
  store double %t2158, ptr %t28
  %t2159 = load i32, ptr %t56
  %t2160 = call i32 @col6forge_stream_rec_guard(i32 %t2159)
  %t2161 = load i32, ptr %t56
  %t2162 = load i32, ptr %t59
  %t2163 = load i32, ptr %t60
  %t2164 = load float, ptr %t61
  %t2165 = load float, ptr %t62
  %t2166 = load float, ptr %t68
  %t2167 = load double, ptr %t28
  %t2168 = call ptr @col6forge_fmt_i(i32 5, i32 3, i32 0, i32 %t2163)
  %t2169 = fpext float %t2164 to double
  %t2170 = call ptr @col6forge_fmt_f(i32 10, i32 5, i32 0, double %t2169)
  %t2171 = fpext float %t2165 to double
  %t2172 = call ptr @col6forge_fmt_e(i32 14, i32 6, i32 0, i32 0, i32 0, double %t2171)
  %t2173 = fpext float %t2166 to double
  %t2174 = call ptr @col6forge_fmt_e(i32 20, i32 1, i32 4, i32 0, i32 0, double %t2173)
  %t2175 = call ptr @col6forge_fmt_d(i32 14, i32 8, i32 0, i32 0, i32 0, double %t2167)
  %t2176 = getelementptr [14 x i8], ptr @str48, i32 0, i32 0
  %t2177 = alloca i32, i32 1
  %t2178 = getelementptr i32, ptr %t2177, i32 0
  store i32 %t2162, ptr %t2178
  %t2179 = alloca ptr, i32 6
  %t2180 = getelementptr ptr, ptr %t2179, i32 0
  store ptr %t2178, ptr %t2180
  %t2181 = getelementptr ptr, ptr %t2179, i32 1
  store ptr %t2168, ptr %t2181
  %t2182 = getelementptr ptr, ptr %t2179, i32 2
  store ptr %t2170, ptr %t2182
  %t2183 = getelementptr ptr, ptr %t2179, i32 3
  store ptr %t2172, ptr %t2183
  %t2184 = getelementptr ptr, ptr %t2179, i32 4
  store ptr %t2174, ptr %t2184
  %t2185 = getelementptr ptr, ptr %t2179, i32 5
  store ptr %t2175, ptr %t2185
  %t2186 = getelementptr [7 x i8], ptr @str49, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t2161, i32 4, i32 120, ptr %t2176, ptr %t2179, ptr %t2186, i32 6)
  br label %L41259
L41259:
  br label %bb260
bb260:
  %t2187 = load i32, ptr %t55
  %t2188 = load i32, ptr %t58
  %t2189 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2190 = alloca i32, i32 1
  %t2191 = getelementptr i32, ptr %t2190, i32 0
  store i32 %t2188, ptr %t2191
  %t2192 = alloca ptr, i32 1
  %t2193 = getelementptr ptr, ptr %t2192, i32 0
  store ptr %t2191, ptr %t2193
  %t2194 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2187, ptr %t2189, ptr %t2192, ptr %t2194, i32 1, i32 0)
  br label %bb261
bb261:
  %t2195 = load i32, ptr %t45
  %t2196 = add i32 %t2195, 1
  store i32 %t2196, ptr %t45
  br label %L33460
L33450:
  %t2197 = load i32, ptr %t55
  %t2198 = load i32, ptr %t58
  %t2199 = load i32, ptr %t58
  %t2200 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2201 = alloca i32, i32 3
  %t2202 = getelementptr i32, ptr %t2201, i32 0
  store i32 %t2199, ptr %t2202
  %t2203 = getelementptr i32, ptr %t2201, i32 1
  store i32 31, ptr %t2203
  %t2204 = getelementptr i32, ptr %t2201, i32 2
  store i32 31, ptr %t2204
  %t2205 = alloca ptr, i32 4
  %t2206 = getelementptr ptr, ptr %t2205, i32 0
  store ptr %t2202, ptr %t2206
  %t2207 = getelementptr ptr, ptr %t2205, i32 1
  store ptr %t2203, ptr %t2207
  %t2208 = getelementptr ptr, ptr %t2205, i32 2
  store ptr %t2204, ptr %t2208
  %t2209 = getelementptr ptr, ptr %t2205, i32 3
  store ptr %t20, ptr %t2209
  %t2210 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2197, ptr %t2200, ptr %t2205, ptr %t2210, i32 4, i32 0)
  br label %bb264
bb264:
  %t2211 = load i32, ptr %t46
  %t2212 = add i32 %t2211, 1
  store i32 %t2212, ptr %t46
  br label %L33460
L33460:
  store i32 20, ptr %t58
  br label %bb266
bb266:
  store i32 1, ptr %t59
  %t2213 = alloca i8
  %t2214 = getelementptr i8, ptr %t2213, i32 0
  store i8 65, ptr %t2214
  %t2215 = alloca i32
  store i32 0, ptr %t2215
  br label %str_loop_cond184
str_loop_cond184:
  %t2216 = load i32, ptr %t2215
  %t2217 = icmp slt i32 %t2216, 1
  br i1 %t2217, label %str_loop_body185, label %str_loop_end189
str_loop_body185:
  %t2218 = icmp slt i32 %t2216, 1
  br i1 %t2218, label %str_copy186, label %str_pad187
str_copy186:
  %t2219 = getelementptr i8, ptr %t2213, i32 %t2216
  %t2220 = load i8, ptr %t2219
  %t2221 = getelementptr i8, ptr %t14, i32 %t2216
  store i8 %t2220, ptr %t2221
  br label %str_loop_inc188
str_pad187:
  %t2222 = getelementptr i8, ptr %t14, i32 %t2216
  store i8 32, ptr %t2222
  br label %str_loop_inc188
str_loop_inc188:
  %t2223 = add i32 %t2216, 1
  store i32 %t2223, ptr %t2215
  br label %str_loop_cond184
str_loop_end189:
  %t2224 = load i32, ptr %t59
  %t2225 = sext i32 %t2224 to i64
  %t2226 = sub i64 %t2225, 1
  %t2227 = mul i64 %t2226, 1
  %t2228 = add i64 0, %t2227
  %t2229 = mul i64 %t2228, 20
  %t2230 = getelementptr i8, ptr %t5, i64 %t2229
  %t2231 = sext i32 1 to i64
  %t2232 = sext i32 4 to i64
  %t2233 = sext i32 1 to i64
  %t2234 = sub i64 %t2231, %t2233
  %t2235 = getelementptr i8, ptr %t2230, i64 %t2234
  %t2236 = sub i64 %t2232, %t2231
  %t2237 = sext i32 1 to i64
  %t2238 = add i64 %t2236, %t2237
  %t2239 = icmp slt i64 %t2238, -2147483648
  %t2240 = icmp sgt i64 %t2238, 2147483647
  %t2241 = or i1 %t2239, %t2240
  br i1 %t2241, label %i32_narrow_fail190, label %i32_narrow_ok191
i32_narrow_fail190:
  call void @llvm.trap()
  unreachable
i32_narrow_ok191:
  %t2242 = trunc i64 %t2238 to i32
  %t2243 = alloca i32
  store i32 0, ptr %t2243
  br label %str_loop_cond192
str_loop_cond192:
  %t2244 = load i32, ptr %t2243
  %t2245 = icmp slt i32 %t2244, 4
  br i1 %t2245, label %str_loop_body193, label %str_loop_end197
str_loop_body193:
  %t2246 = icmp slt i32 %t2244, %t2242
  br i1 %t2246, label %str_copy194, label %str_pad195
str_copy194:
  %t2247 = getelementptr i8, ptr %t2235, i32 %t2244
  %t2248 = load i8, ptr %t2247
  %t2249 = getelementptr i8, ptr %t15, i32 %t2244
  store i8 %t2248, ptr %t2249
  br label %str_loop_inc196
str_pad195:
  %t2250 = getelementptr i8, ptr %t15, i32 %t2244
  store i8 32, ptr %t2250
  br label %str_loop_inc196
str_loop_inc196:
  %t2251 = add i32 %t2244, 1
  store i32 %t2251, ptr %t2243
  br label %str_loop_cond192
str_loop_end197:
  %t2252 = load i32, ptr %t59
  %t2253 = sext i32 %t2252 to i64
  %t2254 = sub i64 %t2253, 1
  %t2255 = mul i64 %t2254, 1
  %t2256 = add i64 0, %t2255
  %t2257 = getelementptr i32, ptr %t26, i64 %t2256
  %t2258 = load i32, ptr %t2257
  %t2259 = trunc i32 %t2258 to i1
  %t2260 = zext i1 %t2259 to i32
  store i32 %t2260, ptr %t23
  %t2261 = load i32, ptr %t59
  %t2262 = sext i32 %t2261 to i64
  %t2263 = sub i64 %t2262, 1
  %t2264 = mul i64 %t2263, 1
  %t2265 = add i64 0, %t2264
  %t2266 = getelementptr double, ptr %t32, i64 %t2265
  %t2267 = load double, ptr %t2266
  store double %t2267, ptr %t28
  %t2268 = load i32, ptr %t59
  %t2269 = sext i32 %t2268 to i64
  %t2270 = sub i64 %t2269, 1
  %t2271 = mul i64 %t2270, 1
  %t2272 = add i64 0, %t2271
  %t2273 = getelementptr double, ptr %t32, i64 %t2272
  %t2274 = load double, ptr %t2273
  %t2275 = fadd double %t2274, 3.234e2
  store double %t2275, ptr %t29
  %t2276 = load i32, ptr %t56
  %t2277 = call i32 @col6forge_stream_rec_guard(i32 %t2276)
  %t2278 = load i32, ptr %t56
  %t2279 = load double, ptr %t28
  %t2280 = load double, ptr %t29
  %t2281 = load i32, ptr %t23
  %t2282 = trunc i32 %t2281 to i1
  %t2283 = call ptr @col6forge_fmt_g(i32 14, i32 8, i32 0, i32 0, i32 0, double %t2279)
  %t2284 = call ptr @col6forge_fmt_g(i32 20, i32 2, i32 4, i32 0, i32 0, double %t2280)
  %t2285 = select i1 %t2282, i32 84, i32 70
  %t2286 = getelementptr [70 x i8], ptr @str50, i32 0, i32 0
  %t2287 = alloca i32, i32 5
  %t2288 = getelementptr i32, ptr %t2287, i32 0
  store i32 %t2285, ptr %t2288
  %t2289 = getelementptr i32, ptr %t2287, i32 1
  store i32 1, ptr %t2289
  %t2290 = getelementptr i32, ptr %t2287, i32 2
  store i32 1, ptr %t2290
  %t2291 = getelementptr i32, ptr %t2287, i32 3
  store i32 4, ptr %t2291
  %t2292 = getelementptr i32, ptr %t2287, i32 4
  store i32 4, ptr %t2292
  %t2293 = alloca ptr, i32 9
  %t2294 = getelementptr ptr, ptr %t2293, i32 0
  store ptr %t2283, ptr %t2294
  %t2295 = getelementptr ptr, ptr %t2293, i32 1
  store ptr %t2284, ptr %t2295
  %t2296 = getelementptr ptr, ptr %t2293, i32 2
  store ptr %t2288, ptr %t2296
  %t2297 = getelementptr ptr, ptr %t2293, i32 3
  store ptr %t2289, ptr %t2297
  %t2298 = getelementptr ptr, ptr %t2293, i32 4
  store ptr %t2290, ptr %t2298
  %t2299 = getelementptr ptr, ptr %t2293, i32 5
  store ptr %t14, ptr %t2299
  %t2300 = getelementptr ptr, ptr %t2293, i32 6
  store ptr %t2291, ptr %t2300
  %t2301 = getelementptr ptr, ptr %t2293, i32 7
  store ptr %t2292, ptr %t2301
  %t2302 = getelementptr ptr, ptr %t2293, i32 8
  store ptr %t15, ptr %t2302
  %t2303 = getelementptr [10 x i8], ptr @str51, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t2278, i32 1, i32 120, ptr %t2286, ptr %t2293, ptr %t2303, i32 9)
  br label %L41260
L41260:
  br label %bb274
bb274:
  %t2304 = load i32, ptr %t55
  %t2305 = load i32, ptr %t58
  %t2306 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2307 = alloca i32, i32 1
  %t2308 = getelementptr i32, ptr %t2307, i32 0
  store i32 %t2305, ptr %t2308
  %t2309 = alloca ptr, i32 1
  %t2310 = getelementptr ptr, ptr %t2309, i32 0
  store ptr %t2308, ptr %t2310
  %t2311 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2304, ptr %t2306, ptr %t2309, ptr %t2311, i32 1, i32 0)
  br label %bb275
bb275:
  %t2312 = load i32, ptr %t45
  %t2313 = add i32 %t2312, 1
  store i32 %t2313, ptr %t45
  br label %L33480
L33470:
  %t2314 = load i32, ptr %t55
  %t2315 = load i32, ptr %t58
  %t2316 = load i32, ptr %t58
  %t2317 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2318 = alloca i32, i32 3
  %t2319 = getelementptr i32, ptr %t2318, i32 0
  store i32 %t2316, ptr %t2319
  %t2320 = getelementptr i32, ptr %t2318, i32 1
  store i32 31, ptr %t2320
  %t2321 = getelementptr i32, ptr %t2318, i32 2
  store i32 31, ptr %t2321
  %t2322 = alloca ptr, i32 4
  %t2323 = getelementptr ptr, ptr %t2322, i32 0
  store ptr %t2319, ptr %t2323
  %t2324 = getelementptr ptr, ptr %t2322, i32 1
  store ptr %t2320, ptr %t2324
  %t2325 = getelementptr ptr, ptr %t2322, i32 2
  store ptr %t2321, ptr %t2325
  %t2326 = getelementptr ptr, ptr %t2322, i32 3
  store ptr %t17, ptr %t2326
  %t2327 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2314, ptr %t2317, ptr %t2322, ptr %t2327, i32 4, i32 0)
  br label %bb278
bb278:
  %t2328 = load i32, ptr %t46
  %t2329 = add i32 %t2328, 1
  store i32 %t2329, ptr %t46
  br label %L33480
L33480:
  store i32 21, ptr %t58
  br label %bb280
bb280:
  store i32 5, ptr %t59
  %t2330 = load i32, ptr %t59
  %t2331 = sub i32 %t2330, 1
  %t2332 = sext i32 %t2331 to i64
  %t2333 = sub i64 %t2332, 1
  %t2334 = mul i64 %t2333, 1
  %t2335 = add i64 0, %t2334
  %t2336 = getelementptr float, ptr %t0, i64 %t2335
  %t2337 = load float, ptr %t2336
  store float %t2337, ptr %t62
  %t2338 = sext i32 4 to i64
  %t2339 = sub i64 %t2338, 1
  %t2340 = mul i64 %t2339, 1
  %t2341 = add i64 0, %t2340
  %t2342 = getelementptr double, ptr %t33, i64 %t2341
  %t2343 = load double, ptr %t2342
  store double %t2343, ptr %t28
  %t2344 = load i32, ptr %t56
  %t2345 = call i32 @col6forge_stream_rec_guard(i32 %t2344)
  %t2346 = load i32, ptr %t56
  %t2347 = load i32, ptr %t59
  %t2348 = load float, ptr %t62
  %t2349 = load i32, ptr %t59
  %t2350 = load double, ptr %t28
  %t2351 = fpext float %t2348 to double
  %t2352 = call ptr @col6forge_fmt_f(i32 10, i32 5, i32 0, double %t2351)
  %t2353 = call ptr @col6forge_fmt_e(i32 14, i32 6, i32 2, i32 3, i32 0, double %t2350)
  %t2354 = getelementptr [12 x i8], ptr @str52, i32 0, i32 0
  %t2355 = alloca i32, i32 2
  %t2356 = getelementptr i32, ptr %t2355, i32 0
  store i32 %t2347, ptr %t2356
  %t2357 = getelementptr i32, ptr %t2355, i32 1
  store i32 %t2349, ptr %t2357
  %t2358 = alloca ptr, i32 4
  %t2359 = getelementptr ptr, ptr %t2358, i32 0
  store ptr %t2356, ptr %t2359
  %t2360 = getelementptr ptr, ptr %t2358, i32 1
  store ptr %t2352, ptr %t2360
  %t2361 = getelementptr ptr, ptr %t2358, i32 2
  store ptr %t2357, ptr %t2361
  %t2362 = getelementptr ptr, ptr %t2358, i32 3
  store ptr %t2353, ptr %t2362
  %t2363 = getelementptr [5 x i8], ptr @str53, i32 0, i32 0
  call i32 @col6forge_write_direct_internal_v(i32 %t2346, i32 5, i32 120, ptr %t2354, ptr %t2358, ptr %t2363, i32 4)
  br label %L41261
L41261:
  br label %bb285
bb285:
  %t2364 = load i32, ptr %t55
  %t2365 = load i32, ptr %t58
  %t2366 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2367 = alloca i32, i32 1
  %t2368 = getelementptr i32, ptr %t2367, i32 0
  store i32 %t2365, ptr %t2368
  %t2369 = alloca ptr, i32 1
  %t2370 = getelementptr ptr, ptr %t2369, i32 0
  store ptr %t2368, ptr %t2370
  %t2371 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2364, ptr %t2366, ptr %t2369, ptr %t2371, i32 1, i32 0)
  br label %bb286
bb286:
  %t2372 = load i32, ptr %t45
  %t2373 = add i32 %t2372, 1
  store i32 %t2373, ptr %t45
  br label %L33500
L33490:
  %t2374 = load i32, ptr %t55
  %t2375 = load i32, ptr %t58
  %t2376 = load i32, ptr %t58
  %t2377 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2378 = alloca i32, i32 3
  %t2379 = getelementptr i32, ptr %t2378, i32 0
  store i32 %t2376, ptr %t2379
  %t2380 = getelementptr i32, ptr %t2378, i32 1
  store i32 31, ptr %t2380
  %t2381 = getelementptr i32, ptr %t2378, i32 2
  store i32 31, ptr %t2381
  %t2382 = alloca ptr, i32 4
  %t2383 = getelementptr ptr, ptr %t2382, i32 0
  store ptr %t2379, ptr %t2383
  %t2384 = getelementptr ptr, ptr %t2382, i32 1
  store ptr %t2380, ptr %t2384
  %t2385 = getelementptr ptr, ptr %t2382, i32 2
  store ptr %t2381, ptr %t2385
  %t2386 = getelementptr ptr, ptr %t2382, i32 3
  store ptr %t21, ptr %t2386
  %t2387 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2374, ptr %t2377, ptr %t2382, ptr %t2387, i32 4, i32 0)
  br label %bb289
bb289:
  %t2388 = load i32, ptr %t46
  %t2389 = add i32 %t2388, 1
  store i32 %t2389, ptr %t46
  br label %L33500
L33500:
  %t2390 = load i32, ptr %t56
  %t2391 = call i32 @col6forge_close_ex(i32 %t2390, ptr null, i32 0)
  br label %bb291
bb291:
  %t2392 = load i32, ptr %t56
  %t2393 = getelementptr [7 x i8], ptr @str13, i32 0, i32 0
  %t2394 = getelementptr [10 x i8], ptr @str14, i32 0, i32 0
  %t2395 = getelementptr [4 x i8], ptr @str43, i32 0, i32 0
  %t2396 = call i32 @col6forge_open_ex(i32 %t2392, ptr %t34, i32 15, ptr %t2393, i32 6, ptr %t2394, i32 9, ptr null, i32 0, ptr %t2395, i32 3, i32 120, i32 1)
  br label %bb292
bb292:
  store i32 22, ptr %t58
  store i32 1, ptr %t59
  %t2397 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2397, i32 523, i32 7)
  %t2398 = load i32, ptr %t56
  %t2399 = load i32, ptr %t59
  %t2400 = getelementptr [25 x i8], ptr @str54, i32 0, i32 0
  %t2401 = alloca ptr, i32 6
  %t2402 = getelementptr ptr, ptr %t2401, i32 0
  store ptr %t28, ptr %t2402
  %t2403 = getelementptr ptr, ptr %t2401, i32 1
  store ptr %t2, ptr %t2403
  %t2404 = getelementptr ptr, ptr %t2401, i32 2
  store ptr %t23, ptr %t2404
  %t2405 = getelementptr ptr, ptr %t2401, i32 3
  store ptr %t14, ptr %t2405
  %t2406 = getelementptr ptr, ptr %t2401, i32 4
  store ptr %t15, ptr %t2406
  %t2407 = getelementptr ptr, ptr %t2401, i32 5
  store ptr %t11, ptr %t2407
  %t2408 = getelementptr [7 x i8], ptr @str55, i32 0, i32 0
  %t2409 = call i32 @col6forge_read_direct_internal_core(i32 %t2398, i32 %t2399, i32 120, ptr %t2400, ptr %t2401, ptr %t2408, i32 6, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t2410 = icmp sgt i32 0, 0
  br i1 %t2410, label %L33510, label %iochk198
iochk198:
  br label %L41262
L41262:
  br label %bb296
bb296:
  store i32 1, ptr %t63
  %t2411 = load double, ptr %t28
  %t2412 = load i32, ptr %t59
  %t2413 = sext i32 %t2412 to i64
  %t2414 = sub i64 %t2413, 1
  %t2415 = mul i64 %t2414, 1
  %t2416 = add i64 0, %t2415
  %t2417 = getelementptr double, ptr %t32, i64 %t2416
  %t2418 = load double, ptr %t2417
  %t2419 = load double, ptr %t30
  %t2420 = fsub double %t2418, %t2419
  %t2421 = fcmp olt double %t2411, %t2420
  %t2422 = load double, ptr %t28
  %t2423 = load i32, ptr %t59
  %t2424 = sext i32 %t2423 to i64
  %t2425 = sub i64 %t2424, 1
  %t2426 = mul i64 %t2425, 1
  %t2427 = add i64 0, %t2426
  %t2428 = getelementptr double, ptr %t32, i64 %t2427
  %t2429 = load double, ptr %t2428
  %t2430 = load double, ptr %t30
  %t2431 = fadd double %t2429, %t2430
  %t2432 = fcmp ogt double %t2422, %t2431
  %t2433 = or i1 %t2421, %t2432
  br i1 %t2433, label %if_then199, label %bb298
if_then199:
  br label %L41277
bb298:
  %t2434 = sext i32 12 to i64
  %t2435 = sext i32 20 to i64
  %t2436 = sext i32 1 to i64
  %t2437 = sub i64 %t2434, %t2436
  %t2438 = getelementptr i8, ptr %t2, i64 %t2437
  %t2439 = sub i64 %t2435, %t2434
  %t2440 = sext i32 1 to i64
  %t2441 = add i64 %t2439, %t2440
  %t2442 = alloca i8, i32 9
  %t2443 = getelementptr i8, ptr %t2442, i32 0
  store i8 46, ptr %t2443
  %t2444 = getelementptr i8, ptr %t2442, i32 1
  store i8 51, ptr %t2444
  %t2445 = getelementptr i8, ptr %t2442, i32 2
  store i8 52, ptr %t2445
  %t2446 = getelementptr i8, ptr %t2442, i32 3
  store i8 69, ptr %t2446
  %t2447 = getelementptr i8, ptr %t2442, i32 4
  store i8 43, ptr %t2447
  %t2448 = getelementptr i8, ptr %t2442, i32 5
  store i8 48, ptr %t2448
  %t2449 = getelementptr i8, ptr %t2442, i32 6
  store i8 48, ptr %t2449
  %t2450 = getelementptr i8, ptr %t2442, i32 7
  store i8 48, ptr %t2450
  %t2451 = getelementptr i8, ptr %t2442, i32 8
  store i8 51, ptr %t2451
  %t2452 = icmp slt i64 %t2441, -2147483648
  %t2453 = icmp sgt i64 %t2441, 2147483647
  %t2454 = or i1 %t2452, %t2453
  br i1 %t2454, label %i32_narrow_fail200, label %i32_narrow_ok201
i32_narrow_fail200:
  call void @llvm.trap()
  unreachable
i32_narrow_ok201:
  %t2455 = trunc i64 %t2441 to i32
  %t2456 = call i32 @col6forge_char_compare(ptr %t2438, i32 %t2455, ptr %t2442, i32 9)
  %t2457 = icmp ne i32 %t2456, 0
  br i1 %t2457, label %if_then202, label %bb299
if_then202:
  br label %L41279
bb299:
  %t2458 = alloca i8
  %t2459 = getelementptr i8, ptr %t2458, i32 0
  store i8 65, ptr %t2459
  %t2460 = call i32 @col6forge_char_compare(ptr %t14, i32 1, ptr %t2458, i32 1)
  %t2461 = icmp ne i32 %t2460, 0
  %t2462 = load i32, ptr %t59
  %t2463 = sext i32 %t2462 to i64
  %t2464 = sub i64 %t2463, 1
  %t2465 = mul i64 %t2464, 1
  %t2466 = add i64 0, %t2465
  %t2467 = mul i64 %t2466, 20
  %t2468 = getelementptr i8, ptr %t5, i64 %t2467
  %t2469 = sext i32 1 to i64
  %t2470 = sext i32 4 to i64
  %t2471 = sext i32 1 to i64
  %t2472 = sub i64 %t2469, %t2471
  %t2473 = getelementptr i8, ptr %t2468, i64 %t2472
  %t2474 = sub i64 %t2470, %t2469
  %t2475 = sext i32 1 to i64
  %t2476 = add i64 %t2474, %t2475
  %t2477 = icmp slt i64 %t2476, -2147483648
  %t2478 = icmp sgt i64 %t2476, 2147483647
  %t2479 = or i1 %t2477, %t2478
  br i1 %t2479, label %i32_narrow_fail203, label %i32_narrow_ok204
i32_narrow_fail203:
  call void @llvm.trap()
  unreachable
i32_narrow_ok204:
  %t2480 = trunc i64 %t2476 to i32
  %t2481 = call i32 @col6forge_char_compare(ptr %t15, i32 4, ptr %t2473, i32 %t2480)
  %t2482 = icmp ne i32 %t2481, 0
  %t2483 = or i1 %t2461, %t2482
  %t2484 = alloca i8, i32 11
  %t2485 = getelementptr i8, ptr %t2484, i32 0
  store i8 84, ptr %t2485
  %t2486 = getelementptr i8, ptr %t2484, i32 1
  store i8 83, ptr %t2486
  %t2487 = getelementptr i8, ptr %t2484, i32 2
  store i8 65, ptr %t2487
  %t2488 = getelementptr i8, ptr %t2484, i32 3
  store i8 76, ptr %t2488
  %t2489 = getelementptr i8, ptr %t2484, i32 4
  store i8 32, ptr %t2489
  %t2490 = getelementptr i8, ptr %t2484, i32 5
  store i8 68, ptr %t2490
  %t2491 = getelementptr i8, ptr %t2484, i32 6
  store i8 82, ptr %t2491
  %t2492 = getelementptr i8, ptr %t2484, i32 7
  store i8 79, ptr %t2492
  %t2493 = getelementptr i8, ptr %t2484, i32 8
  store i8 67, ptr %t2493
  %t2494 = getelementptr i8, ptr %t2484, i32 9
  store i8 69, ptr %t2494
  %t2495 = getelementptr i8, ptr %t2484, i32 10
  store i8 82, ptr %t2495
  %t2496 = call i32 @col6forge_char_compare(ptr %t11, i32 12, ptr %t2484, i32 11)
  %t2497 = icmp ne i32 %t2496, 0
  %t2498 = or i1 %t2483, %t2497
  br i1 %t2498, label %if_then205, label %bb300
if_then205:
  br label %L41279
bb300:
  %t2499 = load i32, ptr %t55
  %t2500 = load i32, ptr %t58
  %t2501 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2502 = alloca i32, i32 1
  %t2503 = getelementptr i32, ptr %t2502, i32 0
  store i32 %t2500, ptr %t2503
  %t2504 = alloca ptr, i32 1
  %t2505 = getelementptr ptr, ptr %t2504, i32 0
  store ptr %t2503, ptr %t2505
  %t2506 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2499, ptr %t2501, ptr %t2504, ptr %t2506, i32 1, i32 0)
  br label %bb301
bb301:
  %t2507 = load i32, ptr %t45
  %t2508 = add i32 %t2507, 1
  store i32 %t2508, ptr %t45
  br label %L33520
L33510:
  %t2509 = load i32, ptr %t55
  %t2510 = load i32, ptr %t58
  %t2511 = load i32, ptr %t58
  %t2512 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2513 = alloca i32, i32 3
  %t2514 = getelementptr i32, ptr %t2513, i32 0
  store i32 %t2511, ptr %t2514
  %t2515 = getelementptr i32, ptr %t2513, i32 1
  store i32 31, ptr %t2515
  %t2516 = getelementptr i32, ptr %t2513, i32 2
  store i32 31, ptr %t2516
  %t2517 = alloca ptr, i32 4
  %t2518 = getelementptr ptr, ptr %t2517, i32 0
  store ptr %t2514, ptr %t2518
  %t2519 = getelementptr ptr, ptr %t2517, i32 1
  store ptr %t2515, ptr %t2519
  %t2520 = getelementptr ptr, ptr %t2517, i32 2
  store ptr %t2516, ptr %t2520
  %t2521 = getelementptr ptr, ptr %t2517, i32 3
  store ptr %t17, ptr %t2521
  %t2522 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2509, ptr %t2512, ptr %t2517, ptr %t2522, i32 4, i32 0)
  br label %bb304
bb304:
  %t2523 = load i32, ptr %t46
  %t2524 = add i32 %t2523, 1
  store i32 %t2524, ptr %t46
  br label %L33520
L33520:
  store i32 23, ptr %t58
  br label %bb306
bb306:
  store i32 4, ptr %t59
  %t2525 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2525, i32 543, i32 7)
  %t2526 = load i32, ptr %t56
  %t2527 = load i32, ptr %t59
  %t2528 = getelementptr [30 x i8], ptr @str56, i32 0, i32 0
  %t2529 = alloca ptr, i32 6
  %t2530 = getelementptr ptr, ptr %t2529, i32 0
  store ptr %t60, ptr %t2530
  %t2531 = getelementptr ptr, ptr %t2529, i32 1
  store ptr %t2, ptr %t2531
  %t2532 = getelementptr ptr, ptr %t2529, i32 2
  store ptr %t61, ptr %t2532
  %t2533 = getelementptr ptr, ptr %t2529, i32 3
  store ptr %t62, ptr %t2533
  %t2534 = getelementptr ptr, ptr %t2529, i32 4
  store ptr %t3, ptr %t2534
  %t2535 = getelementptr ptr, ptr %t2529, i32 5
  store ptr %t28, ptr %t2535
  %t2536 = getelementptr [7 x i8], ptr @str57, i32 0, i32 0
  %t2537 = call i32 @col6forge_read_direct_internal_core(i32 %t2526, i32 %t2527, i32 120, ptr %t2528, ptr %t2529, ptr %t2536, i32 6, i32 0)
  %t2538 = getelementptr i8, ptr %t2, i32 5
  call void @llvm.memset.p0.i32(ptr %t2538, i8 32, i32 15, i1 false)
  call void @col6forge_clear_runtime_source_context()
  %t2539 = icmp sgt i32 0, 0
  br i1 %t2539, label %L33530, label %iochk206
iochk206:
  br label %L41266
L41266:
  br label %bb309
bb309:
  store i32 2, ptr %t63
  %t2540 = sext i32 3 to i64
  %t2541 = sext i32 5 to i64
  %t2542 = sext i32 1 to i64
  %t2543 = sub i64 %t2540, %t2542
  %t2544 = getelementptr i8, ptr %t2, i64 %t2543
  %t2545 = sub i64 %t2541, %t2540
  %t2546 = sext i32 1 to i64
  %t2547 = add i64 %t2545, %t2546
  %t2548 = alloca i8, i32 3
  %t2549 = getelementptr i8, ptr %t2548, i32 0
  store i8 48, ptr %t2549
  %t2550 = getelementptr i8, ptr %t2548, i32 1
  store i8 48, ptr %t2550
  %t2551 = getelementptr i8, ptr %t2548, i32 2
  store i8 53, ptr %t2551
  %t2552 = icmp slt i64 %t2547, -2147483648
  %t2553 = icmp sgt i64 %t2547, 2147483647
  %t2554 = or i1 %t2552, %t2553
  br i1 %t2554, label %i32_narrow_fail207, label %i32_narrow_ok208
i32_narrow_fail207:
  call void @llvm.trap()
  unreachable
i32_narrow_ok208:
  %t2555 = trunc i64 %t2547 to i32
  %t2556 = call i32 @col6forge_char_compare(ptr %t2544, i32 %t2555, ptr %t2548, i32 3)
  %t2557 = icmp ne i32 %t2556, 0
  br i1 %t2557, label %if_then209, label %bb311
if_then209:
  br label %L41293
bb311:
  %t2558 = load float, ptr %t61
  %t2559 = load i32, ptr %t59
  %t2560 = sext i32 %t2559 to i64
  %t2561 = sub i64 %t2560, 1
  %t2562 = mul i64 %t2561, 1
  %t2563 = add i64 0, %t2562
  %t2564 = getelementptr float, ptr %t0, i64 %t2563
  %t2565 = load float, ptr %t2564
  %t2566 = load float, ptr %t57
  %t2567 = fsub float %t2565, %t2566
  %t2568 = fcmp olt float %t2558, %t2567
  %t2569 = load float, ptr %t61
  %t2570 = load i32, ptr %t59
  %t2571 = sext i32 %t2570 to i64
  %t2572 = sub i64 %t2571, 1
  %t2573 = mul i64 %t2572, 1
  %t2574 = add i64 0, %t2573
  %t2575 = getelementptr float, ptr %t0, i64 %t2574
  %t2576 = load float, ptr %t2575
  %t2577 = load float, ptr %t57
  %t2578 = fadd float %t2576, %t2577
  %t2579 = fcmp ogt float %t2569, %t2578
  %t2580 = or i1 %t2568, %t2579
  %t2581 = load float, ptr %t62
  %t2582 = load i32, ptr %t59
  %t2583 = add i32 %t2582, 1
  %t2584 = sext i32 %t2583 to i64
  %t2585 = sub i64 %t2584, 1
  %t2586 = mul i64 %t2585, 1
  %t2587 = add i64 0, %t2586
  %t2588 = getelementptr float, ptr %t0, i64 %t2587
  %t2589 = load float, ptr %t2588
  %t2590 = load float, ptr %t57
  %t2591 = fsub float %t2589, %t2590
  %t2592 = fcmp olt float %t2581, %t2591
  %t2593 = load float, ptr %t62
  %t2594 = load i32, ptr %t59
  %t2595 = add i32 %t2594, 1
  %t2596 = sext i32 %t2595 to i64
  %t2597 = sub i64 %t2596, 1
  %t2598 = mul i64 %t2597, 1
  %t2599 = add i64 0, %t2598
  %t2600 = getelementptr float, ptr %t0, i64 %t2599
  %t2601 = load float, ptr %t2600
  %t2602 = load float, ptr %t57
  %t2603 = fadd float %t2601, %t2602
  %t2604 = fcmp ogt float %t2593, %t2603
  %t2605 = or i1 %t2592, %t2604
  %t2606 = or i1 %t2580, %t2605
  %t2607 = sext i32 13 to i64
  %t2608 = sext i32 20 to i64
  %t2609 = sext i32 1 to i64
  %t2610 = sub i64 %t2607, %t2609
  %t2611 = getelementptr i8, ptr %t3, i64 %t2610
  %t2612 = sub i64 %t2608, %t2607
  %t2613 = sext i32 1 to i64
  %t2614 = add i64 %t2612, %t2613
  %t2615 = alloca i8, i32 8
  %t2616 = getelementptr i8, ptr %t2615, i32 0
  store i8 46, ptr %t2616
  %t2617 = getelementptr i8, ptr %t2615, i32 1
  store i8 54, ptr %t2617
  %t2618 = getelementptr i8, ptr %t2615, i32 2
  store i8 69, ptr %t2618
  %t2619 = getelementptr i8, ptr %t2615, i32 3
  store i8 43, ptr %t2619
  %t2620 = getelementptr i8, ptr %t2615, i32 4
  store i8 48, ptr %t2620
  %t2621 = getelementptr i8, ptr %t2615, i32 5
  store i8 48, ptr %t2621
  %t2622 = getelementptr i8, ptr %t2615, i32 6
  store i8 48, ptr %t2622
  %t2623 = getelementptr i8, ptr %t2615, i32 7
  store i8 49, ptr %t2623
  %t2624 = icmp slt i64 %t2614, -2147483648
  %t2625 = icmp sgt i64 %t2614, 2147483647
  %t2626 = or i1 %t2624, %t2625
  br i1 %t2626, label %i32_narrow_fail210, label %i32_narrow_ok211
i32_narrow_fail210:
  call void @llvm.trap()
  unreachable
i32_narrow_ok211:
  %t2627 = trunc i64 %t2614 to i32
  %t2628 = call i32 @col6forge_char_compare(ptr %t2611, i32 %t2627, ptr %t2615, i32 8)
  %t2629 = icmp ne i32 %t2628, 0
  %t2630 = or i1 %t2606, %t2629
  br i1 %t2630, label %if_then212, label %bb312
if_then212:
  br label %L41293
bb312:
  %t2631 = load i32, ptr %t55
  %t2632 = load i32, ptr %t58
  %t2633 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2634 = alloca i32, i32 1
  %t2635 = getelementptr i32, ptr %t2634, i32 0
  store i32 %t2632, ptr %t2635
  %t2636 = alloca ptr, i32 1
  %t2637 = getelementptr ptr, ptr %t2636, i32 0
  store ptr %t2635, ptr %t2637
  %t2638 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2631, ptr %t2633, ptr %t2636, ptr %t2638, i32 1, i32 0)
  br label %bb313
bb313:
  %t2639 = load i32, ptr %t45
  %t2640 = add i32 %t2639, 1
  store i32 %t2640, ptr %t45
  br label %L33540
L33530:
  %t2641 = load i32, ptr %t55
  %t2642 = load i32, ptr %t58
  %t2643 = load i32, ptr %t58
  %t2644 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2645 = alloca i32, i32 3
  %t2646 = getelementptr i32, ptr %t2645, i32 0
  store i32 %t2643, ptr %t2646
  %t2647 = getelementptr i32, ptr %t2645, i32 1
  store i32 31, ptr %t2647
  %t2648 = getelementptr i32, ptr %t2645, i32 2
  store i32 31, ptr %t2648
  %t2649 = alloca ptr, i32 4
  %t2650 = getelementptr ptr, ptr %t2649, i32 0
  store ptr %t2646, ptr %t2650
  %t2651 = getelementptr ptr, ptr %t2649, i32 1
  store ptr %t2647, ptr %t2651
  %t2652 = getelementptr ptr, ptr %t2649, i32 2
  store ptr %t2648, ptr %t2652
  %t2653 = getelementptr ptr, ptr %t2649, i32 3
  store ptr %t20, ptr %t2653
  %t2654 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2641, ptr %t2644, ptr %t2649, ptr %t2654, i32 4, i32 0)
  br label %bb316
bb316:
  %t2655 = load i32, ptr %t46
  %t2656 = add i32 %t2655, 1
  store i32 %t2656, ptr %t46
  br label %L33540
L33540:
  store i32 24, ptr %t58
  br label %bb318
bb318:
  %t2657 = alloca i8
  %t2658 = getelementptr i8, ptr %t2657, i32 0
  store i8 32, ptr %t2658
  %t2659 = alloca i32
  store i32 0, ptr %t2659
  br label %str_loop_cond213
str_loop_cond213:
  %t2660 = load i32, ptr %t2659
  %t2661 = icmp slt i32 %t2660, 120
  br i1 %t2661, label %str_loop_body214, label %str_loop_end218
str_loop_body214:
  %t2662 = icmp slt i32 %t2660, 1
  br i1 %t2662, label %str_copy215, label %str_pad216
str_copy215:
  %t2663 = getelementptr i8, ptr %t2657, i32 %t2660
  %t2664 = load i8, ptr %t2663
  %t2665 = getelementptr i8, ptr %t13, i32 %t2660
  store i8 %t2664, ptr %t2665
  br label %str_loop_inc217
str_pad216:
  %t2666 = getelementptr i8, ptr %t13, i32 %t2660
  store i8 32, ptr %t2666
  br label %str_loop_inc217
str_loop_inc217:
  %t2667 = add i32 %t2660, 1
  store i32 %t2667, ptr %t2659
  br label %str_loop_cond213
str_loop_end218:
  store i32 2, ptr %t59
  %t2668 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2668, i32 563, i32 7)
  %t2669 = load i32, ptr %t56
  %t2670 = load i32, ptr %t59
  %t2671 = getelementptr [6 x i8], ptr @str58, i32 0, i32 0
  %t2672 = alloca ptr, i32 1
  %t2673 = getelementptr ptr, ptr %t2672, i32 0
  store ptr %t12, ptr %t2673
  %t2674 = getelementptr [2 x i8], ptr @str59, i32 0, i32 0
  %t2675 = call i32 @col6forge_read_direct_internal_core(i32 %t2669, i32 %t2670, i32 120, ptr %t2671, ptr %t2672, ptr %t2674, i32 1, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t2676 = icmp sgt i32 0, 0
  br i1 %t2676, label %L33550, label %iochk219
iochk219:
  br label %L41269
L41269:
  br label %bb322
bb322:
  store i32 3, ptr %t63
  %t2677 = call i32 @col6forge_char_compare(ptr %t12, i32 120, ptr %t13, i32 120)
  %t2678 = icmp ne i32 %t2677, 0
  br i1 %t2678, label %if_then220, label %bb324
if_then220:
  br label %L41281
bb324:
  %t2679 = load i32, ptr %t55
  %t2680 = load i32, ptr %t58
  %t2681 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2682 = alloca i32, i32 1
  %t2683 = getelementptr i32, ptr %t2682, i32 0
  store i32 %t2680, ptr %t2683
  %t2684 = alloca ptr, i32 1
  %t2685 = getelementptr ptr, ptr %t2684, i32 0
  store ptr %t2683, ptr %t2685
  %t2686 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2679, ptr %t2681, ptr %t2684, ptr %t2686, i32 1, i32 0)
  br label %bb325
bb325:
  %t2687 = load i32, ptr %t45
  %t2688 = add i32 %t2687, 1
  store i32 %t2688, ptr %t45
  br label %L33560
L33550:
  %t2689 = load i32, ptr %t55
  %t2690 = load i32, ptr %t58
  %t2691 = load i32, ptr %t58
  %t2692 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2693 = alloca i32, i32 3
  %t2694 = getelementptr i32, ptr %t2693, i32 0
  store i32 %t2691, ptr %t2694
  %t2695 = getelementptr i32, ptr %t2693, i32 1
  store i32 31, ptr %t2695
  %t2696 = getelementptr i32, ptr %t2693, i32 2
  store i32 31, ptr %t2696
  %t2697 = alloca ptr, i32 4
  %t2698 = getelementptr ptr, ptr %t2697, i32 0
  store ptr %t2694, ptr %t2698
  %t2699 = getelementptr ptr, ptr %t2697, i32 1
  store ptr %t2695, ptr %t2699
  %t2700 = getelementptr ptr, ptr %t2697, i32 2
  store ptr %t2696, ptr %t2700
  %t2701 = getelementptr ptr, ptr %t2697, i32 3
  store ptr %t18, ptr %t2701
  %t2702 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2689, ptr %t2692, ptr %t2697, ptr %t2702, i32 4, i32 0)
  br label %bb328
bb328:
  %t2703 = load i32, ptr %t46
  %t2704 = add i32 %t2703, 1
  store i32 %t2704, ptr %t46
  br label %L33560
L33560:
  store i32 25, ptr %t58
  br label %bb330
bb330:
  store i32 5, ptr %t59
  %t2705 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2705, i32 578, i32 7)
  %t2706 = load i32, ptr %t56
  %t2707 = load i32, ptr %t59
  %t2708 = sext i32 1 to i64
  %t2709 = sext i32 5 to i64
  %t2710 = sext i32 1 to i64
  %t2711 = sub i64 %t2708, %t2710
  %t2712 = getelementptr i8, ptr %t2, i64 %t2711
  %t2713 = sub i64 %t2709, %t2708
  %t2714 = sext i32 1 to i64
  %t2715 = add i64 %t2713, %t2714
  %t2716 = getelementptr [21 x i8], ptr @str60, i32 0, i32 0
  %t2717 = alloca ptr, i32 4
  %t2718 = getelementptr ptr, ptr %t2717, i32 0
  store ptr %t2712, ptr %t2718
  %t2719 = getelementptr ptr, ptr %t2717, i32 1
  store ptr %t61, ptr %t2719
  %t2720 = getelementptr ptr, ptr %t2717, i32 2
  store ptr %t3, ptr %t2720
  %t2721 = getelementptr ptr, ptr %t2717, i32 3
  store ptr %t4, ptr %t2721
  %t2722 = getelementptr [5 x i8], ptr @str61, i32 0, i32 0
  %t2723 = call i32 @col6forge_read_direct_internal_core(i32 %t2706, i32 %t2707, i32 120, ptr %t2716, ptr %t2717, ptr %t2722, i32 4, i32 0)
  %t2724 = getelementptr i8, ptr %t3, i32 5
  call void @llvm.memset.p0.i32(ptr %t2724, i8 32, i32 15, i1 false)
  call void @col6forge_clear_runtime_source_context()
  %t2725 = icmp sgt i32 0, 0
  br i1 %t2725, label %L33570, label %iochk221
iochk221:
  br label %L41271
L41271:
  br label %bb333
bb333:
  store i32 4, ptr %t63
  %t2726 = sext i32 1 to i64
  %t2727 = sext i32 5 to i64
  %t2728 = sext i32 1 to i64
  %t2729 = sub i64 %t2726, %t2728
  %t2730 = getelementptr i8, ptr %t2, i64 %t2729
  %t2731 = sub i64 %t2727, %t2726
  %t2732 = sext i32 1 to i64
  %t2733 = add i64 %t2731, %t2732
  %t2734 = alloca i8, i32 5
  %t2735 = getelementptr i8, ptr %t2734, i32 0
  store i8 32, ptr %t2735
  %t2736 = getelementptr i8, ptr %t2734, i32 1
  store i8 32, ptr %t2736
  %t2737 = getelementptr i8, ptr %t2734, i32 2
  store i8 32, ptr %t2737
  %t2738 = getelementptr i8, ptr %t2734, i32 3
  store i8 43, ptr %t2738
  %t2739 = getelementptr i8, ptr %t2734, i32 4
  store i8 53, ptr %t2739
  %t2740 = icmp slt i64 %t2733, -2147483648
  %t2741 = icmp sgt i64 %t2733, 2147483647
  %t2742 = or i1 %t2740, %t2741
  br i1 %t2742, label %i32_narrow_fail222, label %i32_narrow_ok223
i32_narrow_fail222:
  call void @llvm.trap()
  unreachable
i32_narrow_ok223:
  %t2743 = trunc i64 %t2733 to i32
  %t2744 = call i32 @col6forge_char_compare(ptr %t2730, i32 %t2743, ptr %t2734, i32 5)
  %t2745 = icmp ne i32 %t2744, 0
  br i1 %t2745, label %if_then224, label %bb335
if_then224:
  br label %L41283
bb335:
  %t2746 = sext i32 1 to i64
  %t2747 = sext i32 5 to i64
  %t2748 = sext i32 1 to i64
  %t2749 = sub i64 %t2746, %t2748
  %t2750 = getelementptr i8, ptr %t3, i64 %t2749
  %t2751 = sub i64 %t2747, %t2746
  %t2752 = sext i32 1 to i64
  %t2753 = add i64 %t2751, %t2752
  %t2754 = alloca i8, i32 5
  %t2755 = getelementptr i8, ptr %t2754, i32 0
  store i8 32, ptr %t2755
  %t2756 = getelementptr i8, ptr %t2754, i32 1
  store i8 32, ptr %t2756
  %t2757 = getelementptr i8, ptr %t2754, i32 2
  store i8 32, ptr %t2757
  %t2758 = getelementptr i8, ptr %t2754, i32 3
  store i8 32, ptr %t2758
  %t2759 = getelementptr i8, ptr %t2754, i32 4
  store i8 53, ptr %t2759
  %t2760 = icmp slt i64 %t2753, -2147483648
  %t2761 = icmp sgt i64 %t2753, 2147483647
  %t2762 = or i1 %t2760, %t2761
  br i1 %t2762, label %i32_narrow_fail225, label %i32_narrow_ok226
i32_narrow_fail225:
  call void @llvm.trap()
  unreachable
i32_narrow_ok226:
  %t2763 = trunc i64 %t2753 to i32
  %t2764 = call i32 @col6forge_char_compare(ptr %t2750, i32 %t2763, ptr %t2754, i32 5)
  %t2765 = icmp ne i32 %t2764, 0
  br i1 %t2765, label %if_then227, label %bb336
if_then227:
  br label %L41285
bb336:
  %t2766 = sext i32 1 to i64
  %t2767 = sext i32 14 to i64
  %t2768 = sext i32 1 to i64
  %t2769 = sub i64 %t2766, %t2768
  %t2770 = getelementptr i8, ptr %t4, i64 %t2769
  %t2771 = sub i64 %t2767, %t2766
  %t2772 = sext i32 1 to i64
  %t2773 = add i64 %t2771, %t2772
  %t2774 = alloca i8, i32 14
  %t2775 = getelementptr i8, ptr %t2774, i32 0
  store i8 32, ptr %t2775
  %t2776 = getelementptr i8, ptr %t2774, i32 1
  store i8 32, ptr %t2776
  %t2777 = getelementptr i8, ptr %t2774, i32 2
  store i8 54, ptr %t2777
  %t2778 = getelementptr i8, ptr %t2774, i32 3
  store i8 50, ptr %t2778
  %t2779 = getelementptr i8, ptr %t2774, i32 4
  store i8 53, ptr %t2779
  %t2780 = getelementptr i8, ptr %t2774, i32 5
  store i8 46, ptr %t2780
  %t2781 = getelementptr i8, ptr %t2774, i32 6
  store i8 48, ptr %t2781
  %t2782 = getelementptr i8, ptr %t2774, i32 7
  store i8 48, ptr %t2782
  %t2783 = getelementptr i8, ptr %t2774, i32 8
  store i8 48, ptr %t2783
  %t2784 = getelementptr i8, ptr %t2774, i32 9
  store i8 48, ptr %t2784
  %t2785 = getelementptr i8, ptr %t2774, i32 10
  store i8 69, ptr %t2785
  %t2786 = getelementptr i8, ptr %t2774, i32 11
  store i8 45, ptr %t2786
  %t2787 = getelementptr i8, ptr %t2774, i32 12
  store i8 48, ptr %t2787
  %t2788 = getelementptr i8, ptr %t2774, i32 13
  store i8 51, ptr %t2788
  %t2789 = icmp slt i64 %t2773, -2147483648
  %t2790 = icmp sgt i64 %t2773, 2147483647
  %t2791 = or i1 %t2789, %t2790
  br i1 %t2791, label %i32_narrow_fail228, label %i32_narrow_ok229
i32_narrow_fail228:
  call void @llvm.trap()
  unreachable
i32_narrow_ok229:
  %t2792 = trunc i64 %t2773 to i32
  %t2793 = call i32 @col6forge_char_compare(ptr %t2770, i32 %t2792, ptr %t2774, i32 14)
  %t2794 = icmp ne i32 %t2793, 0
  br i1 %t2794, label %if_then230, label %bb337
if_then230:
  br label %L41287
bb337:
  %t2795 = load i32, ptr %t55
  %t2796 = load i32, ptr %t58
  %t2797 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2798 = alloca i32, i32 1
  %t2799 = getelementptr i32, ptr %t2798, i32 0
  store i32 %t2796, ptr %t2799
  %t2800 = alloca ptr, i32 1
  %t2801 = getelementptr ptr, ptr %t2800, i32 0
  store ptr %t2799, ptr %t2801
  %t2802 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2795, ptr %t2797, ptr %t2800, ptr %t2802, i32 1, i32 0)
  br label %bb338
bb338:
  %t2803 = load i32, ptr %t45
  %t2804 = add i32 %t2803, 1
  store i32 %t2804, ptr %t45
  br label %L33580
L33570:
  %t2805 = load i32, ptr %t55
  %t2806 = load i32, ptr %t58
  %t2807 = load i32, ptr %t58
  %t2808 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2809 = alloca i32, i32 3
  %t2810 = getelementptr i32, ptr %t2809, i32 0
  store i32 %t2807, ptr %t2810
  %t2811 = getelementptr i32, ptr %t2809, i32 1
  store i32 31, ptr %t2811
  %t2812 = getelementptr i32, ptr %t2809, i32 2
  store i32 31, ptr %t2812
  %t2813 = alloca ptr, i32 4
  %t2814 = getelementptr ptr, ptr %t2813, i32 0
  store ptr %t2810, ptr %t2814
  %t2815 = getelementptr ptr, ptr %t2813, i32 1
  store ptr %t2811, ptr %t2815
  %t2816 = getelementptr ptr, ptr %t2813, i32 2
  store ptr %t2812, ptr %t2816
  %t2817 = getelementptr ptr, ptr %t2813, i32 3
  store ptr %t21, ptr %t2817
  %t2818 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2805, ptr %t2808, ptr %t2813, ptr %t2818, i32 4, i32 0)
  br label %bb341
bb341:
  %t2819 = load i32, ptr %t46
  %t2820 = add i32 %t2819, 1
  store i32 %t2820, ptr %t46
  br label %L33580
L33580:
  store i32 26, ptr %t58
  br label %bb343
bb343:
  store i32 3, ptr %t59
  %t2821 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t2821, i32 596, i32 7)
  %t2822 = load i32, ptr %t56
  %t2823 = load i32, ptr %t59
  %t2824 = getelementptr [6 x i8], ptr @str58, i32 0, i32 0
  %t2825 = alloca ptr, i32 1
  %t2826 = getelementptr ptr, ptr %t2825, i32 0
  store ptr %t12, ptr %t2826
  %t2827 = getelementptr [2 x i8], ptr @str59, i32 0, i32 0
  %t2828 = call i32 @col6forge_read_direct_internal_core(i32 %t2822, i32 %t2823, i32 120, ptr %t2824, ptr %t2825, ptr %t2827, i32 1, i32 0)
  call void @col6forge_clear_runtime_source_context()
  %t2829 = icmp sgt i32 0, 0
  br i1 %t2829, label %L33590, label %iochk231
iochk231:
  br label %L41275
L41275:
  br label %bb346
bb346:
  store i32 5, ptr %t63
  %t2830 = sext i32 1 to i64
  %t2831 = sext i32 10 to i64
  %t2832 = sext i32 1 to i64
  %t2833 = sub i64 %t2830, %t2832
  %t2834 = getelementptr i8, ptr %t12, i64 %t2833
  %t2835 = sub i64 %t2831, %t2830
  %t2836 = sext i32 1 to i64
  %t2837 = add i64 %t2835, %t2836
  %t2838 = alloca i8, i32 9
  %t2839 = getelementptr i8, ptr %t2838, i32 0
  store i8 72, ptr %t2839
  %t2840 = getelementptr i8, ptr %t2838, i32 1
  store i8 79, ptr %t2840
  %t2841 = getelementptr i8, ptr %t2838, i32 2
  store i8 76, ptr %t2841
  %t2842 = getelementptr i8, ptr %t2838, i32 3
  store i8 76, ptr %t2842
  %t2843 = getelementptr i8, ptr %t2838, i32 4
  store i8 69, ptr %t2843
  %t2844 = getelementptr i8, ptr %t2838, i32 5
  store i8 82, ptr %t2844
  %t2845 = getelementptr i8, ptr %t2838, i32 6
  store i8 73, ptr %t2845
  %t2846 = getelementptr i8, ptr %t2838, i32 7
  store i8 84, ptr %t2846
  %t2847 = getelementptr i8, ptr %t2838, i32 8
  store i8 72, ptr %t2847
  %t2848 = icmp slt i64 %t2837, -2147483648
  %t2849 = icmp sgt i64 %t2837, 2147483647
  %t2850 = or i1 %t2848, %t2849
  br i1 %t2850, label %i32_narrow_fail232, label %i32_narrow_ok233
i32_narrow_fail232:
  call void @llvm.trap()
  unreachable
i32_narrow_ok233:
  %t2851 = trunc i64 %t2837 to i32
  %t2852 = call i32 @col6forge_char_compare(ptr %t2834, i32 %t2851, ptr %t2838, i32 9)
  %t2853 = icmp ne i32 %t2852, 0
  br i1 %t2853, label %if_then234, label %bb348
if_then234:
  br label %L41289
bb348:
  %t2854 = sext i32 11 to i64
  %t2855 = sext i32 40 to i64
  %t2856 = sext i32 1 to i64
  %t2857 = sub i64 %t2854, %t2856
  %t2858 = getelementptr i8, ptr %t12, i64 %t2857
  %t2859 = sub i64 %t2855, %t2854
  %t2860 = sext i32 1 to i64
  %t2861 = add i64 %t2859, %t2860
  %t2862 = alloca i8, i32 30
  %t2863 = getelementptr i8, ptr %t2862, i32 0
  store i8 32, ptr %t2863
  %t2864 = getelementptr i8, ptr %t2862, i32 1
  store i8 32, ptr %t2864
  %t2865 = getelementptr i8, ptr %t2862, i32 2
  store i8 32, ptr %t2865
  %t2866 = getelementptr i8, ptr %t2862, i32 3
  store i8 32, ptr %t2866
  %t2867 = getelementptr i8, ptr %t2862, i32 4
  store i8 79, ptr %t2867
  %t2868 = getelementptr i8, ptr %t2862, i32 5
  store i8 78, ptr %t2868
  %t2869 = getelementptr i8, ptr %t2862, i32 6
  store i8 69, ptr %t2869
  %t2870 = getelementptr i8, ptr %t2862, i32 7
  store i8 32, ptr %t2870
  %t2871 = getelementptr i8, ptr %t2862, i32 8
  store i8 32, ptr %t2871
  %t2872 = getelementptr i8, ptr %t2862, i32 9
  store i8 32, ptr %t2872
  %t2873 = getelementptr i8, ptr %t2862, i32 10
  store i8 32, ptr %t2873
  %t2874 = getelementptr i8, ptr %t2862, i32 11
  store i8 32, ptr %t2874
  %t2875 = getelementptr i8, ptr %t2862, i32 12
  store i8 84, ptr %t2875
  %t2876 = getelementptr i8, ptr %t2862, i32 13
  store i8 87, ptr %t2876
  %t2877 = getelementptr i8, ptr %t2862, i32 14
  store i8 79, ptr %t2877
  %t2878 = getelementptr i8, ptr %t2862, i32 15
  store i8 32, ptr %t2878
  %t2879 = getelementptr i8, ptr %t2862, i32 16
  store i8 32, ptr %t2879
  %t2880 = getelementptr i8, ptr %t2862, i32 17
  store i8 32, ptr %t2880
  %t2881 = getelementptr i8, ptr %t2862, i32 18
  store i8 32, ptr %t2881
  %t2882 = getelementptr i8, ptr %t2862, i32 19
  store i8 32, ptr %t2882
  %t2883 = getelementptr i8, ptr %t2862, i32 20
  store i8 84, ptr %t2883
  %t2884 = getelementptr i8, ptr %t2862, i32 21
  store i8 72, ptr %t2884
  %t2885 = getelementptr i8, ptr %t2862, i32 22
  store i8 82, ptr %t2885
  %t2886 = getelementptr i8, ptr %t2862, i32 23
  store i8 69, ptr %t2886
  %t2887 = getelementptr i8, ptr %t2862, i32 24
  store i8 69, ptr %t2887
  %t2888 = getelementptr i8, ptr %t2862, i32 25
  store i8 32, ptr %t2888
  %t2889 = getelementptr i8, ptr %t2862, i32 26
  store i8 32, ptr %t2889
  %t2890 = getelementptr i8, ptr %t2862, i32 27
  store i8 32, ptr %t2890
  %t2891 = getelementptr i8, ptr %t2862, i32 28
  store i8 32, ptr %t2891
  %t2892 = getelementptr i8, ptr %t2862, i32 29
  store i8 32, ptr %t2892
  %t2893 = icmp slt i64 %t2861, -2147483648
  %t2894 = icmp sgt i64 %t2861, 2147483647
  %t2895 = or i1 %t2893, %t2894
  br i1 %t2895, label %i32_narrow_fail235, label %i32_narrow_ok236
i32_narrow_fail235:
  call void @llvm.trap()
  unreachable
i32_narrow_ok236:
  %t2896 = trunc i64 %t2861 to i32
  %t2897 = call i32 @col6forge_char_compare(ptr %t2858, i32 %t2896, ptr %t2862, i32 30)
  %t2898 = icmp ne i32 %t2897, 0
  br i1 %t2898, label %if_then237, label %bb349
if_then237:
  br label %L41291
bb349:
  %t2899 = load i32, ptr %t55
  %t2900 = load i32, ptr %t58
  %t2901 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t2902 = alloca i32, i32 1
  %t2903 = getelementptr i32, ptr %t2902, i32 0
  store i32 %t2900, ptr %t2903
  %t2904 = alloca ptr, i32 1
  %t2905 = getelementptr ptr, ptr %t2904, i32 0
  store ptr %t2903, ptr %t2905
  %t2906 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2899, ptr %t2901, ptr %t2904, ptr %t2906, i32 1, i32 0)
  br label %bb350
bb350:
  %t2907 = load i32, ptr %t45
  %t2908 = add i32 %t2907, 1
  store i32 %t2908, ptr %t45
  br label %L33600
L33590:
  %t2909 = load i32, ptr %t55
  %t2910 = load i32, ptr %t58
  %t2911 = load i32, ptr %t58
  %t2912 = getelementptr [56 x i8], ptr @str17, i32 0, i32 0
  %t2913 = alloca i32, i32 3
  %t2914 = getelementptr i32, ptr %t2913, i32 0
  store i32 %t2911, ptr %t2914
  %t2915 = getelementptr i32, ptr %t2913, i32 1
  store i32 31, ptr %t2915
  %t2916 = getelementptr i32, ptr %t2913, i32 2
  store i32 31, ptr %t2916
  %t2917 = alloca ptr, i32 4
  %t2918 = getelementptr ptr, ptr %t2917, i32 0
  store ptr %t2914, ptr %t2918
  %t2919 = getelementptr ptr, ptr %t2917, i32 1
  store ptr %t2915, ptr %t2919
  %t2920 = getelementptr ptr, ptr %t2917, i32 2
  store ptr %t2916, ptr %t2920
  %t2921 = getelementptr ptr, ptr %t2917, i32 3
  store ptr %t19, ptr %t2921
  %t2922 = getelementptr [5 x i8], ptr @str18, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t2909, ptr %t2912, ptr %t2917, ptr %t2922, i32 4, i32 0)
  br label %bb353
bb353:
  %t2923 = load i32, ptr %t46
  %t2924 = add i32 %t2923, 1
  store i32 %t2924, ptr %t46
  br label %L33600
L33600:
  %t2925 = load i32, ptr %t56
  %t2926 = getelementptr [7 x i8], ptr @str62, i32 0, i32 0
  %t2927 = call i32 @col6forge_close_ex(i32 %t2925, ptr %t2926, i32 6)
  br label %bb355
bb355:
  br label %L33610
L33220:
  %t2928 = load i32, ptr %t60
  %t2929 = load i32, ptr %t59
  %t2930 = icmp ne i32 %t2928, %t2929
  br i1 %t2930, label %if_then238, label %bb357
if_then238:
  br label %L41221
bb357:
  %t2931 = load float, ptr %t61
  %t2932 = load i32, ptr %t59
  %t2933 = sext i32 %t2932 to i64
  %t2934 = sub i64 %t2933, 1
  %t2935 = mul i64 %t2934, 1
  %t2936 = add i64 0, %t2935
  %t2937 = getelementptr float, ptr %t0, i64 %t2936
  %t2938 = load float, ptr %t2937
  %t2939 = load float, ptr %t57
  %t2940 = fsub float %t2938, %t2939
  %t2941 = fcmp olt float %t2931, %t2940
  %t2942 = load float, ptr %t61
  %t2943 = load i32, ptr %t59
  %t2944 = sext i32 %t2943 to i64
  %t2945 = sub i64 %t2944, 1
  %t2946 = mul i64 %t2945, 1
  %t2947 = add i64 0, %t2946
  %t2948 = getelementptr float, ptr %t0, i64 %t2947
  %t2949 = load float, ptr %t2948
  %t2950 = load float, ptr %t57
  %t2951 = fadd float %t2949, %t2950
  %t2952 = fcmp ogt float %t2942, %t2951
  %t2953 = or i1 %t2941, %t2952
  br i1 %t2953, label %if_then239, label %bb358
if_then239:
  br label %L41223
bb358:
  %t2954 = load float, ptr %t62
  %t2955 = load i32, ptr %t59
  %t2956 = add i32 %t2955, 1
  %t2957 = sext i32 %t2956 to i64
  %t2958 = sub i64 %t2957, 1
  %t2959 = mul i64 %t2958, 1
  %t2960 = add i64 0, %t2959
  %t2961 = getelementptr float, ptr %t0, i64 %t2960
  %t2962 = load float, ptr %t2961
  %t2963 = load float, ptr %t57
  %t2964 = fsub float %t2962, %t2963
  %t2965 = fcmp olt float %t2954, %t2964
  %t2966 = load float, ptr %t62
  %t2967 = load i32, ptr %t59
  %t2968 = add i32 %t2967, 1
  %t2969 = sext i32 %t2968 to i64
  %t2970 = sub i64 %t2969, 1
  %t2971 = mul i64 %t2970, 1
  %t2972 = add i64 0, %t2971
  %t2973 = getelementptr float, ptr %t0, i64 %t2972
  %t2974 = load float, ptr %t2973
  %t2975 = load float, ptr %t57
  %t2976 = fadd float %t2974, %t2975
  %t2977 = fcmp ogt float %t2966, %t2976
  %t2978 = or i1 %t2965, %t2977
  br i1 %t2978, label %if_then240, label %bb359
if_then240:
  br label %L41225
bb359:
  %t2979 = load i32, ptr %t59
  %t2980 = sext i32 %t2979 to i64
  %t2981 = sub i64 %t2980, 1
  %t2982 = mul i64 %t2981, 1
  %t2983 = add i64 0, %t2982
  %t2984 = mul i64 %t2983, 20
  %t2985 = getelementptr i8, ptr %t5, i64 %t2984
  %t2986 = call i32 @col6forge_char_compare(ptr %t2, i32 20, ptr %t2985, i32 20)
  %t2987 = icmp ne i32 %t2986, 0
  br i1 %t2987, label %if_then241, label %bb360
if_then241:
  br label %L41229
bb360:
  %t2988 = alloca i8, i32 47
  %t2989 = getelementptr i8, ptr %t2988, i32 0
  store i8 32, ptr %t2989
  %t2990 = getelementptr i8, ptr %t2988, i32 1
  store i8 32, ptr %t2990
  %t2991 = getelementptr i8, ptr %t2988, i32 2
  store i8 32, ptr %t2991
  %t2992 = getelementptr i8, ptr %t2988, i32 3
  store i8 32, ptr %t2992
  %t2993 = getelementptr i8, ptr %t2988, i32 4
  store i8 32, ptr %t2993
  %t2994 = getelementptr i8, ptr %t2988, i32 5
  store i8 32, ptr %t2994
  %t2995 = getelementptr i8, ptr %t2988, i32 6
  store i8 32, ptr %t2995
  %t2996 = getelementptr i8, ptr %t2988, i32 7
  store i8 32, ptr %t2996
  %t2997 = getelementptr i8, ptr %t2988, i32 8
  store i8 32, ptr %t2997
  %t2998 = getelementptr i8, ptr %t2988, i32 9
  store i8 32, ptr %t2998
  %t2999 = getelementptr i8, ptr %t2988, i32 10
  store i8 32, ptr %t2999
  %t3000 = getelementptr i8, ptr %t2988, i32 11
  store i8 32, ptr %t3000
  %t3001 = getelementptr i8, ptr %t2988, i32 12
  store i8 32, ptr %t3001
  %t3002 = getelementptr i8, ptr %t2988, i32 13
  store i8 32, ptr %t3002
  %t3003 = getelementptr i8, ptr %t2988, i32 14
  store i8 32, ptr %t3003
  %t3004 = getelementptr i8, ptr %t2988, i32 15
  store i8 32, ptr %t3004
  %t3005 = getelementptr i8, ptr %t2988, i32 16
  store i8 32, ptr %t3005
  %t3006 = getelementptr i8, ptr %t2988, i32 17
  store i8 32, ptr %t3006
  %t3007 = getelementptr i8, ptr %t2988, i32 18
  store i8 32, ptr %t3007
  %t3008 = getelementptr i8, ptr %t2988, i32 19
  store i8 32, ptr %t3008
  %t3009 = getelementptr i8, ptr %t2988, i32 20
  store i8 32, ptr %t3009
  %t3010 = getelementptr i8, ptr %t2988, i32 21
  store i8 32, ptr %t3010
  %t3011 = getelementptr i8, ptr %t2988, i32 22
  store i8 32, ptr %t3011
  %t3012 = getelementptr i8, ptr %t2988, i32 23
  store i8 32, ptr %t3012
  %t3013 = getelementptr i8, ptr %t2988, i32 24
  store i8 32, ptr %t3013
  %t3014 = getelementptr i8, ptr %t2988, i32 25
  store i8 32, ptr %t3014
  %t3015 = getelementptr i8, ptr %t2988, i32 26
  store i8 32, ptr %t3015
  %t3016 = getelementptr i8, ptr %t2988, i32 27
  store i8 32, ptr %t3016
  %t3017 = getelementptr i8, ptr %t2988, i32 28
  store i8 32, ptr %t3017
  %t3018 = getelementptr i8, ptr %t2988, i32 29
  store i8 32, ptr %t3018
  %t3019 = getelementptr i8, ptr %t2988, i32 30
  store i8 32, ptr %t3019
  %t3020 = getelementptr i8, ptr %t2988, i32 31
  store i8 32, ptr %t3020
  %t3021 = getelementptr i8, ptr %t2988, i32 32
  store i8 32, ptr %t3021
  %t3022 = getelementptr i8, ptr %t2988, i32 33
  store i8 32, ptr %t3022
  %t3023 = getelementptr i8, ptr %t2988, i32 34
  store i8 32, ptr %t3023
  %t3024 = getelementptr i8, ptr %t2988, i32 35
  store i8 32, ptr %t3024
  %t3025 = getelementptr i8, ptr %t2988, i32 36
  store i8 76, ptr %t3025
  %t3026 = getelementptr i8, ptr %t2988, i32 37
  store i8 65, ptr %t3026
  %t3027 = getelementptr i8, ptr %t2988, i32 38
  store i8 83, ptr %t3027
  %t3028 = getelementptr i8, ptr %t2988, i32 39
  store i8 84, ptr %t3028
  %t3029 = getelementptr i8, ptr %t2988, i32 40
  store i8 32, ptr %t3029
  %t3030 = getelementptr i8, ptr %t2988, i32 41
  store i8 82, ptr %t3030
  %t3031 = getelementptr i8, ptr %t2988, i32 42
  store i8 69, ptr %t3031
  %t3032 = getelementptr i8, ptr %t2988, i32 43
  store i8 67, ptr %t3032
  %t3033 = getelementptr i8, ptr %t2988, i32 44
  store i8 79, ptr %t3033
  %t3034 = getelementptr i8, ptr %t2988, i32 45
  store i8 82, ptr %t3034
  %t3035 = getelementptr i8, ptr %t2988, i32 46
  store i8 68, ptr %t3035
  %t3036 = call i32 @col6forge_char_compare(ptr %t7, i32 47, ptr %t2988, i32 47)
  %t3037 = icmp ne i32 %t3036, 0
  br i1 %t3037, label %if_then242, label %bb361
if_then242:
  br label %L41231
bb361:
  %t3038 = load i32, ptr %t23
  %t3039 = trunc i32 %t3038 to i1
  %t3040 = load i32, ptr %t59
  %t3041 = sext i32 %t3040 to i64
  %t3042 = sub i64 %t3041, 1
  %t3043 = mul i64 %t3042, 1
  %t3044 = add i64 0, %t3043
  %t3045 = getelementptr i32, ptr %t26, i64 %t3044
  %t3046 = load i32, ptr %t3045
  %t3047 = trunc i32 %t3046 to i1
  %t3048 = xor i1 %t3047, true
  %t3049 = and i1 %t3039, %t3048
  %t3050 = load i32, ptr %t23
  %t3051 = trunc i32 %t3050 to i1
  %t3052 = xor i1 %t3051, true
  %t3053 = load i32, ptr %t59
  %t3054 = sext i32 %t3053 to i64
  %t3055 = sub i64 %t3054, 1
  %t3056 = mul i64 %t3055, 1
  %t3057 = add i64 0, %t3056
  %t3058 = getelementptr i32, ptr %t26, i64 %t3057
  %t3059 = load i32, ptr %t3058
  %t3060 = trunc i32 %t3059 to i1
  %t3061 = and i1 %t3052, %t3060
  %t3062 = or i1 %t3049, %t3061
  br i1 %t3062, label %if_then243, label %bb362
if_then243:
  br label %L41233
bb362:
  %t3063 = load double, ptr %t28
  %t3064 = load i32, ptr %t59
  %t3065 = sext i32 %t3064 to i64
  %t3066 = sub i64 %t3065, 1
  %t3067 = mul i64 %t3066, 1
  %t3068 = add i64 0, %t3067
  %t3069 = getelementptr double, ptr %t32, i64 %t3068
  %t3070 = load double, ptr %t3069
  %t3071 = load double, ptr %t30
  %t3072 = fsub double %t3070, %t3071
  %t3073 = fcmp olt double %t3063, %t3072
  %t3074 = load double, ptr %t28
  %t3075 = load i32, ptr %t59
  %t3076 = sext i32 %t3075 to i64
  %t3077 = sub i64 %t3076, 1
  %t3078 = mul i64 %t3077, 1
  %t3079 = add i64 0, %t3078
  %t3080 = getelementptr double, ptr %t32, i64 %t3079
  %t3081 = load double, ptr %t3080
  %t3082 = load double, ptr %t30
  %t3083 = fadd double %t3081, %t3082
  %t3084 = fcmp ogt double %t3074, %t3083
  %t3085 = or i1 %t3073, %t3084
  br i1 %t3085, label %if_then244, label %bb363
if_then244:
  br label %L41227
bb363:
  %t3086 = load i32, ptr %t55
  %t3087 = load i32, ptr %t58
  %t3088 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t3089 = alloca i32, i32 1
  %t3090 = getelementptr i32, ptr %t3089, i32 0
  store i32 %t3087, ptr %t3090
  %t3091 = alloca ptr, i32 1
  %t3092 = getelementptr ptr, ptr %t3091, i32 0
  store ptr %t3090, ptr %t3092
  %t3093 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3086, ptr %t3088, ptr %t3091, ptr %t3093, i32 1, i32 0)
  br label %bb364
bb364:
  %t3094 = load i32, ptr %t45
  %t3095 = add i32 %t3094, 1
  store i32 %t3095, ptr %t45
  %t3096 = load i32, ptr %t63
  %t3097 = icmp eq i32 %t3096, 10
  br i1 %t3097, label %if_then245, label %bb366
if_then245:
  br label %L33440
bb366:
  br label %L33130
L41221:
  %t3098 = load i32, ptr %t55
  %t3099 = load i32, ptr %t58
  %t3100 = load i32, ptr %t58
  %t3101 = load i32, ptr %t59
  %t3102 = getelementptr [74 x i8], ptr @str63, i32 0, i32 0
  %t3103 = alloca i32, i32 2
  %t3104 = getelementptr i32, ptr %t3103, i32 0
  store i32 %t3100, ptr %t3104
  %t3105 = getelementptr i32, ptr %t3103, i32 1
  store i32 %t3101, ptr %t3105
  %t3106 = alloca ptr, i32 2
  %t3107 = getelementptr ptr, ptr %t3106, i32 0
  store ptr %t3104, ptr %t3107
  %t3108 = getelementptr ptr, ptr %t3106, i32 1
  store ptr %t3105, ptr %t3108
  %t3109 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3098, ptr %t3102, ptr %t3106, ptr %t3109, i32 2, i32 0)
  br label %bb368
bb368:
  %t3110 = load i32, ptr %t46
  %t3111 = add i32 %t3110, 1
  store i32 %t3111, ptr %t46
  %t3112 = load i32, ptr %t63
  switch i32 %t3112, label %L41223 [
    i32 1, label %L33130
    i32 2, label %L33150
    i32 3, label %L33170
    i32 4, label %L33190
    i32 5, label %L33210
    i32 6, label %L33360
    i32 7, label %L33380
    i32 8, label %L33400
    i32 9, label %L33420
    i32 10, label %L33440
  ]
L41223:
  %t3113 = load i32, ptr %t55
  %t3114 = load i32, ptr %t58
  %t3115 = load i32, ptr %t58
  %t3116 = load i32, ptr %t59
  %t3117 = getelementptr [74 x i8], ptr @str64, i32 0, i32 0
  %t3118 = alloca i32, i32 2
  %t3119 = getelementptr i32, ptr %t3118, i32 0
  store i32 %t3115, ptr %t3119
  %t3120 = getelementptr i32, ptr %t3118, i32 1
  store i32 %t3116, ptr %t3120
  %t3121 = alloca ptr, i32 2
  %t3122 = getelementptr ptr, ptr %t3121, i32 0
  store ptr %t3119, ptr %t3122
  %t3123 = getelementptr ptr, ptr %t3121, i32 1
  store ptr %t3120, ptr %t3123
  %t3124 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3113, ptr %t3117, ptr %t3121, ptr %t3124, i32 2, i32 0)
  br label %bb371
bb371:
  %t3125 = load i32, ptr %t46
  %t3126 = add i32 %t3125, 1
  store i32 %t3126, ptr %t46
  %t3127 = load i32, ptr %t63
  switch i32 %t3127, label %L41225 [
    i32 1, label %L33130
    i32 2, label %L33150
    i32 3, label %L33170
    i32 4, label %L33190
    i32 5, label %L33210
    i32 6, label %L33360
    i32 7, label %L33380
    i32 8, label %L33400
    i32 9, label %L33420
    i32 10, label %L33440
  ]
L41225:
  %t3128 = load i32, ptr %t55
  %t3129 = load i32, ptr %t58
  %t3130 = load i32, ptr %t58
  %t3131 = load i32, ptr %t59
  %t3132 = getelementptr [74 x i8], ptr @str65, i32 0, i32 0
  %t3133 = alloca i32, i32 2
  %t3134 = getelementptr i32, ptr %t3133, i32 0
  store i32 %t3130, ptr %t3134
  %t3135 = getelementptr i32, ptr %t3133, i32 1
  store i32 %t3131, ptr %t3135
  %t3136 = alloca ptr, i32 2
  %t3137 = getelementptr ptr, ptr %t3136, i32 0
  store ptr %t3134, ptr %t3137
  %t3138 = getelementptr ptr, ptr %t3136, i32 1
  store ptr %t3135, ptr %t3138
  %t3139 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3128, ptr %t3132, ptr %t3136, ptr %t3139, i32 2, i32 0)
  br label %bb374
bb374:
  %t3140 = load i32, ptr %t46
  %t3141 = add i32 %t3140, 1
  store i32 %t3141, ptr %t46
  %t3142 = load i32, ptr %t63
  switch i32 %t3142, label %L41227 [
    i32 1, label %L33130
    i32 2, label %L33150
    i32 3, label %L33170
    i32 4, label %L33190
    i32 5, label %L33210
    i32 6, label %L33360
    i32 7, label %L33380
    i32 8, label %L33400
    i32 9, label %L33420
    i32 10, label %L33440
  ]
L41227:
  %t3143 = load i32, ptr %t55
  %t3144 = load i32, ptr %t58
  %t3145 = load i32, ptr %t58
  %t3146 = load i32, ptr %t59
  %t3147 = getelementptr [74 x i8], ptr @str66, i32 0, i32 0
  %t3148 = alloca i32, i32 2
  %t3149 = getelementptr i32, ptr %t3148, i32 0
  store i32 %t3145, ptr %t3149
  %t3150 = getelementptr i32, ptr %t3148, i32 1
  store i32 %t3146, ptr %t3150
  %t3151 = alloca ptr, i32 2
  %t3152 = getelementptr ptr, ptr %t3151, i32 0
  store ptr %t3149, ptr %t3152
  %t3153 = getelementptr ptr, ptr %t3151, i32 1
  store ptr %t3150, ptr %t3153
  %t3154 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3143, ptr %t3147, ptr %t3151, ptr %t3154, i32 2, i32 0)
  br label %bb377
bb377:
  %t3155 = load i32, ptr %t46
  %t3156 = add i32 %t3155, 1
  store i32 %t3156, ptr %t46
  %t3157 = load i32, ptr %t63
  switch i32 %t3157, label %L41229 [
    i32 1, label %L33130
    i32 2, label %L33150
    i32 3, label %L33170
    i32 4, label %L33190
    i32 5, label %L33210
    i32 6, label %L33360
    i32 7, label %L33380
    i32 8, label %L33400
    i32 9, label %L33420
    i32 10, label %L33440
  ]
L41229:
  %t3158 = load i32, ptr %t55
  %t3159 = load i32, ptr %t58
  %t3160 = load i32, ptr %t58
  %t3161 = load i32, ptr %t59
  %t3162 = getelementptr [74 x i8], ptr @str67, i32 0, i32 0
  %t3163 = alloca i32, i32 2
  %t3164 = getelementptr i32, ptr %t3163, i32 0
  store i32 %t3160, ptr %t3164
  %t3165 = getelementptr i32, ptr %t3163, i32 1
  store i32 %t3161, ptr %t3165
  %t3166 = alloca ptr, i32 2
  %t3167 = getelementptr ptr, ptr %t3166, i32 0
  store ptr %t3164, ptr %t3167
  %t3168 = getelementptr ptr, ptr %t3166, i32 1
  store ptr %t3165, ptr %t3168
  %t3169 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3158, ptr %t3162, ptr %t3166, ptr %t3169, i32 2, i32 0)
  br label %bb380
bb380:
  %t3170 = load i32, ptr %t46
  %t3171 = add i32 %t3170, 1
  store i32 %t3171, ptr %t46
  %t3172 = load i32, ptr %t63
  switch i32 %t3172, label %L41231 [
    i32 1, label %L33130
    i32 2, label %L33150
    i32 3, label %L33170
    i32 4, label %L33190
    i32 5, label %L33210
    i32 6, label %L33360
    i32 7, label %L33380
    i32 8, label %L33400
    i32 9, label %L33420
    i32 10, label %L33440
  ]
L41231:
  %t3173 = load i32, ptr %t55
  %t3174 = load i32, ptr %t58
  %t3175 = load i32, ptr %t58
  %t3176 = load i32, ptr %t59
  %t3177 = getelementptr [80 x i8], ptr @str68, i32 0, i32 0
  %t3178 = alloca i32, i32 2
  %t3179 = getelementptr i32, ptr %t3178, i32 0
  store i32 %t3175, ptr %t3179
  %t3180 = getelementptr i32, ptr %t3178, i32 1
  store i32 %t3176, ptr %t3180
  %t3181 = alloca ptr, i32 2
  %t3182 = getelementptr ptr, ptr %t3181, i32 0
  store ptr %t3179, ptr %t3182
  %t3183 = getelementptr ptr, ptr %t3181, i32 1
  store ptr %t3180, ptr %t3183
  %t3184 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3173, ptr %t3177, ptr %t3181, ptr %t3184, i32 2, i32 0)
  br label %bb383
bb383:
  %t3185 = load i32, ptr %t46
  %t3186 = add i32 %t3185, 1
  store i32 %t3186, ptr %t46
  %t3187 = load i32, ptr %t63
  switch i32 %t3187, label %L41233 [
    i32 1, label %L33130
    i32 2, label %L33150
    i32 3, label %L33170
    i32 4, label %L33190
    i32 5, label %L33210
    i32 6, label %L33360
    i32 7, label %L33380
    i32 8, label %L33400
    i32 9, label %L33420
    i32 10, label %L33440
  ]
L41233:
  %t3188 = load i32, ptr %t55
  %t3189 = load i32, ptr %t58
  %t3190 = load i32, ptr %t58
  %t3191 = load i32, ptr %t59
  %t3192 = getelementptr [74 x i8], ptr @str69, i32 0, i32 0
  %t3193 = alloca i32, i32 2
  %t3194 = getelementptr i32, ptr %t3193, i32 0
  store i32 %t3190, ptr %t3194
  %t3195 = getelementptr i32, ptr %t3193, i32 1
  store i32 %t3191, ptr %t3195
  %t3196 = alloca ptr, i32 2
  %t3197 = getelementptr ptr, ptr %t3196, i32 0
  store ptr %t3194, ptr %t3197
  %t3198 = getelementptr ptr, ptr %t3196, i32 1
  store ptr %t3195, ptr %t3198
  %t3199 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3188, ptr %t3192, ptr %t3196, ptr %t3199, i32 2, i32 0)
  br label %bb386
bb386:
  %t3200 = load i32, ptr %t46
  %t3201 = add i32 %t3200, 1
  store i32 %t3201, ptr %t46
  %t3202 = load i32, ptr %t63
  switch i32 %t3202, label %L33230 [
    i32 1, label %L33130
    i32 2, label %L33150
    i32 3, label %L33170
    i32 4, label %L33190
    i32 5, label %L33210
    i32 6, label %L33360
    i32 7, label %L33380
    i32 8, label %L33400
    i32 9, label %L33420
    i32 10, label %L33440
  ]
L33230:
  %t3203 = load i32, ptr %t60
  %t3204 = load i32, ptr %t59
  %t3205 = icmp ne i32 %t3203, %t3204
  br i1 %t3205, label %if_then246, label %bb389
if_then246:
  br label %L41221
bb389:
  %t3206 = load float, ptr %t61
  %t3207 = load i32, ptr %t59
  %t3208 = sext i32 %t3207 to i64
  %t3209 = sub i64 %t3208, 1
  %t3210 = mul i64 %t3209, 1
  %t3211 = add i64 0, %t3210
  %t3212 = getelementptr float, ptr %t0, i64 %t3211
  %t3213 = load float, ptr %t3212
  %t3214 = load float, ptr %t57
  %t3215 = fsub float %t3213, %t3214
  %t3216 = fcmp olt float %t3206, %t3215
  %t3217 = load float, ptr %t61
  %t3218 = load i32, ptr %t59
  %t3219 = sext i32 %t3218 to i64
  %t3220 = sub i64 %t3219, 1
  %t3221 = mul i64 %t3220, 1
  %t3222 = add i64 0, %t3221
  %t3223 = getelementptr float, ptr %t0, i64 %t3222
  %t3224 = load float, ptr %t3223
  %t3225 = load float, ptr %t57
  %t3226 = fadd float %t3224, %t3225
  %t3227 = fcmp ogt float %t3217, %t3226
  %t3228 = or i1 %t3216, %t3227
  br i1 %t3228, label %if_then247, label %bb390
if_then247:
  br label %L41223
bb390:
  %t3229 = load float, ptr %t62
  %t3230 = load i32, ptr %t59
  %t3231 = add i32 %t3230, 1
  %t3232 = sext i32 %t3231 to i64
  %t3233 = sub i64 %t3232, 1
  %t3234 = mul i64 %t3233, 1
  %t3235 = add i64 0, %t3234
  %t3236 = getelementptr float, ptr %t0, i64 %t3235
  %t3237 = load float, ptr %t3236
  %t3238 = load float, ptr %t57
  %t3239 = fsub float %t3237, %t3238
  %t3240 = fcmp olt float %t3229, %t3239
  %t3241 = load float, ptr %t62
  %t3242 = load i32, ptr %t59
  %t3243 = add i32 %t3242, 1
  %t3244 = sext i32 %t3243 to i64
  %t3245 = sub i64 %t3244, 1
  %t3246 = mul i64 %t3245, 1
  %t3247 = add i64 0, %t3246
  %t3248 = getelementptr float, ptr %t0, i64 %t3247
  %t3249 = load float, ptr %t3248
  %t3250 = load float, ptr %t57
  %t3251 = fadd float %t3249, %t3250
  %t3252 = fcmp ogt float %t3241, %t3251
  %t3253 = or i1 %t3240, %t3252
  br i1 %t3253, label %if_then248, label %bb391
if_then248:
  br label %L41225
bb391:
  %t3254 = load i32, ptr %t59
  %t3255 = sext i32 %t3254 to i64
  %t3256 = sub i64 %t3255, 1
  %t3257 = mul i64 %t3256, 1
  %t3258 = add i64 0, %t3257
  %t3259 = mul i64 %t3258, 20
  %t3260 = getelementptr i8, ptr %t5, i64 %t3259
  %t3261 = call i32 @col6forge_char_compare(ptr %t2, i32 20, ptr %t3260, i32 20)
  %t3262 = icmp ne i32 %t3261, 0
  br i1 %t3262, label %if_then249, label %bb392
if_then249:
  br label %L41229
bb392:
  %t3263 = load i32, ptr %t23
  %t3264 = trunc i32 %t3263 to i1
  %t3265 = load i32, ptr %t59
  %t3266 = sext i32 %t3265 to i64
  %t3267 = sub i64 %t3266, 1
  %t3268 = mul i64 %t3267, 1
  %t3269 = add i64 0, %t3268
  %t3270 = getelementptr i32, ptr %t26, i64 %t3269
  %t3271 = load i32, ptr %t3270
  %t3272 = trunc i32 %t3271 to i1
  %t3273 = xor i1 %t3272, true
  %t3274 = and i1 %t3264, %t3273
  %t3275 = load i32, ptr %t23
  %t3276 = trunc i32 %t3275 to i1
  %t3277 = xor i1 %t3276, true
  %t3278 = load i32, ptr %t59
  %t3279 = sext i32 %t3278 to i64
  %t3280 = sub i64 %t3279, 1
  %t3281 = mul i64 %t3280, 1
  %t3282 = add i64 0, %t3281
  %t3283 = getelementptr i32, ptr %t26, i64 %t3282
  %t3284 = load i32, ptr %t3283
  %t3285 = trunc i32 %t3284 to i1
  %t3286 = and i1 %t3277, %t3285
  %t3287 = or i1 %t3274, %t3286
  br i1 %t3287, label %if_then250, label %bb393
if_then250:
  br label %L41233
bb393:
  %t3288 = load double, ptr %t28
  %t3289 = load i32, ptr %t59
  %t3290 = sext i32 %t3289 to i64
  %t3291 = sub i64 %t3290, 1
  %t3292 = mul i64 %t3291, 1
  %t3293 = add i64 0, %t3292
  %t3294 = getelementptr double, ptr %t32, i64 %t3293
  %t3295 = load double, ptr %t3294
  %t3296 = load double, ptr %t30
  %t3297 = fsub double %t3295, %t3296
  %t3298 = fcmp olt double %t3288, %t3297
  %t3299 = load double, ptr %t28
  %t3300 = load i32, ptr %t59
  %t3301 = sext i32 %t3300 to i64
  %t3302 = sub i64 %t3301, 1
  %t3303 = mul i64 %t3302, 1
  %t3304 = add i64 0, %t3303
  %t3305 = getelementptr double, ptr %t32, i64 %t3304
  %t3306 = load double, ptr %t3305
  %t3307 = load double, ptr %t30
  %t3308 = fadd double %t3306, %t3307
  %t3309 = fcmp ogt double %t3299, %t3308
  %t3310 = or i1 %t3298, %t3309
  br i1 %t3310, label %if_then251, label %bb394
if_then251:
  br label %L41227
bb394:
  %t3311 = alloca i8, i32 51
  %t3312 = getelementptr i8, ptr %t3311, i32 0
  store i8 32, ptr %t3312
  %t3313 = getelementptr i8, ptr %t3311, i32 1
  store i8 32, ptr %t3313
  %t3314 = getelementptr i8, ptr %t3311, i32 2
  store i8 32, ptr %t3314
  %t3315 = getelementptr i8, ptr %t3311, i32 3
  store i8 32, ptr %t3315
  %t3316 = getelementptr i8, ptr %t3311, i32 4
  store i8 32, ptr %t3316
  %t3317 = getelementptr i8, ptr %t3311, i32 5
  store i8 32, ptr %t3317
  %t3318 = getelementptr i8, ptr %t3311, i32 6
  store i8 32, ptr %t3318
  %t3319 = getelementptr i8, ptr %t3311, i32 7
  store i8 32, ptr %t3319
  %t3320 = getelementptr i8, ptr %t3311, i32 8
  store i8 32, ptr %t3320
  %t3321 = getelementptr i8, ptr %t3311, i32 9
  store i8 32, ptr %t3321
  %t3322 = getelementptr i8, ptr %t3311, i32 10
  store i8 32, ptr %t3322
  %t3323 = getelementptr i8, ptr %t3311, i32 11
  store i8 32, ptr %t3323
  %t3324 = getelementptr i8, ptr %t3311, i32 12
  store i8 32, ptr %t3324
  %t3325 = getelementptr i8, ptr %t3311, i32 13
  store i8 32, ptr %t3325
  %t3326 = getelementptr i8, ptr %t3311, i32 14
  store i8 32, ptr %t3326
  %t3327 = getelementptr i8, ptr %t3311, i32 15
  store i8 32, ptr %t3327
  %t3328 = getelementptr i8, ptr %t3311, i32 16
  store i8 32, ptr %t3328
  %t3329 = getelementptr i8, ptr %t3311, i32 17
  store i8 32, ptr %t3329
  %t3330 = getelementptr i8, ptr %t3311, i32 18
  store i8 32, ptr %t3330
  %t3331 = getelementptr i8, ptr %t3311, i32 19
  store i8 32, ptr %t3331
  %t3332 = getelementptr i8, ptr %t3311, i32 20
  store i8 32, ptr %t3332
  %t3333 = getelementptr i8, ptr %t3311, i32 21
  store i8 32, ptr %t3333
  %t3334 = getelementptr i8, ptr %t3311, i32 22
  store i8 32, ptr %t3334
  %t3335 = getelementptr i8, ptr %t3311, i32 23
  store i8 32, ptr %t3335
  %t3336 = getelementptr i8, ptr %t3311, i32 24
  store i8 32, ptr %t3336
  %t3337 = getelementptr i8, ptr %t3311, i32 25
  store i8 32, ptr %t3337
  %t3338 = getelementptr i8, ptr %t3311, i32 26
  store i8 32, ptr %t3338
  %t3339 = getelementptr i8, ptr %t3311, i32 27
  store i8 32, ptr %t3339
  %t3340 = getelementptr i8, ptr %t3311, i32 28
  store i8 32, ptr %t3340
  %t3341 = getelementptr i8, ptr %t3311, i32 29
  store i8 32, ptr %t3341
  %t3342 = getelementptr i8, ptr %t3311, i32 30
  store i8 32, ptr %t3342
  %t3343 = getelementptr i8, ptr %t3311, i32 31
  store i8 76, ptr %t3343
  %t3344 = getelementptr i8, ptr %t3311, i32 32
  store i8 65, ptr %t3344
  %t3345 = getelementptr i8, ptr %t3311, i32 33
  store i8 83, ptr %t3345
  %t3346 = getelementptr i8, ptr %t3311, i32 34
  store i8 84, ptr %t3346
  %t3347 = getelementptr i8, ptr %t3311, i32 35
  store i8 83, ptr %t3347
  %t3348 = getelementptr i8, ptr %t3311, i32 36
  store i8 32, ptr %t3348
  %t3349 = getelementptr i8, ptr %t3311, i32 37
  store i8 82, ptr %t3349
  %t3350 = getelementptr i8, ptr %t3311, i32 38
  store i8 69, ptr %t3350
  %t3351 = getelementptr i8, ptr %t3311, i32 39
  store i8 67, ptr %t3351
  %t3352 = getelementptr i8, ptr %t3311, i32 40
  store i8 79, ptr %t3352
  %t3353 = getelementptr i8, ptr %t3311, i32 41
  store i8 82, ptr %t3353
  %t3354 = getelementptr i8, ptr %t3311, i32 42
  store i8 68, ptr %t3354
  %t3355 = getelementptr i8, ptr %t3311, i32 43
  store i8 32, ptr %t3355
  %t3356 = getelementptr i8, ptr %t3311, i32 44
  store i8 32, ptr %t3356
  %t3357 = getelementptr i8, ptr %t3311, i32 45
  store i8 32, ptr %t3357
  %t3358 = getelementptr i8, ptr %t3311, i32 46
  store i8 32, ptr %t3358
  %t3359 = getelementptr i8, ptr %t3311, i32 47
  store i8 32, ptr %t3359
  %t3360 = getelementptr i8, ptr %t3311, i32 48
  store i8 32, ptr %t3360
  %t3361 = getelementptr i8, ptr %t3311, i32 49
  store i8 32, ptr %t3361
  %t3362 = getelementptr i8, ptr %t3311, i32 50
  store i8 32, ptr %t3362
  %t3363 = call i32 @col6forge_char_compare(ptr %t10, i32 51, ptr %t3311, i32 51)
  %t3364 = icmp ne i32 %t3363, 0
  br i1 %t3364, label %if_then252, label %bb395
if_then252:
  br label %L41231
bb395:
  %t3365 = load i32, ptr %t55
  %t3366 = load i32, ptr %t58
  %t3367 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t3368 = alloca i32, i32 1
  %t3369 = getelementptr i32, ptr %t3368, i32 0
  store i32 %t3366, ptr %t3369
  %t3370 = alloca ptr, i32 1
  %t3371 = getelementptr ptr, ptr %t3370, i32 0
  store ptr %t3369, ptr %t3371
  %t3372 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3365, ptr %t3367, ptr %t3370, ptr %t3372, i32 1, i32 0)
  br label %bb396
bb396:
  %t3373 = load i32, ptr %t45
  %t3374 = add i32 %t3373, 1
  store i32 %t3374, ptr %t45
  %t3375 = load i32, ptr %t63
  %t3376 = icmp eq i32 %t3375, 8
  br i1 %t3376, label %if_then253, label %bb398
if_then253:
  br label %L33400
bb398:
  br label %L33150
L33240:
  %t3377 = load i32, ptr %t64
  %t3378 = load i32, ptr %t59
  %t3379 = icmp ne i32 %t3377, %t3378
  br i1 %t3379, label %if_then254, label %bb400
if_then254:
  br label %L41221
bb400:
  %t3380 = load float, ptr %t66
  %t3381 = load i32, ptr %t59
  %t3382 = sext i32 %t3381 to i64
  %t3383 = sub i64 %t3382, 1
  %t3384 = mul i64 %t3383, 1
  %t3385 = add i64 0, %t3384
  %t3386 = getelementptr float, ptr %t0, i64 %t3385
  %t3387 = load float, ptr %t3386
  %t3388 = load float, ptr %t57
  %t3389 = fsub float %t3387, %t3388
  %t3390 = fcmp olt float %t3380, %t3389
  %t3391 = load float, ptr %t66
  %t3392 = load i32, ptr %t59
  %t3393 = sext i32 %t3392 to i64
  %t3394 = sub i64 %t3393, 1
  %t3395 = mul i64 %t3394, 1
  %t3396 = add i64 0, %t3395
  %t3397 = getelementptr float, ptr %t0, i64 %t3396
  %t3398 = load float, ptr %t3397
  %t3399 = load float, ptr %t57
  %t3400 = fadd float %t3398, %t3399
  %t3401 = fcmp ogt float %t3391, %t3400
  %t3402 = or i1 %t3390, %t3401
  br i1 %t3402, label %if_then255, label %bb401
if_then255:
  br label %L41223
bb401:
  %t3403 = load float, ptr %t65
  %t3404 = load i32, ptr %t59
  %t3405 = add i32 %t3404, 1
  %t3406 = sext i32 %t3405 to i64
  %t3407 = sub i64 %t3406, 1
  %t3408 = mul i64 %t3407, 1
  %t3409 = add i64 0, %t3408
  %t3410 = getelementptr float, ptr %t0, i64 %t3409
  %t3411 = load float, ptr %t3410
  %t3412 = load float, ptr %t57
  %t3413 = fsub float %t3411, %t3412
  %t3414 = fcmp olt float %t3403, %t3413
  %t3415 = load float, ptr %t65
  %t3416 = load i32, ptr %t59
  %t3417 = add i32 %t3416, 1
  %t3418 = sext i32 %t3417 to i64
  %t3419 = sub i64 %t3418, 1
  %t3420 = mul i64 %t3419, 1
  %t3421 = add i64 0, %t3420
  %t3422 = getelementptr float, ptr %t0, i64 %t3421
  %t3423 = load float, ptr %t3422
  %t3424 = load float, ptr %t57
  %t3425 = fadd float %t3423, %t3424
  %t3426 = fcmp ogt float %t3415, %t3425
  %t3427 = or i1 %t3414, %t3426
  br i1 %t3427, label %if_then256, label %bb402
if_then256:
  br label %L41225
bb402:
  %t3428 = load i32, ptr %t59
  %t3429 = sext i32 %t3428 to i64
  %t3430 = sub i64 %t3429, 1
  %t3431 = mul i64 %t3430, 1
  %t3432 = add i64 0, %t3431
  %t3433 = mul i64 %t3432, 20
  %t3434 = getelementptr i8, ptr %t5, i64 %t3433
  %t3435 = call i32 @col6forge_char_compare(ptr %t3, i32 20, ptr %t3434, i32 20)
  %t3436 = icmp ne i32 %t3435, 0
  br i1 %t3436, label %if_then257, label %bb403
if_then257:
  br label %L41229
bb403:
  %t3437 = load i32, ptr %t24
  %t3438 = trunc i32 %t3437 to i1
  %t3439 = load i32, ptr %t59
  %t3440 = sext i32 %t3439 to i64
  %t3441 = sub i64 %t3440, 1
  %t3442 = mul i64 %t3441, 1
  %t3443 = add i64 0, %t3442
  %t3444 = getelementptr i32, ptr %t26, i64 %t3443
  %t3445 = load i32, ptr %t3444
  %t3446 = trunc i32 %t3445 to i1
  %t3447 = xor i1 %t3446, true
  %t3448 = and i1 %t3438, %t3447
  %t3449 = load i32, ptr %t24
  %t3450 = trunc i32 %t3449 to i1
  %t3451 = xor i1 %t3450, true
  %t3452 = load i32, ptr %t59
  %t3453 = sext i32 %t3452 to i64
  %t3454 = sub i64 %t3453, 1
  %t3455 = mul i64 %t3454, 1
  %t3456 = add i64 0, %t3455
  %t3457 = getelementptr i32, ptr %t26, i64 %t3456
  %t3458 = load i32, ptr %t3457
  %t3459 = trunc i32 %t3458 to i1
  %t3460 = and i1 %t3451, %t3459
  %t3461 = or i1 %t3448, %t3460
  br i1 %t3461, label %if_then258, label %bb404
if_then258:
  br label %L41233
bb404:
  %t3462 = load double, ptr %t29
  %t3463 = load i32, ptr %t59
  %t3464 = sext i32 %t3463 to i64
  %t3465 = sub i64 %t3464, 1
  %t3466 = mul i64 %t3465, 1
  %t3467 = add i64 0, %t3466
  %t3468 = getelementptr double, ptr %t32, i64 %t3467
  %t3469 = load double, ptr %t3468
  %t3470 = load double, ptr %t30
  %t3471 = fsub double %t3469, %t3470
  %t3472 = fcmp olt double %t3462, %t3471
  %t3473 = load double, ptr %t29
  %t3474 = load i32, ptr %t59
  %t3475 = sext i32 %t3474 to i64
  %t3476 = sub i64 %t3475, 1
  %t3477 = mul i64 %t3476, 1
  %t3478 = add i64 0, %t3477
  %t3479 = getelementptr double, ptr %t32, i64 %t3478
  %t3480 = load double, ptr %t3479
  %t3481 = load double, ptr %t30
  %t3482 = fadd double %t3480, %t3481
  %t3483 = fcmp ogt double %t3473, %t3482
  %t3484 = or i1 %t3472, %t3483
  br i1 %t3484, label %if_then259, label %bb405
if_then259:
  br label %L41227
bb405:
  %t3485 = alloca i8, i32 47
  %t3486 = getelementptr i8, ptr %t3485, i32 0
  store i8 32, ptr %t3486
  %t3487 = getelementptr i8, ptr %t3485, i32 1
  store i8 32, ptr %t3487
  %t3488 = getelementptr i8, ptr %t3485, i32 2
  store i8 32, ptr %t3488
  %t3489 = getelementptr i8, ptr %t3485, i32 3
  store i8 32, ptr %t3489
  %t3490 = getelementptr i8, ptr %t3485, i32 4
  store i8 32, ptr %t3490
  %t3491 = getelementptr i8, ptr %t3485, i32 5
  store i8 32, ptr %t3491
  %t3492 = getelementptr i8, ptr %t3485, i32 6
  store i8 32, ptr %t3492
  %t3493 = getelementptr i8, ptr %t3485, i32 7
  store i8 32, ptr %t3493
  %t3494 = getelementptr i8, ptr %t3485, i32 8
  store i8 32, ptr %t3494
  %t3495 = getelementptr i8, ptr %t3485, i32 9
  store i8 32, ptr %t3495
  %t3496 = getelementptr i8, ptr %t3485, i32 10
  store i8 32, ptr %t3496
  %t3497 = getelementptr i8, ptr %t3485, i32 11
  store i8 32, ptr %t3497
  %t3498 = getelementptr i8, ptr %t3485, i32 12
  store i8 32, ptr %t3498
  %t3499 = getelementptr i8, ptr %t3485, i32 13
  store i8 32, ptr %t3499
  %t3500 = getelementptr i8, ptr %t3485, i32 14
  store i8 32, ptr %t3500
  %t3501 = getelementptr i8, ptr %t3485, i32 15
  store i8 32, ptr %t3501
  %t3502 = getelementptr i8, ptr %t3485, i32 16
  store i8 32, ptr %t3502
  %t3503 = getelementptr i8, ptr %t3485, i32 17
  store i8 32, ptr %t3503
  %t3504 = getelementptr i8, ptr %t3485, i32 18
  store i8 32, ptr %t3504
  %t3505 = getelementptr i8, ptr %t3485, i32 19
  store i8 32, ptr %t3505
  %t3506 = getelementptr i8, ptr %t3485, i32 20
  store i8 32, ptr %t3506
  %t3507 = getelementptr i8, ptr %t3485, i32 21
  store i8 32, ptr %t3507
  %t3508 = getelementptr i8, ptr %t3485, i32 22
  store i8 32, ptr %t3508
  %t3509 = getelementptr i8, ptr %t3485, i32 23
  store i8 32, ptr %t3509
  %t3510 = getelementptr i8, ptr %t3485, i32 24
  store i8 32, ptr %t3510
  %t3511 = getelementptr i8, ptr %t3485, i32 25
  store i8 32, ptr %t3511
  %t3512 = getelementptr i8, ptr %t3485, i32 26
  store i8 32, ptr %t3512
  %t3513 = getelementptr i8, ptr %t3485, i32 27
  store i8 32, ptr %t3513
  %t3514 = getelementptr i8, ptr %t3485, i32 28
  store i8 32, ptr %t3514
  %t3515 = getelementptr i8, ptr %t3485, i32 29
  store i8 32, ptr %t3515
  %t3516 = getelementptr i8, ptr %t3485, i32 30
  store i8 84, ptr %t3516
  %t3517 = getelementptr i8, ptr %t3485, i32 31
  store i8 72, ptr %t3517
  %t3518 = getelementptr i8, ptr %t3485, i32 32
  store i8 69, ptr %t3518
  %t3519 = getelementptr i8, ptr %t3485, i32 33
  store i8 32, ptr %t3519
  %t3520 = getelementptr i8, ptr %t3485, i32 34
  store i8 76, ptr %t3520
  %t3521 = getelementptr i8, ptr %t3485, i32 35
  store i8 65, ptr %t3521
  %t3522 = getelementptr i8, ptr %t3485, i32 36
  store i8 83, ptr %t3522
  %t3523 = getelementptr i8, ptr %t3485, i32 37
  store i8 84, ptr %t3523
  %t3524 = getelementptr i8, ptr %t3485, i32 38
  store i8 32, ptr %t3524
  %t3525 = getelementptr i8, ptr %t3485, i32 39
  store i8 82, ptr %t3525
  %t3526 = getelementptr i8, ptr %t3485, i32 40
  store i8 69, ptr %t3526
  %t3527 = getelementptr i8, ptr %t3485, i32 41
  store i8 67, ptr %t3527
  %t3528 = getelementptr i8, ptr %t3485, i32 42
  store i8 32, ptr %t3528
  %t3529 = getelementptr i8, ptr %t3485, i32 43
  store i8 32, ptr %t3529
  %t3530 = getelementptr i8, ptr %t3485, i32 44
  store i8 32, ptr %t3530
  %t3531 = getelementptr i8, ptr %t3485, i32 45
  store i8 32, ptr %t3531
  %t3532 = getelementptr i8, ptr %t3485, i32 46
  store i8 32, ptr %t3532
  %t3533 = call i32 @col6forge_char_compare(ptr %t8, i32 47, ptr %t3485, i32 47)
  %t3534 = icmp ne i32 %t3533, 0
  br i1 %t3534, label %if_then260, label %bb406
if_then260:
  br label %L41231
bb406:
  %t3535 = load i32, ptr %t55
  %t3536 = load i32, ptr %t58
  %t3537 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t3538 = alloca i32, i32 1
  %t3539 = getelementptr i32, ptr %t3538, i32 0
  store i32 %t3536, ptr %t3539
  %t3540 = alloca ptr, i32 1
  %t3541 = getelementptr ptr, ptr %t3540, i32 0
  store ptr %t3539, ptr %t3541
  %t3542 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3535, ptr %t3537, ptr %t3540, ptr %t3542, i32 1, i32 0)
  br label %bb407
bb407:
  %t3543 = load i32, ptr %t45
  %t3544 = add i32 %t3543, 1
  store i32 %t3544, ptr %t45
  br label %L33170
L33250:
  %t3545 = load i32, ptr %t67
  %t3546 = load i32, ptr %t59
  %t3547 = icmp ne i32 %t3545, %t3546
  br i1 %t3547, label %if_then261, label %bb410
if_then261:
  br label %L41221
bb410:
  %t3548 = load float, ptr %t68
  %t3549 = load i32, ptr %t59
  %t3550 = sext i32 %t3549 to i64
  %t3551 = sub i64 %t3550, 1
  %t3552 = mul i64 %t3551, 1
  %t3553 = add i64 0, %t3552
  %t3554 = getelementptr float, ptr %t0, i64 %t3553
  %t3555 = load float, ptr %t3554
  %t3556 = load float, ptr %t57
  %t3557 = fsub float %t3555, %t3556
  %t3558 = fcmp olt float %t3548, %t3557
  %t3559 = load float, ptr %t68
  %t3560 = load i32, ptr %t59
  %t3561 = sext i32 %t3560 to i64
  %t3562 = sub i64 %t3561, 1
  %t3563 = mul i64 %t3562, 1
  %t3564 = add i64 0, %t3563
  %t3565 = getelementptr float, ptr %t0, i64 %t3564
  %t3566 = load float, ptr %t3565
  %t3567 = load float, ptr %t57
  %t3568 = fadd float %t3566, %t3567
  %t3569 = fcmp ogt float %t3559, %t3568
  %t3570 = or i1 %t3558, %t3569
  br i1 %t3570, label %if_then262, label %bb411
if_then262:
  br label %L41223
bb411:
  %t3571 = load float, ptr %t69
  %t3572 = load i32, ptr %t59
  %t3573 = add i32 %t3572, 1
  %t3574 = sext i32 %t3573 to i64
  %t3575 = sub i64 %t3574, 1
  %t3576 = mul i64 %t3575, 1
  %t3577 = add i64 0, %t3576
  %t3578 = getelementptr float, ptr %t0, i64 %t3577
  %t3579 = load float, ptr %t3578
  %t3580 = load float, ptr %t57
  %t3581 = fsub float %t3579, %t3580
  %t3582 = fcmp olt float %t3571, %t3581
  %t3583 = load float, ptr %t69
  %t3584 = load i32, ptr %t59
  %t3585 = add i32 %t3584, 1
  %t3586 = sext i32 %t3585 to i64
  %t3587 = sub i64 %t3586, 1
  %t3588 = mul i64 %t3587, 1
  %t3589 = add i64 0, %t3588
  %t3590 = getelementptr float, ptr %t0, i64 %t3589
  %t3591 = load float, ptr %t3590
  %t3592 = load float, ptr %t57
  %t3593 = fadd float %t3591, %t3592
  %t3594 = fcmp ogt float %t3583, %t3593
  %t3595 = or i1 %t3582, %t3594
  br i1 %t3595, label %if_then263, label %bb412
if_then263:
  br label %L41225
bb412:
  %t3596 = load i32, ptr %t59
  %t3597 = sext i32 %t3596 to i64
  %t3598 = sub i64 %t3597, 1
  %t3599 = mul i64 %t3598, 1
  %t3600 = add i64 0, %t3599
  %t3601 = mul i64 %t3600, 20
  %t3602 = getelementptr i8, ptr %t5, i64 %t3601
  %t3603 = call i32 @col6forge_char_compare(ptr %t4, i32 20, ptr %t3602, i32 20)
  %t3604 = icmp ne i32 %t3603, 0
  br i1 %t3604, label %if_then264, label %bb413
if_then264:
  br label %L41229
bb413:
  %t3605 = load i32, ptr %t25
  %t3606 = trunc i32 %t3605 to i1
  %t3607 = load i32, ptr %t59
  %t3608 = sext i32 %t3607 to i64
  %t3609 = sub i64 %t3608, 1
  %t3610 = mul i64 %t3609, 1
  %t3611 = add i64 0, %t3610
  %t3612 = getelementptr i32, ptr %t26, i64 %t3611
  %t3613 = load i32, ptr %t3612
  %t3614 = trunc i32 %t3613 to i1
  %t3615 = xor i1 %t3614, true
  %t3616 = and i1 %t3606, %t3615
  %t3617 = load i32, ptr %t25
  %t3618 = trunc i32 %t3617 to i1
  %t3619 = xor i1 %t3618, true
  %t3620 = load i32, ptr %t59
  %t3621 = sext i32 %t3620 to i64
  %t3622 = sub i64 %t3621, 1
  %t3623 = mul i64 %t3622, 1
  %t3624 = add i64 0, %t3623
  %t3625 = getelementptr i32, ptr %t26, i64 %t3624
  %t3626 = load i32, ptr %t3625
  %t3627 = trunc i32 %t3626 to i1
  %t3628 = and i1 %t3619, %t3627
  %t3629 = or i1 %t3616, %t3628
  br i1 %t3629, label %if_then265, label %bb414
if_then265:
  br label %L41233
bb414:
  %t3630 = load double, ptr %t31
  %t3631 = load i32, ptr %t59
  %t3632 = sext i32 %t3631 to i64
  %t3633 = sub i64 %t3632, 1
  %t3634 = mul i64 %t3633, 1
  %t3635 = add i64 0, %t3634
  %t3636 = getelementptr double, ptr %t32, i64 %t3635
  %t3637 = load double, ptr %t3636
  %t3638 = load double, ptr %t30
  %t3639 = fsub double %t3637, %t3638
  %t3640 = fcmp olt double %t3630, %t3639
  %t3641 = load double, ptr %t31
  %t3642 = load i32, ptr %t59
  %t3643 = sext i32 %t3642 to i64
  %t3644 = sub i64 %t3643, 1
  %t3645 = mul i64 %t3644, 1
  %t3646 = add i64 0, %t3645
  %t3647 = getelementptr double, ptr %t32, i64 %t3646
  %t3648 = load double, ptr %t3647
  %t3649 = load double, ptr %t30
  %t3650 = fadd double %t3648, %t3649
  %t3651 = fcmp ogt double %t3641, %t3650
  %t3652 = or i1 %t3640, %t3651
  br i1 %t3652, label %if_then266, label %bb415
if_then266:
  br label %L41227
bb415:
  %t3653 = alloca i8, i32 47
  %t3654 = getelementptr i8, ptr %t3653, i32 0
  store i8 32, ptr %t3654
  %t3655 = getelementptr i8, ptr %t3653, i32 1
  store i8 32, ptr %t3655
  %t3656 = getelementptr i8, ptr %t3653, i32 2
  store i8 32, ptr %t3656
  %t3657 = getelementptr i8, ptr %t3653, i32 3
  store i8 32, ptr %t3657
  %t3658 = getelementptr i8, ptr %t3653, i32 4
  store i8 32, ptr %t3658
  %t3659 = getelementptr i8, ptr %t3653, i32 5
  store i8 32, ptr %t3659
  %t3660 = getelementptr i8, ptr %t3653, i32 6
  store i8 32, ptr %t3660
  %t3661 = getelementptr i8, ptr %t3653, i32 7
  store i8 32, ptr %t3661
  %t3662 = getelementptr i8, ptr %t3653, i32 8
  store i8 32, ptr %t3662
  %t3663 = getelementptr i8, ptr %t3653, i32 9
  store i8 32, ptr %t3663
  %t3664 = getelementptr i8, ptr %t3653, i32 10
  store i8 32, ptr %t3664
  %t3665 = getelementptr i8, ptr %t3653, i32 11
  store i8 32, ptr %t3665
  %t3666 = getelementptr i8, ptr %t3653, i32 12
  store i8 32, ptr %t3666
  %t3667 = getelementptr i8, ptr %t3653, i32 13
  store i8 32, ptr %t3667
  %t3668 = getelementptr i8, ptr %t3653, i32 14
  store i8 32, ptr %t3668
  %t3669 = getelementptr i8, ptr %t3653, i32 15
  store i8 32, ptr %t3669
  %t3670 = getelementptr i8, ptr %t3653, i32 16
  store i8 32, ptr %t3670
  %t3671 = getelementptr i8, ptr %t3653, i32 17
  store i8 32, ptr %t3671
  %t3672 = getelementptr i8, ptr %t3653, i32 18
  store i8 32, ptr %t3672
  %t3673 = getelementptr i8, ptr %t3653, i32 19
  store i8 32, ptr %t3673
  %t3674 = getelementptr i8, ptr %t3653, i32 20
  store i8 32, ptr %t3674
  %t3675 = getelementptr i8, ptr %t3653, i32 21
  store i8 32, ptr %t3675
  %t3676 = getelementptr i8, ptr %t3653, i32 22
  store i8 32, ptr %t3676
  %t3677 = getelementptr i8, ptr %t3653, i32 23
  store i8 32, ptr %t3677
  %t3678 = getelementptr i8, ptr %t3653, i32 24
  store i8 32, ptr %t3678
  %t3679 = getelementptr i8, ptr %t3653, i32 25
  store i8 32, ptr %t3679
  %t3680 = getelementptr i8, ptr %t3653, i32 26
  store i8 32, ptr %t3680
  %t3681 = getelementptr i8, ptr %t3653, i32 27
  store i8 32, ptr %t3681
  %t3682 = getelementptr i8, ptr %t3653, i32 28
  store i8 32, ptr %t3682
  %t3683 = getelementptr i8, ptr %t3653, i32 29
  store i8 32, ptr %t3683
  %t3684 = getelementptr i8, ptr %t3653, i32 30
  store i8 32, ptr %t3684
  %t3685 = getelementptr i8, ptr %t3653, i32 31
  store i8 32, ptr %t3685
  %t3686 = getelementptr i8, ptr %t3653, i32 32
  store i8 32, ptr %t3686
  %t3687 = getelementptr i8, ptr %t3653, i32 33
  store i8 32, ptr %t3687
  %t3688 = getelementptr i8, ptr %t3653, i32 34
  store i8 32, ptr %t3688
  %t3689 = getelementptr i8, ptr %t3653, i32 35
  store i8 78, ptr %t3689
  %t3690 = getelementptr i8, ptr %t3653, i32 36
  store i8 69, ptr %t3690
  %t3691 = getelementptr i8, ptr %t3653, i32 37
  store i8 88, ptr %t3691
  %t3692 = getelementptr i8, ptr %t3653, i32 38
  store i8 84, ptr %t3692
  %t3693 = getelementptr i8, ptr %t3653, i32 39
  store i8 32, ptr %t3693
  %t3694 = getelementptr i8, ptr %t3653, i32 40
  store i8 84, ptr %t3694
  %t3695 = getelementptr i8, ptr %t3653, i32 41
  store i8 79, ptr %t3695
  %t3696 = getelementptr i8, ptr %t3653, i32 42
  store i8 32, ptr %t3696
  %t3697 = getelementptr i8, ptr %t3653, i32 43
  store i8 76, ptr %t3697
  %t3698 = getelementptr i8, ptr %t3653, i32 44
  store i8 65, ptr %t3698
  %t3699 = getelementptr i8, ptr %t3653, i32 45
  store i8 83, ptr %t3699
  %t3700 = getelementptr i8, ptr %t3653, i32 46
  store i8 84, ptr %t3700
  %t3701 = call i32 @col6forge_char_compare(ptr %t9, i32 47, ptr %t3653, i32 47)
  %t3702 = icmp ne i32 %t3701, 0
  br i1 %t3702, label %if_then267, label %bb416
if_then267:
  br label %L41231
bb416:
  %t3703 = load i32, ptr %t55
  %t3704 = load i32, ptr %t58
  %t3705 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t3706 = alloca i32, i32 1
  %t3707 = getelementptr i32, ptr %t3706, i32 0
  store i32 %t3704, ptr %t3707
  %t3708 = alloca ptr, i32 1
  %t3709 = getelementptr ptr, ptr %t3708, i32 0
  store ptr %t3707, ptr %t3709
  %t3710 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3703, ptr %t3705, ptr %t3708, ptr %t3710, i32 1, i32 0)
  br label %bb417
bb417:
  %t3711 = load i32, ptr %t45
  %t3712 = add i32 %t3711, 1
  store i32 %t3712, ptr %t45
  %t3713 = load i32, ptr %t63
  %t3714 = icmp eq i32 %t3713, 6
  br i1 %t3714, label %if_then268, label %bb419
if_then268:
  br label %L33360
bb419:
  br label %L33190
L33260:
  %t3715 = load i32, ptr %t60
  %t3716 = load i32, ptr %t70
  %t3717 = icmp ne i32 %t3715, %t3716
  br i1 %t3717, label %if_then269, label %bb421
if_then269:
  br label %L41221
bb421:
  %t3718 = load float, ptr %t61
  %t3719 = load i32, ptr %t70
  %t3720 = sext i32 %t3719 to i64
  %t3721 = sub i64 %t3720, 1
  %t3722 = mul i64 %t3721, 1
  %t3723 = add i64 0, %t3722
  %t3724 = getelementptr float, ptr %t0, i64 %t3723
  %t3725 = load float, ptr %t3724
  %t3726 = load float, ptr %t57
  %t3727 = fsub float %t3725, %t3726
  %t3728 = fcmp olt float %t3718, %t3727
  %t3729 = load float, ptr %t61
  %t3730 = load i32, ptr %t70
  %t3731 = sext i32 %t3730 to i64
  %t3732 = sub i64 %t3731, 1
  %t3733 = mul i64 %t3732, 1
  %t3734 = add i64 0, %t3733
  %t3735 = getelementptr float, ptr %t0, i64 %t3734
  %t3736 = load float, ptr %t3735
  %t3737 = load float, ptr %t57
  %t3738 = fadd float %t3736, %t3737
  %t3739 = fcmp ogt float %t3729, %t3738
  %t3740 = or i1 %t3728, %t3739
  br i1 %t3740, label %if_then270, label %bb422
if_then270:
  br label %L41223
bb422:
  %t3741 = load float, ptr %t62
  %t3742 = load i32, ptr %t70
  %t3743 = add i32 %t3742, 1
  %t3744 = sext i32 %t3743 to i64
  %t3745 = sub i64 %t3744, 1
  %t3746 = mul i64 %t3745, 1
  %t3747 = add i64 0, %t3746
  %t3748 = getelementptr float, ptr %t0, i64 %t3747
  %t3749 = load float, ptr %t3748
  %t3750 = load float, ptr %t57
  %t3751 = fsub float %t3749, %t3750
  %t3752 = fcmp olt float %t3741, %t3751
  %t3753 = load float, ptr %t62
  %t3754 = load i32, ptr %t70
  %t3755 = add i32 %t3754, 1
  %t3756 = sext i32 %t3755 to i64
  %t3757 = sub i64 %t3756, 1
  %t3758 = mul i64 %t3757, 1
  %t3759 = add i64 0, %t3758
  %t3760 = getelementptr float, ptr %t0, i64 %t3759
  %t3761 = load float, ptr %t3760
  %t3762 = load float, ptr %t57
  %t3763 = fadd float %t3761, %t3762
  %t3764 = fcmp ogt float %t3753, %t3763
  %t3765 = or i1 %t3752, %t3764
  br i1 %t3765, label %if_then271, label %bb423
if_then271:
  br label %L41225
bb423:
  %t3766 = load i32, ptr %t70
  %t3767 = sext i32 %t3766 to i64
  %t3768 = sub i64 %t3767, 1
  %t3769 = mul i64 %t3768, 1
  %t3770 = add i64 0, %t3769
  %t3771 = mul i64 %t3770, 20
  %t3772 = getelementptr i8, ptr %t5, i64 %t3771
  %t3773 = call i32 @col6forge_char_compare(ptr %t2, i32 20, ptr %t3772, i32 20)
  %t3774 = icmp ne i32 %t3773, 0
  br i1 %t3774, label %if_then272, label %bb424
if_then272:
  br label %L41229
bb424:
  %t3775 = load i32, ptr %t23
  %t3776 = trunc i32 %t3775 to i1
  %t3777 = load i32, ptr %t70
  %t3778 = sext i32 %t3777 to i64
  %t3779 = sub i64 %t3778, 1
  %t3780 = mul i64 %t3779, 1
  %t3781 = add i64 0, %t3780
  %t3782 = getelementptr i32, ptr %t26, i64 %t3781
  %t3783 = load i32, ptr %t3782
  %t3784 = trunc i32 %t3783 to i1
  %t3785 = xor i1 %t3784, true
  %t3786 = and i1 %t3776, %t3785
  %t3787 = load i32, ptr %t23
  %t3788 = trunc i32 %t3787 to i1
  %t3789 = xor i1 %t3788, true
  %t3790 = load i32, ptr %t70
  %t3791 = sext i32 %t3790 to i64
  %t3792 = sub i64 %t3791, 1
  %t3793 = mul i64 %t3792, 1
  %t3794 = add i64 0, %t3793
  %t3795 = getelementptr i32, ptr %t26, i64 %t3794
  %t3796 = load i32, ptr %t3795
  %t3797 = trunc i32 %t3796 to i1
  %t3798 = and i1 %t3789, %t3797
  %t3799 = or i1 %t3786, %t3798
  br i1 %t3799, label %if_then273, label %bb425
if_then273:
  br label %L41233
bb425:
  %t3800 = load double, ptr %t28
  %t3801 = load i32, ptr %t70
  %t3802 = sext i32 %t3801 to i64
  %t3803 = sub i64 %t3802, 1
  %t3804 = mul i64 %t3803, 1
  %t3805 = add i64 0, %t3804
  %t3806 = getelementptr double, ptr %t32, i64 %t3805
  %t3807 = load double, ptr %t3806
  %t3808 = load double, ptr %t30
  %t3809 = fsub double %t3807, %t3808
  %t3810 = fcmp olt double %t3800, %t3809
  %t3811 = load double, ptr %t28
  %t3812 = load i32, ptr %t70
  %t3813 = sext i32 %t3812 to i64
  %t3814 = sub i64 %t3813, 1
  %t3815 = mul i64 %t3814, 1
  %t3816 = add i64 0, %t3815
  %t3817 = getelementptr double, ptr %t32, i64 %t3816
  %t3818 = load double, ptr %t3817
  %t3819 = load double, ptr %t30
  %t3820 = fadd double %t3818, %t3819
  %t3821 = fcmp ogt double %t3811, %t3820
  %t3822 = or i1 %t3810, %t3821
  br i1 %t3822, label %if_then274, label %bb426
if_then274:
  br label %L41227
bb426:
  %t3823 = alloca i8, i32 51
  %t3824 = getelementptr i8, ptr %t3823, i32 0
  store i8 32, ptr %t3824
  %t3825 = getelementptr i8, ptr %t3823, i32 1
  store i8 32, ptr %t3825
  %t3826 = getelementptr i8, ptr %t3823, i32 2
  store i8 32, ptr %t3826
  %t3827 = getelementptr i8, ptr %t3823, i32 3
  store i8 32, ptr %t3827
  %t3828 = getelementptr i8, ptr %t3823, i32 4
  store i8 32, ptr %t3828
  %t3829 = getelementptr i8, ptr %t3823, i32 5
  store i8 32, ptr %t3829
  %t3830 = getelementptr i8, ptr %t3823, i32 6
  store i8 32, ptr %t3830
  %t3831 = getelementptr i8, ptr %t3823, i32 7
  store i8 32, ptr %t3831
  %t3832 = getelementptr i8, ptr %t3823, i32 8
  store i8 32, ptr %t3832
  %t3833 = getelementptr i8, ptr %t3823, i32 9
  store i8 32, ptr %t3833
  %t3834 = getelementptr i8, ptr %t3823, i32 10
  store i8 32, ptr %t3834
  %t3835 = getelementptr i8, ptr %t3823, i32 11
  store i8 32, ptr %t3835
  %t3836 = getelementptr i8, ptr %t3823, i32 12
  store i8 32, ptr %t3836
  %t3837 = getelementptr i8, ptr %t3823, i32 13
  store i8 32, ptr %t3837
  %t3838 = getelementptr i8, ptr %t3823, i32 14
  store i8 32, ptr %t3838
  %t3839 = getelementptr i8, ptr %t3823, i32 15
  store i8 32, ptr %t3839
  %t3840 = getelementptr i8, ptr %t3823, i32 16
  store i8 32, ptr %t3840
  %t3841 = getelementptr i8, ptr %t3823, i32 17
  store i8 32, ptr %t3841
  %t3842 = getelementptr i8, ptr %t3823, i32 18
  store i8 32, ptr %t3842
  %t3843 = getelementptr i8, ptr %t3823, i32 19
  store i8 32, ptr %t3843
  %t3844 = getelementptr i8, ptr %t3823, i32 20
  store i8 32, ptr %t3844
  %t3845 = getelementptr i8, ptr %t3823, i32 21
  store i8 32, ptr %t3845
  %t3846 = getelementptr i8, ptr %t3823, i32 22
  store i8 32, ptr %t3846
  %t3847 = getelementptr i8, ptr %t3823, i32 23
  store i8 32, ptr %t3847
  %t3848 = getelementptr i8, ptr %t3823, i32 24
  store i8 32, ptr %t3848
  %t3849 = getelementptr i8, ptr %t3823, i32 25
  store i8 32, ptr %t3849
  %t3850 = getelementptr i8, ptr %t3823, i32 26
  store i8 32, ptr %t3850
  %t3851 = getelementptr i8, ptr %t3823, i32 27
  store i8 32, ptr %t3851
  %t3852 = getelementptr i8, ptr %t3823, i32 28
  store i8 32, ptr %t3852
  %t3853 = getelementptr i8, ptr %t3823, i32 29
  store i8 32, ptr %t3853
  %t3854 = getelementptr i8, ptr %t3823, i32 30
  store i8 84, ptr %t3854
  %t3855 = getelementptr i8, ptr %t3823, i32 31
  store i8 72, ptr %t3855
  %t3856 = getelementptr i8, ptr %t3823, i32 32
  store i8 69, ptr %t3856
  %t3857 = getelementptr i8, ptr %t3823, i32 33
  store i8 32, ptr %t3857
  %t3858 = getelementptr i8, ptr %t3823, i32 34
  store i8 69, ptr %t3858
  %t3859 = getelementptr i8, ptr %t3823, i32 35
  store i8 78, ptr %t3859
  %t3860 = getelementptr i8, ptr %t3823, i32 36
  store i8 68, ptr %t3860
  %t3861 = getelementptr i8, ptr %t3823, i32 37
  store i8 32, ptr %t3861
  %t3862 = getelementptr i8, ptr %t3823, i32 38
  store i8 32, ptr %t3862
  %t3863 = getelementptr i8, ptr %t3823, i32 39
  store i8 32, ptr %t3863
  %t3864 = getelementptr i8, ptr %t3823, i32 40
  store i8 32, ptr %t3864
  %t3865 = getelementptr i8, ptr %t3823, i32 41
  store i8 32, ptr %t3865
  %t3866 = getelementptr i8, ptr %t3823, i32 42
  store i8 32, ptr %t3866
  %t3867 = getelementptr i8, ptr %t3823, i32 43
  store i8 32, ptr %t3867
  %t3868 = getelementptr i8, ptr %t3823, i32 44
  store i8 32, ptr %t3868
  %t3869 = getelementptr i8, ptr %t3823, i32 45
  store i8 32, ptr %t3869
  %t3870 = getelementptr i8, ptr %t3823, i32 46
  store i8 32, ptr %t3870
  %t3871 = getelementptr i8, ptr %t3823, i32 47
  store i8 32, ptr %t3871
  %t3872 = getelementptr i8, ptr %t3823, i32 48
  store i8 32, ptr %t3872
  %t3873 = getelementptr i8, ptr %t3823, i32 49
  store i8 32, ptr %t3873
  %t3874 = getelementptr i8, ptr %t3823, i32 50
  store i8 32, ptr %t3874
  %t3875 = call i32 @col6forge_char_compare(ptr %t10, i32 51, ptr %t3823, i32 51)
  %t3876 = icmp ne i32 %t3875, 0
  br i1 %t3876, label %if_then275, label %bb427
if_then275:
  br label %L41231
bb427:
  %t3877 = load i32, ptr %t55
  %t3878 = load i32, ptr %t58
  %t3879 = getelementptr [19 x i8], ptr @str16, i32 0, i32 0
  %t3880 = alloca i32, i32 1
  %t3881 = getelementptr i32, ptr %t3880, i32 0
  store i32 %t3878, ptr %t3881
  %t3882 = alloca ptr, i32 1
  %t3883 = getelementptr ptr, ptr %t3882, i32 0
  store ptr %t3881, ptr %t3883
  %t3884 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3877, ptr %t3879, ptr %t3882, ptr %t3884, i32 1, i32 0)
  br label %bb428
bb428:
  %t3885 = load i32, ptr %t45
  %t3886 = add i32 %t3885, 1
  store i32 %t3886, ptr %t45
  br label %L33210
L41277:
  %t3887 = load i32, ptr %t55
  %t3888 = load i32, ptr %t58
  %t3889 = load i32, ptr %t58
  %t3890 = load i32, ptr %t59
  %t3891 = getelementptr [77 x i8], ptr @str70, i32 0, i32 0
  %t3892 = alloca i32, i32 2
  %t3893 = getelementptr i32, ptr %t3892, i32 0
  store i32 %t3889, ptr %t3893
  %t3894 = getelementptr i32, ptr %t3892, i32 1
  store i32 %t3890, ptr %t3894
  %t3895 = alloca ptr, i32 2
  %t3896 = getelementptr ptr, ptr %t3895, i32 0
  store ptr %t3893, ptr %t3896
  %t3897 = getelementptr ptr, ptr %t3895, i32 1
  store ptr %t3894, ptr %t3897
  %t3898 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3887, ptr %t3891, ptr %t3895, ptr %t3898, i32 2, i32 0)
  br label %bb431
bb431:
  %t3899 = load i32, ptr %t46
  %t3900 = add i32 %t3899, 1
  store i32 %t3900, ptr %t46
  %t3901 = load i32, ptr %t63
  switch i32 %t3901, label %L41279 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41279:
  %t3902 = load i32, ptr %t55
  %t3903 = load i32, ptr %t58
  %t3904 = load i32, ptr %t58
  %t3905 = load i32, ptr %t59
  %t3906 = getelementptr [79 x i8], ptr @str71, i32 0, i32 0
  %t3907 = alloca i32, i32 2
  %t3908 = getelementptr i32, ptr %t3907, i32 0
  store i32 %t3904, ptr %t3908
  %t3909 = getelementptr i32, ptr %t3907, i32 1
  store i32 %t3905, ptr %t3909
  %t3910 = alloca ptr, i32 2
  %t3911 = getelementptr ptr, ptr %t3910, i32 0
  store ptr %t3908, ptr %t3911
  %t3912 = getelementptr ptr, ptr %t3910, i32 1
  store ptr %t3909, ptr %t3912
  %t3913 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3902, ptr %t3906, ptr %t3910, ptr %t3913, i32 2, i32 0)
  br label %bb434
bb434:
  %t3914 = load i32, ptr %t46
  %t3915 = add i32 %t3914, 1
  store i32 %t3915, ptr %t46
  %t3916 = load i32, ptr %t63
  switch i32 %t3916, label %L41281 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41281:
  %t3917 = load i32, ptr %t55
  %t3918 = load i32, ptr %t58
  %t3919 = load i32, ptr %t58
  %t3920 = load i32, ptr %t59
  %t3921 = getelementptr [79 x i8], ptr @str72, i32 0, i32 0
  %t3922 = alloca i32, i32 2
  %t3923 = getelementptr i32, ptr %t3922, i32 0
  store i32 %t3919, ptr %t3923
  %t3924 = getelementptr i32, ptr %t3922, i32 1
  store i32 %t3920, ptr %t3924
  %t3925 = alloca ptr, i32 2
  %t3926 = getelementptr ptr, ptr %t3925, i32 0
  store ptr %t3923, ptr %t3926
  %t3927 = getelementptr ptr, ptr %t3925, i32 1
  store ptr %t3924, ptr %t3927
  %t3928 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3917, ptr %t3921, ptr %t3925, ptr %t3928, i32 2, i32 0)
  br label %bb437
bb437:
  %t3929 = load i32, ptr %t46
  %t3930 = add i32 %t3929, 1
  store i32 %t3930, ptr %t46
  %t3931 = load i32, ptr %t63
  switch i32 %t3931, label %L41283 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41283:
  %t3932 = load i32, ptr %t55
  %t3933 = load i32, ptr %t58
  %t3934 = load i32, ptr %t58
  %t3935 = load i32, ptr %t59
  %t3936 = getelementptr [79 x i8], ptr @str73, i32 0, i32 0
  %t3937 = alloca i32, i32 2
  %t3938 = getelementptr i32, ptr %t3937, i32 0
  store i32 %t3934, ptr %t3938
  %t3939 = getelementptr i32, ptr %t3937, i32 1
  store i32 %t3935, ptr %t3939
  %t3940 = alloca ptr, i32 2
  %t3941 = getelementptr ptr, ptr %t3940, i32 0
  store ptr %t3938, ptr %t3941
  %t3942 = getelementptr ptr, ptr %t3940, i32 1
  store ptr %t3939, ptr %t3942
  %t3943 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3932, ptr %t3936, ptr %t3940, ptr %t3943, i32 2, i32 0)
  br label %bb440
bb440:
  %t3944 = load i32, ptr %t46
  %t3945 = add i32 %t3944, 1
  store i32 %t3945, ptr %t46
  %t3946 = load i32, ptr %t63
  switch i32 %t3946, label %L41285 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41285:
  %t3947 = load i32, ptr %t55
  %t3948 = load i32, ptr %t58
  %t3949 = load i32, ptr %t58
  %t3950 = load i32, ptr %t59
  %t3951 = getelementptr [81 x i8], ptr @str74, i32 0, i32 0
  %t3952 = alloca i32, i32 2
  %t3953 = getelementptr i32, ptr %t3952, i32 0
  store i32 %t3949, ptr %t3953
  %t3954 = getelementptr i32, ptr %t3952, i32 1
  store i32 %t3950, ptr %t3954
  %t3955 = alloca ptr, i32 2
  %t3956 = getelementptr ptr, ptr %t3955, i32 0
  store ptr %t3953, ptr %t3956
  %t3957 = getelementptr ptr, ptr %t3955, i32 1
  store ptr %t3954, ptr %t3957
  %t3958 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3947, ptr %t3951, ptr %t3955, ptr %t3958, i32 2, i32 0)
  br label %bb443
bb443:
  %t3959 = load i32, ptr %t46
  %t3960 = add i32 %t3959, 1
  store i32 %t3960, ptr %t46
  %t3961 = load i32, ptr %t63
  switch i32 %t3961, label %L41287 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41287:
  %t3962 = load i32, ptr %t55
  %t3963 = load i32, ptr %t58
  %t3964 = load i32, ptr %t58
  %t3965 = load i32, ptr %t59
  %t3966 = getelementptr [79 x i8], ptr @str75, i32 0, i32 0
  %t3967 = alloca i32, i32 2
  %t3968 = getelementptr i32, ptr %t3967, i32 0
  store i32 %t3964, ptr %t3968
  %t3969 = getelementptr i32, ptr %t3967, i32 1
  store i32 %t3965, ptr %t3969
  %t3970 = alloca ptr, i32 2
  %t3971 = getelementptr ptr, ptr %t3970, i32 0
  store ptr %t3968, ptr %t3971
  %t3972 = getelementptr ptr, ptr %t3970, i32 1
  store ptr %t3969, ptr %t3972
  %t3973 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3962, ptr %t3966, ptr %t3970, ptr %t3973, i32 2, i32 0)
  br label %bb446
bb446:
  %t3974 = load i32, ptr %t46
  %t3975 = add i32 %t3974, 1
  store i32 %t3975, ptr %t46
  %t3976 = load i32, ptr %t63
  switch i32 %t3976, label %L41289 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41289:
  %t3977 = load i32, ptr %t55
  %t3978 = load i32, ptr %t58
  %t3979 = load i32, ptr %t58
  %t3980 = load i32, ptr %t59
  %t3981 = getelementptr [79 x i8], ptr @str76, i32 0, i32 0
  %t3982 = alloca i32, i32 2
  %t3983 = getelementptr i32, ptr %t3982, i32 0
  store i32 %t3979, ptr %t3983
  %t3984 = getelementptr i32, ptr %t3982, i32 1
  store i32 %t3980, ptr %t3984
  %t3985 = alloca ptr, i32 2
  %t3986 = getelementptr ptr, ptr %t3985, i32 0
  store ptr %t3983, ptr %t3986
  %t3987 = getelementptr ptr, ptr %t3985, i32 1
  store ptr %t3984, ptr %t3987
  %t3988 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3977, ptr %t3981, ptr %t3985, ptr %t3988, i32 2, i32 0)
  br label %bb449
bb449:
  %t3989 = load i32, ptr %t46
  %t3990 = add i32 %t3989, 1
  store i32 %t3990, ptr %t46
  %t3991 = load i32, ptr %t63
  switch i32 %t3991, label %L41291 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41291:
  %t3992 = load i32, ptr %t55
  %t3993 = load i32, ptr %t58
  %t3994 = load i32, ptr %t58
  %t3995 = load i32, ptr %t59
  %t3996 = getelementptr [83 x i8], ptr @str77, i32 0, i32 0
  %t3997 = alloca i32, i32 2
  %t3998 = getelementptr i32, ptr %t3997, i32 0
  store i32 %t3994, ptr %t3998
  %t3999 = getelementptr i32, ptr %t3997, i32 1
  store i32 %t3995, ptr %t3999
  %t4000 = alloca ptr, i32 2
  %t4001 = getelementptr ptr, ptr %t4000, i32 0
  store ptr %t3998, ptr %t4001
  %t4002 = getelementptr ptr, ptr %t4000, i32 1
  store ptr %t3999, ptr %t4002
  %t4003 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t3992, ptr %t3996, ptr %t4000, ptr %t4003, i32 2, i32 0)
  br label %bb452
bb452:
  %t4004 = load i32, ptr %t46
  %t4005 = add i32 %t4004, 1
  store i32 %t4005, ptr %t46
  %t4006 = load i32, ptr %t63
  switch i32 %t4006, label %L41293 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41293:
  %t4007 = load i32, ptr %t55
  %t4008 = load i32, ptr %t58
  %t4009 = load i32, ptr %t58
  %t4010 = load i32, ptr %t59
  %t4011 = getelementptr [79 x i8], ptr @str78, i32 0, i32 0
  %t4012 = alloca i32, i32 2
  %t4013 = getelementptr i32, ptr %t4012, i32 0
  store i32 %t4009, ptr %t4013
  %t4014 = getelementptr i32, ptr %t4012, i32 1
  store i32 %t4010, ptr %t4014
  %t4015 = alloca ptr, i32 2
  %t4016 = getelementptr ptr, ptr %t4015, i32 0
  store ptr %t4013, ptr %t4016
  %t4017 = getelementptr ptr, ptr %t4015, i32 1
  store ptr %t4014, ptr %t4017
  %t4018 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4007, ptr %t4011, ptr %t4015, ptr %t4018, i32 2, i32 0)
  br label %bb455
bb455:
  %t4019 = load i32, ptr %t46
  %t4020 = add i32 %t4019, 1
  store i32 %t4020, ptr %t46
  %t4021 = load i32, ptr %t63
  switch i32 %t4021, label %L41222 [
    i32 1, label %L33520
    i32 2, label %L33540
    i32 3, label %L33560
    i32 4, label %L33580
    i32 5, label %L33600
  ]
L41222:
  br label %L41224
L41224:
  br label %L41226
L41226:
  br label %L41228
L41228:
  br label %L41230
L41230:
  br label %L41232
L41232:
  br label %L41234
L41234:
  br label %L41278
L41278:
  br label %L41280
L41280:
  br label %L41282
L41282:
  br label %L41284
L41284:
  br label %L41286
L41286:
  br label %L41288
L41288:
  br label %L41290
L41290:
  br label %L41292
L41292:
  br label %L41294
L41294:
  br label %L33610
L33610:
  br label %bb474
bb474:
  %t4022 = load i32, ptr %t45
  %t4023 = load i32, ptr %t46
  %t4024 = add i32 %t4022, %t4023
  %t4025 = load i32, ptr %t47
  %t4026 = add i32 %t4024, %t4025
  %t4027 = load i32, ptr %t48
  %t4028 = add i32 %t4026, %t4027
  store i32 %t4028, ptr %t50
  %t4029 = load i32, ptr %t53
  %t4030 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4029, ptr %t4030, ptr null, ptr null, i32 0, i32 0)
  br label %bb476
bb476:
  %t4031 = load i32, ptr %t53
  %t4032 = getelementptr [82 x i8], ptr @str10, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4031, ptr %t4032, ptr null, ptr null, i32 0, i32 0)
  br label %bb477
bb477:
  %t4033 = load i32, ptr %t53
  %t4034 = getelementptr [3 x i8], ptr @str8, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4033, ptr %t4034, ptr null, ptr null, i32 0, i32 0)
  br label %bb478
bb478:
  %t4035 = load i32, ptr %t53
  %t4036 = load i32, ptr %t45
  %t4037 = getelementptr [40 x i8], ptr @str79, i32 0, i32 0
  %t4038 = alloca i32, i32 1
  %t4039 = getelementptr i32, ptr %t4038, i32 0
  store i32 %t4036, ptr %t4039
  %t4040 = alloca ptr, i32 1
  %t4041 = getelementptr ptr, ptr %t4040, i32 0
  store ptr %t4039, ptr %t4041
  %t4042 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4035, ptr %t4037, ptr %t4040, ptr %t4042, i32 1, i32 0)
  br label %bb479
bb479:
  %t4043 = load i32, ptr %t53
  %t4044 = load i32, ptr %t46
  %t4045 = getelementptr [40 x i8], ptr @str80, i32 0, i32 0
  %t4046 = alloca i32, i32 1
  %t4047 = getelementptr i32, ptr %t4046, i32 0
  store i32 %t4044, ptr %t4047
  %t4048 = alloca ptr, i32 1
  %t4049 = getelementptr ptr, ptr %t4048, i32 0
  store ptr %t4047, ptr %t4049
  %t4050 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4043, ptr %t4045, ptr %t4048, ptr %t4050, i32 1, i32 0)
  br label %bb480
bb480:
  %t4051 = load i32, ptr %t53
  %t4052 = load i32, ptr %t47
  %t4053 = getelementptr [41 x i8], ptr @str81, i32 0, i32 0
  %t4054 = alloca i32, i32 1
  %t4055 = getelementptr i32, ptr %t4054, i32 0
  store i32 %t4052, ptr %t4055
  %t4056 = alloca ptr, i32 1
  %t4057 = getelementptr ptr, ptr %t4056, i32 0
  store ptr %t4055, ptr %t4057
  %t4058 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4051, ptr %t4053, ptr %t4056, ptr %t4058, i32 1, i32 0)
  br label %bb481
bb481:
  %t4059 = load i32, ptr %t53
  %t4060 = load i32, ptr %t48
  %t4061 = getelementptr [52 x i8], ptr @str82, i32 0, i32 0
  %t4062 = alloca i32, i32 1
  %t4063 = getelementptr i32, ptr %t4062, i32 0
  store i32 %t4060, ptr %t4063
  %t4064 = alloca ptr, i32 1
  %t4065 = getelementptr ptr, ptr %t4064, i32 0
  store ptr %t4063, ptr %t4065
  %t4066 = getelementptr [2 x i8], ptr @str12, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4059, ptr %t4061, ptr %t4064, ptr %t4066, i32 1, i32 0)
  br label %bb482
bb482:
  %t4067 = load i32, ptr %t53
  %t4068 = load i32, ptr %t50
  %t4069 = load i32, ptr %t50
  %t4070 = load i32, ptr %t49
  %t4071 = getelementptr [49 x i8], ptr @str83, i32 0, i32 0
  %t4072 = alloca i32, i32 2
  %t4073 = getelementptr i32, ptr %t4072, i32 0
  store i32 %t4069, ptr %t4073
  %t4074 = getelementptr i32, ptr %t4072, i32 1
  store i32 %t4070, ptr %t4074
  %t4075 = alloca ptr, i32 2
  %t4076 = getelementptr ptr, ptr %t4075, i32 0
  store ptr %t4073, ptr %t4076
  %t4077 = getelementptr ptr, ptr %t4075, i32 1
  store ptr %t4074, ptr %t4077
  %t4078 = getelementptr [3 x i8], ptr @str20, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4067, ptr %t4071, ptr %t4075, ptr %t4078, i32 2, i32 0)
  br label %bb483
bb483:
  %t4079 = load i32, ptr %t53
  %t4080 = getelementptr [49 x i8], ptr @str84, i32 0, i32 0
  %t4081 = alloca i32, i32 4
  %t4082 = getelementptr i32, ptr %t4081, i32 0
  store i32 5, ptr %t4082
  %t4083 = getelementptr i32, ptr %t4081, i32 1
  store i32 5, ptr %t4083
  %t4084 = getelementptr i32, ptr %t4081, i32 2
  store i32 5, ptr %t4084
  %t4085 = getelementptr i32, ptr %t4081, i32 3
  store i32 5, ptr %t4085
  %t4086 = alloca ptr, i32 6
  %t4087 = getelementptr ptr, ptr %t4086, i32 0
  store ptr %t4082, ptr %t4087
  %t4088 = getelementptr ptr, ptr %t4086, i32 1
  store ptr %t4083, ptr %t4088
  %t4089 = getelementptr ptr, ptr %t4086, i32 2
  store ptr %t38, ptr %t4089
  %t4090 = getelementptr ptr, ptr %t4086, i32 3
  store ptr %t4084, ptr %t4090
  %t4091 = getelementptr ptr, ptr %t4086, i32 4
  store ptr %t4085, ptr %t4091
  %t4092 = getelementptr ptr, ptr %t4086, i32 5
  store ptr %t38, ptr %t4092
  %t4093 = getelementptr [7 x i8], ptr @str4, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4079, ptr %t4080, ptr %t4086, ptr %t4093, i32 6, i32 0)
  br label %bb484
bb484:
  %t4094 = load i32, ptr %t53
  %t4095 = getelementptr [44 x i8], ptr @str85, i32 0, i32 0
  %t4096 = alloca i32, i32 8
  %t4097 = getelementptr i32, ptr %t4096, i32 0
  store i32 13, ptr %t4097
  %t4098 = getelementptr i32, ptr %t4096, i32 1
  store i32 13, ptr %t4098
  %t4099 = getelementptr i32, ptr %t4096, i32 2
  store i32 20, ptr %t4099
  %t4100 = getelementptr i32, ptr %t4096, i32 3
  store i32 20, ptr %t4100
  %t4101 = getelementptr i32, ptr %t4096, i32 4
  store i32 10, ptr %t4101
  %t4102 = getelementptr i32, ptr %t4096, i32 5
  store i32 10, ptr %t4102
  %t4103 = getelementptr i32, ptr %t4096, i32 6
  store i32 13, ptr %t4103
  %t4104 = getelementptr i32, ptr %t4096, i32 7
  store i32 13, ptr %t4104
  %t4105 = alloca ptr, i32 12
  %t4106 = getelementptr ptr, ptr %t4105, i32 0
  store ptr %t4097, ptr %t4106
  %t4107 = getelementptr ptr, ptr %t4105, i32 1
  store ptr %t4098, ptr %t4107
  %t4108 = getelementptr ptr, ptr %t4105, i32 2
  store ptr %t42, ptr %t4108
  %t4109 = getelementptr ptr, ptr %t4105, i32 3
  store ptr %t4099, ptr %t4109
  %t4110 = getelementptr ptr, ptr %t4105, i32 4
  store ptr %t4100, ptr %t4110
  %t4111 = getelementptr ptr, ptr %t4105, i32 5
  store ptr %t40, ptr %t4111
  %t4112 = getelementptr ptr, ptr %t4105, i32 6
  store ptr %t4101, ptr %t4112
  %t4113 = getelementptr ptr, ptr %t4105, i32 7
  store ptr %t4102, ptr %t4113
  %t4114 = getelementptr ptr, ptr %t4105, i32 8
  store ptr %t41, ptr %t4114
  %t4115 = getelementptr ptr, ptr %t4105, i32 9
  store ptr %t4103, ptr %t4115
  %t4116 = getelementptr ptr, ptr %t4105, i32 10
  store ptr %t4104, ptr %t4116
  %t4117 = getelementptr ptr, ptr %t4105, i32 11
  store ptr %t44, ptr %t4117
  %t4118 = getelementptr [13 x i8], ptr @str86, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4094, ptr %t4095, ptr %t4105, ptr %t4118, i32 12, i32 0)
  br label %bb485
bb485:
  %t4119 = load i32, ptr %t53
  %t4120 = getelementptr [79 x i8], ptr @str87, i32 0, i32 0
  call i32 @col6forge_write_v(i32 %t4119, ptr %t4120, ptr null, ptr null, i32 0, i32 0)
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
  br label %bb526
bb526:
  call void @col6forge_stop_report(i32 0, i32 -2147483648, ptr null, i32 0)
  call void @exit(i32 0)
  unreachable
exit:
  ret void
}
define void @sn913_(ptr %arg0, ptr %arg1, ptr %arg2, ptr %arg3, ptr %arg4, ptr %arg5, ptr %arg6, ptr %arg7, i64 %arg8, i64 %arg9) {
entry:
  %t0 = trunc i64 %arg8 to i32
  %t1 = trunc i64 %arg9 to i32
  %t2 = alloca float, i32 5
  %t3 = alloca float, i32 5
  %t4 = alloca i32, i32 5
  %t5 = alloca i32, i32 5
  %t6 = alloca double, i32 5
  %t7 = alloca double, i32 5
  %t8 = alloca i8, i32 100
  %t9 = alloca i8, i32 100
  %t10 = alloca i32
  br label %bb0
bb0:
  %t11 = sext i32 1 to i64
  %t12 = sub i64 %t11, 1
  %t13 = mul i64 %t12, 1
  %t14 = add i64 0, %t13
  %t15 = getelementptr float, ptr %t2, i64 %t14
  store float 1.0e0, ptr %t15
  %t16 = sext i32 2 to i64
  %t17 = sub i64 %t16, 1
  %t18 = mul i64 %t17, 1
  %t19 = add i64 0, %t18
  %t20 = getelementptr float, ptr %t2, i64 %t19
  store float 2.0e0, ptr %t20
  %t21 = sext i32 3 to i64
  %t22 = sub i64 %t21, 1
  %t23 = mul i64 %t22, 1
  %t24 = add i64 0, %t23
  %t25 = getelementptr float, ptr %t2, i64 %t24
  store float 3.0e0, ptr %t25
  %t26 = sext i32 4 to i64
  %t27 = sub i64 %t26, 1
  %t28 = mul i64 %t27, 1
  %t29 = add i64 0, %t28
  %t30 = getelementptr float, ptr %t2, i64 %t29
  store float 4.0e0, ptr %t30
  %t31 = sext i32 5 to i64
  %t32 = sub i64 %t31, 1
  %t33 = mul i64 %t32, 1
  %t34 = add i64 0, %t33
  %t35 = getelementptr float, ptr %t2, i64 %t34
  store float 5.0e0, ptr %t35
  %t36 = sext i32 1 to i64
  %t37 = sub i64 %t36, 1
  %t38 = mul i64 %t37, 1
  %t39 = add i64 0, %t38
  %t40 = getelementptr float, ptr %t3, i64 %t39
  store float 1.2000000476837158e0, ptr %t40
  %t41 = sext i32 2 to i64
  %t42 = sub i64 %t41, 1
  %t43 = mul i64 %t42, 1
  %t44 = add i64 0, %t43
  %t45 = getelementptr float, ptr %t3, i64 %t44
  store float 2.299999952316284e0, ptr %t45
  %t46 = sext i32 3 to i64
  %t47 = sub i64 %t46, 1
  %t48 = mul i64 %t47, 1
  %t49 = add i64 0, %t48
  %t50 = getelementptr float, ptr %t3, i64 %t49
  store float 3.5e0, ptr %t50
  %t51 = sext i32 4 to i64
  %t52 = sub i64 %t51, 1
  %t53 = mul i64 %t52, 1
  %t54 = add i64 0, %t53
  %t55 = getelementptr float, ptr %t3, i64 %t54
  store float 4.449999809265137e0, ptr %t55
  %t56 = sext i32 5 to i64
  %t57 = sub i64 %t56, 1
  %t58 = mul i64 %t57, 1
  %t59 = add i64 0, %t58
  %t60 = getelementptr float, ptr %t3, i64 %t59
  store float 4.5e1, ptr %t60
  %t61 = sext i32 1 to i64
  %t62 = sub i64 %t61, 1
  %t63 = mul i64 %t62, 1
  %t64 = add i64 0, %t63
  %t65 = mul i64 %t64, 20
  %t66 = getelementptr i8, ptr %t8, i64 %t65
  %t67 = alloca i8, i32 20
  %t68 = getelementptr i8, ptr %t67, i32 0
  store i8 65, ptr %t68
  %t69 = getelementptr i8, ptr %t67, i32 1
  store i8 65, ptr %t69
  %t70 = getelementptr i8, ptr %t67, i32 2
  store i8 65, ptr %t70
  %t71 = getelementptr i8, ptr %t67, i32 3
  store i8 65, ptr %t71
  %t72 = getelementptr i8, ptr %t67, i32 4
  store i8 76, ptr %t72
  %t73 = getelementptr i8, ptr %t67, i32 5
  store i8 75, ptr %t73
  %t74 = getelementptr i8, ptr %t67, i32 6
  store i8 74, ptr %t74
  %t75 = getelementptr i8, ptr %t67, i32 7
  store i8 72, ptr %t75
  %t76 = getelementptr i8, ptr %t67, i32 8
  store i8 71, ptr %t76
  %t77 = getelementptr i8, ptr %t67, i32 9
  store i8 70, ptr %t77
  %t78 = getelementptr i8, ptr %t67, i32 10
  store i8 65, ptr %t78
  %t79 = getelementptr i8, ptr %t67, i32 11
  store i8 83, ptr %t79
  %t80 = getelementptr i8, ptr %t67, i32 12
  store i8 69, ptr %t80
  %t81 = getelementptr i8, ptr %t67, i32 13
  store i8 82, ptr %t81
  %t82 = getelementptr i8, ptr %t67, i32 14
  store i8 84, ptr %t82
  %t83 = getelementptr i8, ptr %t67, i32 15
  store i8 89, ptr %t83
  %t84 = getelementptr i8, ptr %t67, i32 16
  store i8 85, ptr %t84
  %t85 = getelementptr i8, ptr %t67, i32 17
  store i8 73, ptr %t85
  %t86 = getelementptr i8, ptr %t67, i32 18
  store i8 79, ptr %t86
  %t87 = getelementptr i8, ptr %t67, i32 19
  store i8 80, ptr %t87
  %t88 = alloca i32
  store i32 0, ptr %t88
  br label %str_loop_cond0
str_loop_cond0:
  %t89 = load i32, ptr %t88
  %t90 = icmp slt i32 %t89, 20
  br i1 %t90, label %str_loop_body1, label %str_loop_end5
str_loop_body1:
  %t91 = icmp slt i32 %t89, 20
  br i1 %t91, label %str_copy2, label %str_pad3
str_copy2:
  %t92 = getelementptr i8, ptr %t67, i32 %t89
  %t93 = load i8, ptr %t92
  %t94 = getelementptr i8, ptr %t66, i32 %t89
  store i8 %t93, ptr %t94
  br label %str_loop_inc4
str_pad3:
  %t95 = getelementptr i8, ptr %t66, i32 %t89
  store i8 32, ptr %t95
  br label %str_loop_inc4
str_loop_inc4:
  %t96 = add i32 %t89, 1
  store i32 %t96, ptr %t88
  br label %str_loop_cond0
str_loop_end5:
  %t97 = sext i32 2 to i64
  %t98 = sub i64 %t97, 1
  %t99 = mul i64 %t98, 1
  %t100 = add i64 0, %t99
  %t101 = mul i64 %t100, 20
  %t102 = getelementptr i8, ptr %t8, i64 %t101
  %t103 = alloca i8, i32 20
  %t104 = getelementptr i8, ptr %t103, i32 0
  store i8 75, ptr %t104
  %t105 = getelementptr i8, ptr %t103, i32 1
  store i8 68, ptr %t105
  %t106 = getelementptr i8, ptr %t103, i32 2
  store i8 74, ptr %t106
  %t107 = getelementptr i8, ptr %t103, i32 3
  store i8 70, ptr %t107
  %t108 = getelementptr i8, ptr %t103, i32 4
  store i8 76, ptr %t108
  %t109 = getelementptr i8, ptr %t103, i32 5
  store i8 75, ptr %t109
  %t110 = getelementptr i8, ptr %t103, i32 6
  store i8 74, ptr %t110
  %t111 = getelementptr i8, ptr %t103, i32 7
  store i8 69, ptr %t111
  %t112 = getelementptr i8, ptr %t103, i32 8
  store i8 79, ptr %t112
  %t113 = getelementptr i8, ptr %t103, i32 9
  store i8 73, ptr %t113
  %t114 = getelementptr i8, ptr %t103, i32 10
  store i8 84, ptr %t114
  %t115 = getelementptr i8, ptr %t103, i32 11
  store i8 77, ptr %t115
  %t116 = getelementptr i8, ptr %t103, i32 12
  store i8 78, ptr %t116
  %t117 = getelementptr i8, ptr %t103, i32 13
  store i8 86, ptr %t117
  %t118 = getelementptr i8, ptr %t103, i32 14
  store i8 32, ptr %t118
  %t119 = getelementptr i8, ptr %t103, i32 15
  store i8 69, ptr %t119
  %t120 = getelementptr i8, ptr %t103, i32 16
  store i8 32, ptr %t120
  %t121 = getelementptr i8, ptr %t103, i32 17
  store i8 67, ptr %t121
  %t122 = getelementptr i8, ptr %t103, i32 18
  store i8 74, ptr %t122
  %t123 = getelementptr i8, ptr %t103, i32 19
  store i8 70, ptr %t123
  %t124 = alloca i32
  store i32 0, ptr %t124
  br label %str_loop_cond6
str_loop_cond6:
  %t125 = load i32, ptr %t124
  %t126 = icmp slt i32 %t125, 20
  br i1 %t126, label %str_loop_body7, label %str_loop_end11
str_loop_body7:
  %t127 = icmp slt i32 %t125, 20
  br i1 %t127, label %str_copy8, label %str_pad9
str_copy8:
  %t128 = getelementptr i8, ptr %t103, i32 %t125
  %t129 = load i8, ptr %t128
  %t130 = getelementptr i8, ptr %t102, i32 %t125
  store i8 %t129, ptr %t130
  br label %str_loop_inc10
str_pad9:
  %t131 = getelementptr i8, ptr %t102, i32 %t125
  store i8 32, ptr %t131
  br label %str_loop_inc10
str_loop_inc10:
  %t132 = add i32 %t125, 1
  store i32 %t132, ptr %t124
  br label %str_loop_cond6
str_loop_end11:
  %t133 = sext i32 3 to i64
  %t134 = sub i64 %t133, 1
  %t135 = mul i64 %t134, 1
  %t136 = add i64 0, %t135
  %t137 = mul i64 %t136, 20
  %t138 = getelementptr i8, ptr %t8, i64 %t137
  %t139 = alloca i8, i32 20
  %t140 = getelementptr i8, ptr %t139, i32 0
  store i8 67, ptr %t140
  %t141 = getelementptr i8, ptr %t139, i32 1
  store i8 68, ptr %t141
  %t142 = getelementptr i8, ptr %t139, i32 2
  store i8 70, ptr %t142
  %t143 = getelementptr i8, ptr %t139, i32 3
  store i8 69, ptr %t143
  %t144 = getelementptr i8, ptr %t139, i32 4
  store i8 74, ptr %t144
  %t145 = getelementptr i8, ptr %t139, i32 5
  store i8 72, ptr %t145
  %t146 = getelementptr i8, ptr %t139, i32 6
  store i8 70, ptr %t146
  %t147 = getelementptr i8, ptr %t139, i32 7
  store i8 75, ptr %t147
  %t148 = getelementptr i8, ptr %t139, i32 8
  store i8 76, ptr %t148
  %t149 = getelementptr i8, ptr %t139, i32 9
  store i8 77, ptr %t149
  %t150 = getelementptr i8, ptr %t139, i32 10
  store i8 32, ptr %t150
  %t151 = getelementptr i8, ptr %t139, i32 11
  store i8 67, ptr %t151
  %t152 = getelementptr i8, ptr %t139, i32 12
  store i8 78, ptr %t152
  %t153 = getelementptr i8, ptr %t139, i32 13
  store i8 66, ptr %t153
  %t154 = getelementptr i8, ptr %t139, i32 14
  store i8 32, ptr %t154
  %t155 = getelementptr i8, ptr %t139, i32 15
  store i8 70, ptr %t155
  %t156 = getelementptr i8, ptr %t139, i32 16
  store i8 72, ptr %t156
  %t157 = getelementptr i8, ptr %t139, i32 17
  store i8 71, ptr %t157
  %t158 = getelementptr i8, ptr %t139, i32 18
  store i8 68, ptr %t158
  %t159 = getelementptr i8, ptr %t139, i32 19
  store i8 67, ptr %t159
  %t160 = alloca i32
  store i32 0, ptr %t160
  br label %str_loop_cond12
str_loop_cond12:
  %t161 = load i32, ptr %t160
  %t162 = icmp slt i32 %t161, 20
  br i1 %t162, label %str_loop_body13, label %str_loop_end17
str_loop_body13:
  %t163 = icmp slt i32 %t161, 20
  br i1 %t163, label %str_copy14, label %str_pad15
str_copy14:
  %t164 = getelementptr i8, ptr %t139, i32 %t161
  %t165 = load i8, ptr %t164
  %t166 = getelementptr i8, ptr %t138, i32 %t161
  store i8 %t165, ptr %t166
  br label %str_loop_inc16
str_pad15:
  %t167 = getelementptr i8, ptr %t138, i32 %t161
  store i8 32, ptr %t167
  br label %str_loop_inc16
str_loop_inc16:
  %t168 = add i32 %t161, 1
  store i32 %t168, ptr %t160
  br label %str_loop_cond12
str_loop_end17:
  %t169 = sext i32 4 to i64
  %t170 = sub i64 %t169, 1
  %t171 = mul i64 %t170, 1
  %t172 = add i64 0, %t171
  %t173 = mul i64 %t172, 20
  %t174 = getelementptr i8, ptr %t8, i64 %t173
  %t175 = alloca i8, i32 20
  %t176 = getelementptr i8, ptr %t175, i32 0
  store i8 76, ptr %t176
  %t177 = getelementptr i8, ptr %t175, i32 1
  store i8 75, ptr %t177
  %t178 = getelementptr i8, ptr %t175, i32 2
  store i8 74, ptr %t178
  %t179 = getelementptr i8, ptr %t175, i32 3
  store i8 72, ptr %t179
  %t180 = getelementptr i8, ptr %t175, i32 4
  store i8 78, ptr %t180
  %t181 = getelementptr i8, ptr %t175, i32 5
  store i8 72, ptr %t181
  %t182 = getelementptr i8, ptr %t175, i32 6
  store i8 66, ptr %t182
  %t183 = getelementptr i8, ptr %t175, i32 7
  store i8 74, ptr %t183
  %t184 = getelementptr i8, ptr %t175, i32 8
  store i8 77, ptr %t184
  %t185 = getelementptr i8, ptr %t175, i32 9
  store i8 86, ptr %t185
  %t186 = getelementptr i8, ptr %t175, i32 10
  store i8 75, ptr %t186
  %t187 = getelementptr i8, ptr %t175, i32 11
  store i8 44, ptr %t187
  %t188 = getelementptr i8, ptr %t175, i32 12
  store i8 70, ptr %t188
  %t189 = getelementptr i8, ptr %t175, i32 13
  store i8 73, ptr %t189
  %t190 = getelementptr i8, ptr %t175, i32 14
  store i8 74, ptr %t190
  %t191 = getelementptr i8, ptr %t175, i32 15
  store i8 32, ptr %t191
  %t192 = getelementptr i8, ptr %t175, i32 16
  store i8 78, ptr %t192
  %t193 = getelementptr i8, ptr %t175, i32 17
  store i8 86, ptr %t193
  %t194 = getelementptr i8, ptr %t175, i32 18
  store i8 72, ptr %t194
  %t195 = getelementptr i8, ptr %t175, i32 19
  store i8 68, ptr %t195
  %t196 = alloca i32
  store i32 0, ptr %t196
  br label %str_loop_cond18
str_loop_cond18:
  %t197 = load i32, ptr %t196
  %t198 = icmp slt i32 %t197, 20
  br i1 %t198, label %str_loop_body19, label %str_loop_end23
str_loop_body19:
  %t199 = icmp slt i32 %t197, 20
  br i1 %t199, label %str_copy20, label %str_pad21
str_copy20:
  %t200 = getelementptr i8, ptr %t175, i32 %t197
  %t201 = load i8, ptr %t200
  %t202 = getelementptr i8, ptr %t174, i32 %t197
  store i8 %t201, ptr %t202
  br label %str_loop_inc22
str_pad21:
  %t203 = getelementptr i8, ptr %t174, i32 %t197
  store i8 32, ptr %t203
  br label %str_loop_inc22
str_loop_inc22:
  %t204 = add i32 %t197, 1
  store i32 %t204, ptr %t196
  br label %str_loop_cond18
str_loop_end23:
  %t205 = sext i32 5 to i64
  %t206 = sub i64 %t205, 1
  %t207 = mul i64 %t206, 1
  %t208 = add i64 0, %t207
  %t209 = mul i64 %t208, 20
  %t210 = getelementptr i8, ptr %t8, i64 %t209
  %t211 = alloca i8, i32 20
  %t212 = getelementptr i8, ptr %t211, i32 0
  store i8 74, ptr %t212
  %t213 = getelementptr i8, ptr %t211, i32 1
  store i8 72, ptr %t213
  %t214 = getelementptr i8, ptr %t211, i32 2
  store i8 71, ptr %t214
  %t215 = getelementptr i8, ptr %t211, i32 3
  store i8 70, ptr %t215
  %t216 = getelementptr i8, ptr %t211, i32 4
  store i8 75, ptr %t216
  %t217 = getelementptr i8, ptr %t211, i32 5
  store i8 68, ptr %t217
  %t218 = getelementptr i8, ptr %t211, i32 6
  store i8 74, ptr %t218
  %t219 = getelementptr i8, ptr %t211, i32 7
  store i8 74, ptr %t219
  %t220 = getelementptr i8, ptr %t211, i32 8
  store i8 83, ptr %t220
  %t221 = getelementptr i8, ptr %t211, i32 9
  store i8 76, ptr %t221
  %t222 = getelementptr i8, ptr %t211, i32 10
  store i8 68, ptr %t222
  %t223 = getelementptr i8, ptr %t211, i32 11
  store i8 75, ptr %t223
  %t224 = getelementptr i8, ptr %t211, i32 12
  store i8 70, ptr %t224
  %t225 = getelementptr i8, ptr %t211, i32 13
  store i8 74, ptr %t225
  %t226 = getelementptr i8, ptr %t211, i32 14
  store i8 68, ptr %t226
  %t227 = getelementptr i8, ptr %t211, i32 15
  store i8 75, ptr %t227
  %t228 = getelementptr i8, ptr %t211, i32 16
  store i8 74, ptr %t228
  %t229 = getelementptr i8, ptr %t211, i32 17
  store i8 70, ptr %t229
  %t230 = getelementptr i8, ptr %t211, i32 18
  store i8 83, ptr %t230
  %t231 = getelementptr i8, ptr %t211, i32 19
  store i8 76, ptr %t231
  %t232 = alloca i32
  store i32 0, ptr %t232
  br label %str_loop_cond24
str_loop_cond24:
  %t233 = load i32, ptr %t232
  %t234 = icmp slt i32 %t233, 20
  br i1 %t234, label %str_loop_body25, label %str_loop_end29
str_loop_body25:
  %t235 = icmp slt i32 %t233, 20
  br i1 %t235, label %str_copy26, label %str_pad27
str_copy26:
  %t236 = getelementptr i8, ptr %t211, i32 %t233
  %t237 = load i8, ptr %t236
  %t238 = getelementptr i8, ptr %t210, i32 %t233
  store i8 %t237, ptr %t238
  br label %str_loop_inc28
str_pad27:
  %t239 = getelementptr i8, ptr %t210, i32 %t233
  store i8 32, ptr %t239
  br label %str_loop_inc28
str_loop_inc28:
  %t240 = add i32 %t233, 1
  store i32 %t240, ptr %t232
  br label %str_loop_cond24
str_loop_end29:
  %t241 = sext i32 1 to i64
  %t242 = sub i64 %t241, 1
  %t243 = mul i64 %t242, 1
  %t244 = add i64 0, %t243
  %t245 = mul i64 %t244, 20
  %t246 = getelementptr i8, ptr %t9, i64 %t245
  %t247 = alloca i8, i32 20
  %t248 = getelementptr i8, ptr %t247, i32 0
  store i8 65, ptr %t248
  %t249 = getelementptr i8, ptr %t247, i32 1
  store i8 65, ptr %t249
  %t250 = getelementptr i8, ptr %t247, i32 2
  store i8 65, ptr %t250
  %t251 = getelementptr i8, ptr %t247, i32 3
  store i8 65, ptr %t251
  %t252 = getelementptr i8, ptr %t247, i32 4
  store i8 76, ptr %t252
  %t253 = getelementptr i8, ptr %t247, i32 5
  store i8 83, ptr %t253
  %t254 = getelementptr i8, ptr %t247, i32 6
  store i8 68, ptr %t254
  %t255 = getelementptr i8, ptr %t247, i32 7
  store i8 69, ptr %t255
  %t256 = getelementptr i8, ptr %t247, i32 8
  store i8 70, ptr %t256
  %t257 = getelementptr i8, ptr %t247, i32 9
  store i8 67, ptr %t257
  %t258 = getelementptr i8, ptr %t247, i32 10
  store i8 65, ptr %t258
  %t259 = getelementptr i8, ptr %t247, i32 11
  store i8 83, ptr %t259
  %t260 = getelementptr i8, ptr %t247, i32 12
  store i8 69, ptr %t260
  %t261 = getelementptr i8, ptr %t247, i32 13
  store i8 82, ptr %t261
  %t262 = getelementptr i8, ptr %t247, i32 14
  store i8 84, ptr %t262
  %t263 = getelementptr i8, ptr %t247, i32 15
  store i8 89, ptr %t263
  %t264 = getelementptr i8, ptr %t247, i32 16
  store i8 85, ptr %t264
  %t265 = getelementptr i8, ptr %t247, i32 17
  store i8 73, ptr %t265
  %t266 = getelementptr i8, ptr %t247, i32 18
  store i8 79, ptr %t266
  %t267 = getelementptr i8, ptr %t247, i32 19
  store i8 80, ptr %t267
  %t268 = alloca i32
  store i32 0, ptr %t268
  br label %str_loop_cond30
str_loop_cond30:
  %t269 = load i32, ptr %t268
  %t270 = icmp slt i32 %t269, 20
  br i1 %t270, label %str_loop_body31, label %str_loop_end35
str_loop_body31:
  %t271 = icmp slt i32 %t269, 20
  br i1 %t271, label %str_copy32, label %str_pad33
str_copy32:
  %t272 = getelementptr i8, ptr %t247, i32 %t269
  %t273 = load i8, ptr %t272
  %t274 = getelementptr i8, ptr %t246, i32 %t269
  store i8 %t273, ptr %t274
  br label %str_loop_inc34
str_pad33:
  %t275 = getelementptr i8, ptr %t246, i32 %t269
  store i8 32, ptr %t275
  br label %str_loop_inc34
str_loop_inc34:
  %t276 = add i32 %t269, 1
  store i32 %t276, ptr %t268
  br label %str_loop_cond30
str_loop_end35:
  %t277 = sext i32 2 to i64
  %t278 = sub i64 %t277, 1
  %t279 = mul i64 %t278, 1
  %t280 = add i64 0, %t279
  %t281 = mul i64 %t280, 20
  %t282 = getelementptr i8, ptr %t9, i64 %t281
  %t283 = alloca i8, i32 20
  %t284 = getelementptr i8, ptr %t283, i32 0
  store i8 75, ptr %t284
  %t285 = getelementptr i8, ptr %t283, i32 1
  store i8 68, ptr %t285
  %t286 = getelementptr i8, ptr %t283, i32 2
  store i8 68, ptr %t286
  %t287 = getelementptr i8, ptr %t283, i32 3
  store i8 70, ptr %t287
  %t288 = getelementptr i8, ptr %t283, i32 4
  store i8 70, ptr %t288
  %t289 = getelementptr i8, ptr %t283, i32 5
  store i8 69, ptr %t289
  %t290 = getelementptr i8, ptr %t283, i32 6
  store i8 74, ptr %t290
  %t291 = getelementptr i8, ptr %t283, i32 7
  store i8 69, ptr %t291
  %t292 = getelementptr i8, ptr %t283, i32 8
  store i8 79, ptr %t292
  %t293 = getelementptr i8, ptr %t283, i32 9
  store i8 73, ptr %t293
  %t294 = getelementptr i8, ptr %t283, i32 10
  store i8 84, ptr %t294
  %t295 = getelementptr i8, ptr %t283, i32 11
  store i8 77, ptr %t295
  %t296 = getelementptr i8, ptr %t283, i32 12
  store i8 78, ptr %t296
  %t297 = getelementptr i8, ptr %t283, i32 13
  store i8 86, ptr %t297
  %t298 = getelementptr i8, ptr %t283, i32 14
  store i8 32, ptr %t298
  %t299 = getelementptr i8, ptr %t283, i32 15
  store i8 69, ptr %t299
  %t300 = getelementptr i8, ptr %t283, i32 16
  store i8 32, ptr %t300
  %t301 = getelementptr i8, ptr %t283, i32 17
  store i8 67, ptr %t301
  %t302 = getelementptr i8, ptr %t283, i32 18
  store i8 74, ptr %t302
  %t303 = getelementptr i8, ptr %t283, i32 19
  store i8 70, ptr %t303
  %t304 = alloca i32
  store i32 0, ptr %t304
  br label %str_loop_cond36
str_loop_cond36:
  %t305 = load i32, ptr %t304
  %t306 = icmp slt i32 %t305, 20
  br i1 %t306, label %str_loop_body37, label %str_loop_end41
str_loop_body37:
  %t307 = icmp slt i32 %t305, 20
  br i1 %t307, label %str_copy38, label %str_pad39
str_copy38:
  %t308 = getelementptr i8, ptr %t283, i32 %t305
  %t309 = load i8, ptr %t308
  %t310 = getelementptr i8, ptr %t282, i32 %t305
  store i8 %t309, ptr %t310
  br label %str_loop_inc40
str_pad39:
  %t311 = getelementptr i8, ptr %t282, i32 %t305
  store i8 32, ptr %t311
  br label %str_loop_inc40
str_loop_inc40:
  %t312 = add i32 %t305, 1
  store i32 %t312, ptr %t304
  br label %str_loop_cond36
str_loop_end41:
  %t313 = sext i32 3 to i64
  %t314 = sub i64 %t313, 1
  %t315 = mul i64 %t314, 1
  %t316 = add i64 0, %t315
  %t317 = mul i64 %t316, 20
  %t318 = getelementptr i8, ptr %t9, i64 %t317
  %t319 = alloca i8, i32 20
  %t320 = getelementptr i8, ptr %t319, i32 0
  store i8 67, ptr %t320
  %t321 = getelementptr i8, ptr %t319, i32 1
  store i8 68, ptr %t321
  %t322 = getelementptr i8, ptr %t319, i32 2
  store i8 70, ptr %t322
  %t323 = getelementptr i8, ptr %t319, i32 3
  store i8 69, ptr %t323
  %t324 = getelementptr i8, ptr %t319, i32 4
  store i8 74, ptr %t324
  %t325 = getelementptr i8, ptr %t319, i32 5
  store i8 72, ptr %t325
  %t326 = getelementptr i8, ptr %t319, i32 6
  store i8 70, ptr %t326
  %t327 = getelementptr i8, ptr %t319, i32 7
  store i8 75, ptr %t327
  %t328 = getelementptr i8, ptr %t319, i32 8
  store i8 76, ptr %t328
  %t329 = getelementptr i8, ptr %t319, i32 9
  store i8 77, ptr %t329
  %t330 = getelementptr i8, ptr %t319, i32 10
  store i8 32, ptr %t330
  %t331 = getelementptr i8, ptr %t319, i32 11
  store i8 32, ptr %t331
  %t332 = getelementptr i8, ptr %t319, i32 12
  store i8 32, ptr %t332
  %t333 = getelementptr i8, ptr %t319, i32 13
  store i8 32, ptr %t333
  %t334 = getelementptr i8, ptr %t319, i32 14
  store i8 32, ptr %t334
  %t335 = getelementptr i8, ptr %t319, i32 15
  store i8 68, ptr %t335
  %t336 = getelementptr i8, ptr %t319, i32 16
  store i8 72, ptr %t336
  %t337 = getelementptr i8, ptr %t319, i32 17
  store i8 71, ptr %t337
  %t338 = getelementptr i8, ptr %t319, i32 18
  store i8 68, ptr %t338
  %t339 = getelementptr i8, ptr %t319, i32 19
  store i8 67, ptr %t339
  %t340 = alloca i32
  store i32 0, ptr %t340
  br label %str_loop_cond42
str_loop_cond42:
  %t341 = load i32, ptr %t340
  %t342 = icmp slt i32 %t341, 20
  br i1 %t342, label %str_loop_body43, label %str_loop_end47
str_loop_body43:
  %t343 = icmp slt i32 %t341, 20
  br i1 %t343, label %str_copy44, label %str_pad45
str_copy44:
  %t344 = getelementptr i8, ptr %t319, i32 %t341
  %t345 = load i8, ptr %t344
  %t346 = getelementptr i8, ptr %t318, i32 %t341
  store i8 %t345, ptr %t346
  br label %str_loop_inc46
str_pad45:
  %t347 = getelementptr i8, ptr %t318, i32 %t341
  store i8 32, ptr %t347
  br label %str_loop_inc46
str_loop_inc46:
  %t348 = add i32 %t341, 1
  store i32 %t348, ptr %t340
  br label %str_loop_cond42
str_loop_end47:
  %t349 = sext i32 4 to i64
  %t350 = sub i64 %t349, 1
  %t351 = mul i64 %t350, 1
  %t352 = add i64 0, %t351
  %t353 = mul i64 %t352, 20
  %t354 = getelementptr i8, ptr %t9, i64 %t353
  %t355 = alloca i8, i32 20
  %t356 = getelementptr i8, ptr %t355, i32 0
  store i8 76, ptr %t356
  %t357 = getelementptr i8, ptr %t355, i32 1
  store i8 46, ptr %t357
  %t358 = getelementptr i8, ptr %t355, i32 2
  store i8 46, ptr %t358
  %t359 = getelementptr i8, ptr %t355, i32 3
  store i8 46, ptr %t359
  %t360 = getelementptr i8, ptr %t355, i32 4
  store i8 78, ptr %t360
  %t361 = getelementptr i8, ptr %t355, i32 5
  store i8 72, ptr %t361
  %t362 = getelementptr i8, ptr %t355, i32 6
  store i8 66, ptr %t362
  %t363 = getelementptr i8, ptr %t355, i32 7
  store i8 74, ptr %t363
  %t364 = getelementptr i8, ptr %t355, i32 8
  store i8 77, ptr %t364
  %t365 = getelementptr i8, ptr %t355, i32 9
  store i8 86, ptr %t365
  %t366 = getelementptr i8, ptr %t355, i32 10
  store i8 75, ptr %t366
  %t367 = getelementptr i8, ptr %t355, i32 11
  store i8 44, ptr %t367
  %t368 = getelementptr i8, ptr %t355, i32 12
  store i8 70, ptr %t368
  %t369 = getelementptr i8, ptr %t355, i32 13
  store i8 73, ptr %t369
  %t370 = getelementptr i8, ptr %t355, i32 14
  store i8 74, ptr %t370
  %t371 = getelementptr i8, ptr %t355, i32 15
  store i8 32, ptr %t371
  %t372 = getelementptr i8, ptr %t355, i32 16
  store i8 78, ptr %t372
  %t373 = getelementptr i8, ptr %t355, i32 17
  store i8 86, ptr %t373
  %t374 = getelementptr i8, ptr %t355, i32 18
  store i8 72, ptr %t374
  %t375 = getelementptr i8, ptr %t355, i32 19
  store i8 68, ptr %t375
  %t376 = alloca i32
  store i32 0, ptr %t376
  br label %str_loop_cond48
str_loop_cond48:
  %t377 = load i32, ptr %t376
  %t378 = icmp slt i32 %t377, 20
  br i1 %t378, label %str_loop_body49, label %str_loop_end53
str_loop_body49:
  %t379 = icmp slt i32 %t377, 20
  br i1 %t379, label %str_copy50, label %str_pad51
str_copy50:
  %t380 = getelementptr i8, ptr %t355, i32 %t377
  %t381 = load i8, ptr %t380
  %t382 = getelementptr i8, ptr %t354, i32 %t377
  store i8 %t381, ptr %t382
  br label %str_loop_inc52
str_pad51:
  %t383 = getelementptr i8, ptr %t354, i32 %t377
  store i8 32, ptr %t383
  br label %str_loop_inc52
str_loop_inc52:
  %t384 = add i32 %t377, 1
  store i32 %t384, ptr %t376
  br label %str_loop_cond48
str_loop_end53:
  %t385 = sext i32 5 to i64
  %t386 = sub i64 %t385, 1
  %t387 = mul i64 %t386, 1
  %t388 = add i64 0, %t387
  %t389 = mul i64 %t388, 20
  %t390 = getelementptr i8, ptr %t9, i64 %t389
  %t391 = alloca i8, i32 20
  %t392 = getelementptr i8, ptr %t391, i32 0
  store i8 76, ptr %t392
  %t393 = getelementptr i8, ptr %t391, i32 1
  store i8 75, ptr %t393
  %t394 = getelementptr i8, ptr %t391, i32 2
  store i8 74, ptr %t394
  %t395 = getelementptr i8, ptr %t391, i32 3
  store i8 72, ptr %t395
  %t396 = getelementptr i8, ptr %t391, i32 4
  store i8 68, ptr %t396
  %t397 = getelementptr i8, ptr %t391, i32 5
  store i8 78, ptr %t397
  %t398 = getelementptr i8, ptr %t391, i32 6
  store i8 77, ptr %t398
  %t399 = getelementptr i8, ptr %t391, i32 7
  store i8 86, ptr %t399
  %t400 = getelementptr i8, ptr %t391, i32 8
  store i8 72, ptr %t400
  %t401 = getelementptr i8, ptr %t391, i32 9
  store i8 78, ptr %t401
  %t402 = getelementptr i8, ptr %t391, i32 10
  store i8 69, ptr %t402
  %t403 = getelementptr i8, ptr %t391, i32 11
  store i8 85, ptr %t403
  %t404 = getelementptr i8, ptr %t391, i32 12
  store i8 89, ptr %t404
  %t405 = getelementptr i8, ptr %t391, i32 13
  store i8 72, ptr %t405
  %t406 = getelementptr i8, ptr %t391, i32 14
  store i8 66, ptr %t406
  %t407 = getelementptr i8, ptr %t391, i32 15
  store i8 68, ptr %t407
  %t408 = getelementptr i8, ptr %t391, i32 16
  store i8 71, ptr %t408
  %t409 = getelementptr i8, ptr %t391, i32 17
  store i8 72, ptr %t409
  %t410 = getelementptr i8, ptr %t391, i32 18
  store i8 67, ptr %t410
  %t411 = getelementptr i8, ptr %t391, i32 19
  store i8 74, ptr %t411
  %t412 = alloca i32
  store i32 0, ptr %t412
  br label %str_loop_cond54
str_loop_cond54:
  %t413 = load i32, ptr %t412
  %t414 = icmp slt i32 %t413, 20
  br i1 %t414, label %str_loop_body55, label %str_loop_end59
str_loop_body55:
  %t415 = icmp slt i32 %t413, 20
  br i1 %t415, label %str_copy56, label %str_pad57
str_copy56:
  %t416 = getelementptr i8, ptr %t391, i32 %t413
  %t417 = load i8, ptr %t416
  %t418 = getelementptr i8, ptr %t390, i32 %t413
  store i8 %t417, ptr %t418
  br label %str_loop_inc58
str_pad57:
  %t419 = getelementptr i8, ptr %t390, i32 %t413
  store i8 32, ptr %t419
  br label %str_loop_inc58
str_loop_inc58:
  %t420 = add i32 %t413, 1
  store i32 %t420, ptr %t412
  br label %str_loop_cond54
str_loop_end59:
  %t421 = sext i32 1 to i64
  %t422 = sub i64 %t421, 1
  %t423 = mul i64 %t422, 1
  %t424 = add i64 0, %t423
  %t425 = getelementptr i32, ptr %t4, i64 %t424
  %t426 = zext i1 1 to i32
  store i32 %t426, ptr %t425
  %t427 = sext i32 2 to i64
  %t428 = sub i64 %t427, 1
  %t429 = mul i64 %t428, 1
  %t430 = add i64 0, %t429
  %t431 = getelementptr i32, ptr %t4, i64 %t430
  %t432 = zext i1 0 to i32
  store i32 %t432, ptr %t431
  %t433 = sext i32 3 to i64
  %t434 = sub i64 %t433, 1
  %t435 = mul i64 %t434, 1
  %t436 = add i64 0, %t435
  %t437 = getelementptr i32, ptr %t4, i64 %t436
  %t438 = zext i1 1 to i32
  store i32 %t438, ptr %t437
  %t439 = sext i32 4 to i64
  %t440 = sub i64 %t439, 1
  %t441 = mul i64 %t440, 1
  %t442 = add i64 0, %t441
  %t443 = getelementptr i32, ptr %t4, i64 %t442
  %t444 = zext i1 1 to i32
  store i32 %t444, ptr %t443
  %t445 = sext i32 5 to i64
  %t446 = sub i64 %t445, 1
  %t447 = mul i64 %t446, 1
  %t448 = add i64 0, %t447
  %t449 = getelementptr i32, ptr %t4, i64 %t448
  %t450 = zext i1 0 to i32
  store i32 %t450, ptr %t449
  %t451 = sext i32 1 to i64
  %t452 = sub i64 %t451, 1
  %t453 = mul i64 %t452, 1
  %t454 = add i64 0, %t453
  %t455 = getelementptr i32, ptr %t5, i64 %t454
  %t456 = zext i1 0 to i32
  store i32 %t456, ptr %t455
  %t457 = sext i32 2 to i64
  %t458 = sub i64 %t457, 1
  %t459 = mul i64 %t458, 1
  %t460 = add i64 0, %t459
  %t461 = getelementptr i32, ptr %t5, i64 %t460
  %t462 = zext i1 1 to i32
  store i32 %t462, ptr %t461
  %t463 = sext i32 3 to i64
  %t464 = sub i64 %t463, 1
  %t465 = mul i64 %t464, 1
  %t466 = add i64 0, %t465
  %t467 = getelementptr i32, ptr %t5, i64 %t466
  %t468 = zext i1 0 to i32
  store i32 %t468, ptr %t467
  %t469 = sext i32 4 to i64
  %t470 = sub i64 %t469, 1
  %t471 = mul i64 %t470, 1
  %t472 = add i64 0, %t471
  %t473 = getelementptr i32, ptr %t5, i64 %t472
  %t474 = zext i1 1 to i32
  store i32 %t474, ptr %t473
  %t475 = sext i32 5 to i64
  %t476 = sub i64 %t475, 1
  %t477 = mul i64 %t476, 1
  %t478 = add i64 0, %t477
  %t479 = getelementptr i32, ptr %t5, i64 %t478
  %t480 = zext i1 1 to i32
  store i32 %t480, ptr %t479
  %t481 = sext i32 1 to i64
  %t482 = sub i64 %t481, 1
  %t483 = mul i64 %t482, 1
  %t484 = add i64 0, %t483
  %t485 = getelementptr double, ptr %t6, i64 %t484
  store double 1.23e1, ptr %t485
  %t486 = sext i32 2 to i64
  %t487 = sub i64 %t486, 1
  %t488 = mul i64 %t487, 1
  %t489 = add i64 0, %t488
  %t490 = getelementptr double, ptr %t6, i64 %t489
  store double 2.34e1, ptr %t490
  %t491 = sext i32 3 to i64
  %t492 = sub i64 %t491, 1
  %t493 = mul i64 %t492, 1
  %t494 = add i64 0, %t493
  %t495 = getelementptr double, ptr %t6, i64 %t494
  store double 3.45e3, ptr %t495
  %t496 = sext i32 4 to i64
  %t497 = sub i64 %t496, 1
  %t498 = mul i64 %t497, 1
  %t499 = add i64 0, %t498
  %t500 = getelementptr double, ptr %t6, i64 %t499
  store double 5.602e3, ptr %t500
  %t501 = sext i32 5 to i64
  %t502 = sub i64 %t501, 1
  %t503 = mul i64 %t502, 1
  %t504 = add i64 0, %t503
  %t505 = getelementptr double, ptr %t6, i64 %t504
  store double 5.602e0, ptr %t505
  %t506 = sext i32 1 to i64
  %t507 = sub i64 %t506, 1
  %t508 = mul i64 %t507, 1
  %t509 = add i64 0, %t508
  %t510 = getelementptr double, ptr %t7, i64 %t509
  store double 2.31e2, ptr %t510
  %t511 = sext i32 2 to i64
  %t512 = sub i64 %t511, 1
  %t513 = mul i64 %t512, 1
  %t514 = add i64 0, %t513
  %t515 = getelementptr double, ptr %t7, i64 %t514
  store double 3.41e2, ptr %t515
  %t516 = sext i32 3 to i64
  %t517 = sub i64 %t516, 1
  %t518 = mul i64 %t517, 1
  %t519 = add i64 0, %t518
  %t520 = getelementptr double, ptr %t7, i64 %t519
  store double 2.345e4, ptr %t520
  %t521 = sext i32 4 to i64
  %t522 = sub i64 %t521, 1
  %t523 = mul i64 %t522, 1
  %t524 = add i64 0, %t523
  %t525 = getelementptr double, ptr %t7, i64 %t524
  store double 6.25e-1, ptr %t525
  %t526 = sext i32 5 to i64
  %t527 = sub i64 %t526, 1
  %t528 = mul i64 %t527, 1
  %t529 = add i64 0, %t528
  %t530 = getelementptr double, ptr %t7, i64 %t529
  store double 1.09384e2, ptr %t530
  br label %do_prelude60
do_prelude60:
  store i32 1, ptr %t10
  %t531 = icmp sle i32 1, 5
  %t532 = icmp ne i32 1, 0
  br i1 %t532, label %do_trip_range63, label %do_trip_zero_step64
do_trip_zero_step64:
  %t533 = getelementptr [6 x i8], ptr @str30, i32 0, i32 0
  call void @col6forge_set_runtime_source_context(ptr %t533, i32 924, i32 7)
  %t534 = getelementptr [6 x i8], ptr @str88, i32 0, i32 0
  call void @col6forge_report_runtime_check_failure(ptr %t534)
  call void @llvm.trap()
  unreachable
do_trip_range63:
  br i1 %t531, label %do_trip_calc61, label %do_trip_empty62
do_trip_calc61:
  %t535 = sub i32 5, 1
  %t536 = add i32 %t535, 1
  %t537 = sdiv i32 %t536, 1
  %t538 = sext i32 %t537 to i64
  br label %do_trip_done65
do_trip_empty62:
  br label %do_trip_done65
do_trip_done65:
  %t539 = phi i64 [ %t538, %do_trip_calc61 ], [ 0, %do_trip_empty62 ]
  br label %do_test66
do_test66:
  %t540 = phi i64 [ 0, %do_trip_done65 ], [ %t541, %do_inc67 ]
  %t542 = icmp slt i64 %t540, %t539
  br i1 %t542, label %bb9, label %bb18
bb9:
  %t543 = load i32, ptr %t10
  %t544 = sext i32 %t543 to i64
  %t545 = sub i64 %t544, 1
  %t546 = mul i64 %t545, 1
  %t547 = add i64 0, %t546
  %t548 = getelementptr float, ptr %arg0, i64 %t547
  %t549 = load i32, ptr %t10
  %t550 = sext i32 %t549 to i64
  %t551 = sub i64 %t550, 1
  %t552 = mul i64 %t551, 1
  %t553 = add i64 0, %t552
  %t554 = getelementptr float, ptr %t2, i64 %t553
  %t555 = load float, ptr %t554
  store float %t555, ptr %t548
  %t556 = load i32, ptr %t10
  %t557 = sext i32 %t556 to i64
  %t558 = sub i64 %t557, 1
  %t559 = mul i64 %t558, 1
  %t560 = add i64 0, %t559
  %t561 = getelementptr float, ptr %arg1, i64 %t560
  %t562 = load i32, ptr %t10
  %t563 = sext i32 %t562 to i64
  %t564 = sub i64 %t563, 1
  %t565 = mul i64 %t564, 1
  %t566 = add i64 0, %t565
  %t567 = getelementptr float, ptr %t3, i64 %t566
  %t568 = load float, ptr %t567
  store float %t568, ptr %t561
  %t569 = load i32, ptr %t10
  %t570 = sext i32 %t569 to i64
  %t571 = sub i64 %t570, 1
  %t572 = mul i64 %t571, 1
  %t573 = add i64 0, %t572
  %t574 = getelementptr i32, ptr %arg2, i64 %t573
  %t575 = load i32, ptr %t10
  %t576 = sext i32 %t575 to i64
  %t577 = sub i64 %t576, 1
  %t578 = mul i64 %t577, 1
  %t579 = add i64 0, %t578
  %t580 = getelementptr i32, ptr %t4, i64 %t579
  %t581 = load i32, ptr %t580
  %t582 = trunc i32 %t581 to i1
  %t583 = zext i1 %t582 to i32
  store i32 %t583, ptr %t574
  %t584 = load i32, ptr %t10
  %t585 = sext i32 %t584 to i64
  %t586 = sub i64 %t585, 1
  %t587 = mul i64 %t586, 1
  %t588 = add i64 0, %t587
  %t589 = getelementptr i32, ptr %arg3, i64 %t588
  %t590 = load i32, ptr %t10
  %t591 = sext i32 %t590 to i64
  %t592 = sub i64 %t591, 1
  %t593 = mul i64 %t592, 1
  %t594 = add i64 0, %t593
  %t595 = getelementptr i32, ptr %t5, i64 %t594
  %t596 = load i32, ptr %t595
  %t597 = trunc i32 %t596 to i1
  %t598 = zext i1 %t597 to i32
  store i32 %t598, ptr %t589
  %t599 = load i32, ptr %t10
  %t600 = sext i32 %t599 to i64
  %t601 = sub i64 %t600, 1
  %t602 = mul i64 %t601, 1
  %t603 = add i64 0, %t602
  %t604 = getelementptr double, ptr %arg4, i64 %t603
  %t605 = load i32, ptr %t10
  %t606 = sext i32 %t605 to i64
  %t607 = sub i64 %t606, 1
  %t608 = mul i64 %t607, 1
  %t609 = add i64 0, %t608
  %t610 = getelementptr double, ptr %t6, i64 %t609
  %t611 = load double, ptr %t610
  store double %t611, ptr %t604
  %t612 = load i32, ptr %t10
  %t613 = sext i32 %t612 to i64
  %t614 = sub i64 %t613, 1
  %t615 = mul i64 %t614, 1
  %t616 = add i64 0, %t615
  %t617 = getelementptr double, ptr %arg5, i64 %t616
  %t618 = load i32, ptr %t10
  %t619 = sext i32 %t618 to i64
  %t620 = sub i64 %t619, 1
  %t621 = mul i64 %t620, 1
  %t622 = add i64 0, %t621
  %t623 = getelementptr double, ptr %t7, i64 %t622
  %t624 = load double, ptr %t623
  store double %t624, ptr %t617
  %t625 = load i32, ptr %t10
  %t626 = sext i32 %t625 to i64
  %t627 = sub i64 %t626, 1
  %t628 = mul i64 %t627, 1
  %t629 = add i64 0, %t628
  %t630 = sext i32 %t0 to i64
  %t631 = mul i64 %t629, %t630
  %t632 = getelementptr i8, ptr %arg6, i64 %t631
  %t633 = load i32, ptr %t10
  %t634 = sext i32 %t633 to i64
  %t635 = sub i64 %t634, 1
  %t636 = mul i64 %t635, 1
  %t637 = add i64 0, %t636
  %t638 = mul i64 %t637, 20
  %t639 = getelementptr i8, ptr %t8, i64 %t638
  %t640 = alloca i32
  store i32 0, ptr %t640
  br label %str_loop_cond68
str_loop_cond68:
  %t641 = load i32, ptr %t640
  %t642 = icmp slt i32 %t641, 20
  br i1 %t642, label %str_loop_body69, label %str_loop_end73
str_loop_body69:
  %t643 = icmp slt i32 %t641, 20
  br i1 %t643, label %str_copy70, label %str_pad71
str_copy70:
  %t644 = getelementptr i8, ptr %t639, i32 %t641
  %t645 = load i8, ptr %t644
  %t646 = getelementptr i8, ptr %t632, i32 %t641
  store i8 %t645, ptr %t646
  br label %str_loop_inc72
str_pad71:
  %t647 = getelementptr i8, ptr %t632, i32 %t641
  store i8 32, ptr %t647
  br label %str_loop_inc72
str_loop_inc72:
  %t648 = add i32 %t641, 1
  store i32 %t648, ptr %t640
  br label %str_loop_cond68
str_loop_end73:
  %t649 = load i32, ptr %t10
  %t650 = sext i32 %t649 to i64
  %t651 = sub i64 %t650, 1
  %t652 = mul i64 %t651, 1
  %t653 = add i64 0, %t652
  %t654 = sext i32 %t1 to i64
  %t655 = mul i64 %t653, %t654
  %t656 = getelementptr i8, ptr %arg7, i64 %t655
  %t657 = load i32, ptr %t10
  %t658 = sext i32 %t657 to i64
  %t659 = sub i64 %t658, 1
  %t660 = mul i64 %t659, 1
  %t661 = add i64 0, %t660
  %t662 = mul i64 %t661, 20
  %t663 = getelementptr i8, ptr %t9, i64 %t662
  %t664 = alloca i32
  store i32 0, ptr %t664
  br label %str_loop_cond74
str_loop_cond74:
  %t665 = load i32, ptr %t664
  %t666 = icmp slt i32 %t665, 20
  br i1 %t666, label %str_loop_body75, label %str_loop_end79
str_loop_body75:
  %t667 = icmp slt i32 %t665, 20
  br i1 %t667, label %str_copy76, label %str_pad77
str_copy76:
  %t668 = getelementptr i8, ptr %t663, i32 %t665
  %t669 = load i8, ptr %t668
  %t670 = getelementptr i8, ptr %t656, i32 %t665
  store i8 %t669, ptr %t670
  br label %str_loop_inc78
str_pad77:
  %t671 = getelementptr i8, ptr %t656, i32 %t665
  store i8 32, ptr %t671
  br label %str_loop_inc78
str_loop_inc78:
  %t672 = add i32 %t665, 1
  store i32 %t672, ptr %t664
  br label %str_loop_cond74
str_loop_end79:
  br label %L1
L1:
  br label %do_inc67
do_inc67:
  %t673 = load i32, ptr %t10
  %t674 = add i32 %t673, 1
  store i32 %t674, ptr %t10
  %t541 = add i64 %t540, 1
  br label %do_test66
bb18:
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
@str7 = private unnamed_addr constant [110 x i8] c" \0A  DIRAF3 - (412) DIRECT ACCESS FORMATTED FILE\0A  WITH OPTION TO OPEN AS A SEQUENTIAL FILE\0A  ANS REF. - 12.5\0A\00", align 1
@str8 = private unnamed_addr constant [3 x i8] c" \0A\00", align 1
@str9 = private unnamed_addr constant [58 x i8] c"  TEST   PASS/FAIL       DISPLAYED RESULTS       REMARKS\0A\00", align 1
@str10 = private unnamed_addr constant [82 x i8] c" -------------------------------------------------------------------------------\0A\00", align 1
@str11 = private unnamed_addr constant [78 x i8] c"                                                 THIS PROGRAM HAS %3d TESTS\0A\0A\00", align 1
@str12 = private unnamed_addr constant [2 x i8] c"i\00", align 1
@str13 = private unnamed_addr constant [7 x i8] c"DIRECT\00", align 1
@str14 = private unnamed_addr constant [10 x i8] c"FORMATTED\00", align 1
@str15 = private unnamed_addr constant [4 x i8] c"NEW\00", align 1
@str16 = private unnamed_addr constant [19 x i8] c"   %3d     PASS  \0A\00", align 1
@str17 = private unnamed_addr constant [56 x i8] c" TEST %3d  FAIL                                  %*.*s\0A\00", align 1
@str18 = private unnamed_addr constant [5 x i8] c"iiis\00", align 1
@str19 = private unnamed_addr constant [50 x i8] c" \0A           COMPUTED:  RECL=%6d     NEXTREC=%6d\0A\00", align 1
@str20 = private unnamed_addr constant [3 x i8] c"ii\00", align 1
@str21 = private unnamed_addr constant [55 x i8] c"           CORRECT:   RECL=   120     NEXTREC=     1\0A\0A\00", align 1
@str22 = private unnamed_addr constant [36 x i8] c"%5d%s%s%s%10c%*.*s\01R35\02 LAST RECORD\00", align 1
@str23 = private unnamed_addr constant [9 x i8] c"isssiiis\00", align 1
@str24 = private unnamed_addr constant [36 x i8] c"%s%s%4d%s%2c%*.*s\01R30\02 LASTS RECORD\00", align 1
@str25 = private unnamed_addr constant [9 x i8] c"ssisiiis\00", align 1
@str26 = private unnamed_addr constant [36 x i8] c"%5d%s%s%s%10c%*.*s\01R30\02THE LAST REC\00", align 1
@str27 = private unnamed_addr constant [66 x i8] c"%5d%s%s%10c%*.*s%s\01R35\02NEXT TO LAST\0A%s%s%2c%4d%s%*.*s\01R30\02THE END\00", align 1
@str28 = private unnamed_addr constant [17 x i8] c"issiiissssiisiis\00", align 1
@str29 = private unnamed_addr constant [55 x i8] c"           CORRECT:   RECL=   120     NEXTREC=     6\0A\0A\00", align 1
@str30 = private unnamed_addr constant [45 x i8] c"tests/NIST_F78_test_suite/fcvs21_f95/FM912.f\00", align 1
@str31 = private unnamed_addr constant [35 x i8] c"%5d%10.5f%14.6f%14.8lf%10L%20c%47c\00", align 1
@str32 = private unnamed_addr constant [8 x i8] c"dffDLcc\00", align 1
@str33 = private unnamed_addr constant [34 x i8] c"%12.6f%15.7lf%4d%11.5f%2L%25c%51c\00", align 1
@str34 = private unnamed_addr constant [8 x i8] c"fDdfLcc\00", align 1
@str35 = private unnamed_addr constant [35 x i8] c"%5d%10.5f%14.8lf%10L%20c%14.6f%47c\00", align 1
@str36 = private unnamed_addr constant [8 x i8] c"dfDLcfc\00", align 1
@str37 = private unnamed_addr constant [34 x i8] c"%12.6f%15.7lf%2L%4d%11.5f%25c%51c\00", align 1
@str38 = private unnamed_addr constant [8 x i8] c"fDLdfcc\00", align 1
@str39 = private unnamed_addr constant [36 x i8] c"%5d%s%s%s%*.*s%10c\01R35\02NEW  RECORD \00", align 1
@str40 = private unnamed_addr constant [9 x i8] c"isssiisi\00", align 1
@str41 = private unnamed_addr constant [36 x i8] c"%s%5d%*.*s%s%s%10c\01R35\02STOP  RECORD\00", align 1
@str42 = private unnamed_addr constant [9 x i8] c"siiisssi\00", align 1
@str43 = private unnamed_addr constant [4 x i8] c"OLD\00", align 1
@str44 = private unnamed_addr constant [35 x i8] c"%10.5f%5d%20c%14.8lf%14.6f%10L%47c\00", align 1
@str45 = private unnamed_addr constant [8 x i8] c"fdcDfLc\00", align 1
@str46 = private unnamed_addr constant [35 x i8] c"%5d%11.5f%13.6f%14.8lf%20c%10L%47c\00", align 1
@str47 = private unnamed_addr constant [8 x i8] c"dffDcLc\00", align 1
@str48 = private unnamed_addr constant [14 x i8] c"%5d%s%s%s%s%s\00", align 1
@str49 = private unnamed_addr constant [7 x i8] c"isssss\00", align 1
@str50 = private unnamed_addr constant [70 x i8] c"%s%s%2c%*.*s%*.*sTSAL DROCER\0A\0AHOLLERITH \01T15\02ONE\01R10\02\01L5\02TWO\01R5\02THREE\00", align 1
@str51 = private unnamed_addr constant [10 x i8] c"ssiiisiis\00", align 1
@str52 = private unnamed_addr constant [12 x i8] c"%+5d%s%5d%s\00", align 1
@str53 = private unnamed_addr constant [5 x i8] c"isis\00", align 1
@str54 = private unnamed_addr constant [25 x i8] c"%14.8lf%20c%2L%1c%4c%12c\00", align 1
@str55 = private unnamed_addr constant [7 x i8] c"DcLccc\00", align 1
@str56 = private unnamed_addr constant [30 x i8] c"%5d%5c%10.5f%14.6f%20c%14.8lf\00", align 1
@str57 = private unnamed_addr constant [7 x i8] c"dcffcD\00", align 1
@str58 = private unnamed_addr constant [6 x i8] c"%120c\00", align 1
@str59 = private unnamed_addr constant [2 x i8] c"c\00", align 1
@str60 = private unnamed_addr constant [21 x i8] c"%5c%10.5f%Z%5c%N%20c\00", align 1
@str61 = private unnamed_addr constant [5 x i8] c"cfcc\00", align 1
@str62 = private unnamed_addr constant [7 x i8] c"DELETE\00", align 1
@str63 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON I FORMAT\0A\00", align 1
@str64 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON F FORMAT\0A\00", align 1
@str65 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON E FORMAT\0A\00", align 1
@str66 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON D FORMAT\0A\00", align 1
@str67 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON A FORMAT\0A\00", align 1
@str68 = private unnamed_addr constant [80 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON X AND ' FORMAT\0A\00", align 1
@str69 = private unnamed_addr constant [74 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON L FORMAT\0A\00", align 1
@str70 = private unnamed_addr constant [77 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON GW.D FORMAT\0A\00", align 1
@str71 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON GW.DEN FORMAT\0A\00", align 1
@str72 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON BLANK RECORD \0A\00", align 1
@str73 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON SP FORMAT    \0A\00", align 1
@str74 = private unnamed_addr constant [81 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON BZ OR SS FORMAT\0A\00", align 1
@str75 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON NP FORMAT    \0A\00", align 1
@str76 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON H FORMAT     \0A\00", align 1
@str77 = private unnamed_addr constant [83 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON TR, TLC, T FORMAT\0A\00", align 1
@str78 = private unnamed_addr constant [79 x i8] c" TEST %3d  FAIL                                  RECORD%2d - ON IN.N FORMAT  \0A\00", align 1
@str79 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS PASSED\0A\00", align 1
@str80 = private unnamed_addr constant [40 x i8] c"                      %5d TESTS FAILED\0A\00", align 1
@str81 = private unnamed_addr constant [41 x i8] c"                      %5d TESTS DELETED\0A\00", align 1
@str82 = private unnamed_addr constant [52 x i8] c"                      %5d TESTS REQUIRE INSPECTION\0A\00", align 1
@str83 = private unnamed_addr constant [49 x i8] c"                      %5d OF %3d TESTS EXECUTED\0A\00", align 1
@str84 = private unnamed_addr constant [49 x i8] c" \0A *%*.*sEND*              END OF TEST - %*.*s\0A\0A\00", align 1
@str85 = private unnamed_addr constant [44 x i8] c" %*.*s             %*.*s   *   %*.*s/%*.*s\0A\00", align 1
@str86 = private unnamed_addr constant [13 x i8] c"iisiisiisiis\00", align 1
@str87 = private unnamed_addr constant [79 x i8] c" FOR OFFICIAL USE ONLY                                        COPYRIGHT  1982\0A\00", align 1
@str88 = private unnamed_addr constant [18 x i8] c"zero DO loop step\00", align 1
define i32 @main() {
entry:
  call void @fm912_()
  ret i32 0
}
declare ptr @col6forge_fmt_i(i32, i32, i32, i32)
declare void @col6forge_stop_report(i32, i32, ptr, i32)
declare void @col6forge_report_runtime_check_failure(ptr)
declare i32 @col6forge_close_ex(i32, ptr, i32)
declare ptr @col6forge_fmt_e(i32, i32, i32, i32, i32, double)
declare void @llvm.trap()
declare i32 @col6forge_read_direct_internal_core(i32, i32, i32, ptr, ptr, ptr, i32, i32)
declare ptr @col6forge_fmt_d(i32, i32, i32, i32, i32, double)
declare i32 @col6forge_open_ex(i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, i32, i32)
declare i32 @col6forge_stream_rec_guard(i32)
declare i32 @col6forge_write_v(i32, ptr, ptr, ptr, i32, i32)
declare void @exit(i32)
declare void @col6forge_set_runtime_source_context(ptr, i32, i32)
declare ptr @col6forge_fmt_g(i32, i32, i32, i32, i32, double)
declare i32 @col6forge_char_compare(ptr, i32, ptr, i32)
declare i32 @col6forge_write_direct_internal_v(i32, i32, i32, ptr, ptr, ptr, i32)
declare void @col6forge_inquire_unit(i32, ptr, ptr, ptr, ptr, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, i32, ptr, ptr, ptr, ...)
declare void @col6forge_clear_runtime_source_context()
declare void @free(ptr)
declare void @llvm.memset.p0.i32(ptr, i8, i32, i1)
declare ptr @malloc(i64)
declare ptr @col6forge_fmt_f(i32, i32, i32, double)
declare void @llvm.memcpy.p0.p0.i32(ptr, ptr, i32, i1)
