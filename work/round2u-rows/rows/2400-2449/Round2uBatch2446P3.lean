import Round2uBatch2446Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2446G144 : Budget r2446Packed 2446 r2446Den 2304 16 1 := by decide +kernel
private theorem r2446G145 : Budget r2446Packed 2446 r2446Den 2320 16 1 := by decide +kernel
private theorem r2446G146 : Budget r2446Packed 2446 r2446Den 2336 16 1 := by decide +kernel
private theorem r2446G147 : Budget r2446Packed 2446 r2446Den 2352 16 1 := by decide +kernel
private theorem r2446G148 : Budget r2446Packed 2446 r2446Den 2368 16 3 := by decide +kernel
private theorem r2446G149 : Budget r2446Packed 2446 r2446Den 2384 16 187 := by decide +kernel
private theorem r2446G150 : Budget r2446Packed 2446 r2446Den 2400 16 132 := by decide +kernel
private theorem r2446G151 : Budget r2446Packed 2446 r2446Den 2416 16 109 := by decide +kernel
private theorem r2446G152 : Budget r2446Packed 2446 r2446Den 2432 16 110 := by decide +kernel
private theorem r2446G153 : Budget r2446Packed 2446 r2446Den 2448 16 96 := by decide +kernel
private theorem r2446G154 : Budget r2446Packed 2446 r2446Den 2464 16 74 := by decide +kernel
private theorem r2446G155 : Budget r2446Packed 2446 r2446Den 2480 16 61 := by decide +kernel
private theorem r2446G156 : Budget r2446Packed 2446 r2446Den 2496 16 84 := by decide +kernel
private theorem r2446G157 : Budget r2446Packed 2446 r2446Den 2512 16 78 := by decide +kernel
private theorem r2446G158 : Budget r2446Packed 2446 r2446Den 2528 16 74 := by decide +kernel
private theorem r2446G159 : Budget r2446Packed 2446 r2446Den 2544 16 117 := by decide +kernel
private theorem r2446G160 : Budget r2446Packed 2446 r2446Den 2560 16 149 := by decide +kernel
private theorem r2446G161 : Budget r2446Packed 2446 r2446Den 2576 16 166 := by decide +kernel
private theorem r2446G162 : Budget r2446Packed 2446 r2446Den 2592 16 215 := by decide +kernel
private theorem r2446G163 : Budget r2446Packed 2446 r2446Den 2608 16 340 := by decide +kernel
private theorem r2446G164 : Budget r2446Packed 2446 r2446Den 2624 16 477 := by decide +kernel
private theorem r2446G165 : Budget r2446Packed 2446 r2446Den 2640 16 661 := by decide +kernel
private theorem r2446G166 : Budget r2446Packed 2446 r2446Den 2656 16 577 := by decide +kernel
private theorem r2446G167 : Budget r2446Packed 2446 r2446Den 2672 16 441 := by decide +kernel
private theorem r2446G168 : Budget r2446Packed 2446 r2446Den 2688 16 16 := by decide +kernel
private theorem r2446G169 : Budget r2446Packed 2446 r2446Den 2704 4 0 := by decide +kernel
private theorem r2446S2304N32 : Budget r2446Packed 2446 r2446Den 2304 32 2 := @join r2446Packed 2446 r2446Den 2304 16 16 1 1 r2446G144 r2446G145
private theorem r2446S2336N32 : Budget r2446Packed 2446 r2446Den 2336 32 2 := @join r2446Packed 2446 r2446Den 2336 16 16 1 1 r2446G146 r2446G147
private theorem r2446S2368N32 : Budget r2446Packed 2446 r2446Den 2368 32 190 := @join r2446Packed 2446 r2446Den 2368 16 16 3 187 r2446G148 r2446G149
private theorem r2446S2400N32 : Budget r2446Packed 2446 r2446Den 2400 32 241 := @join r2446Packed 2446 r2446Den 2400 16 16 132 109 r2446G150 r2446G151
private theorem r2446S2432N32 : Budget r2446Packed 2446 r2446Den 2432 32 206 := @join r2446Packed 2446 r2446Den 2432 16 16 110 96 r2446G152 r2446G153
private theorem r2446S2464N32 : Budget r2446Packed 2446 r2446Den 2464 32 135 := @join r2446Packed 2446 r2446Den 2464 16 16 74 61 r2446G154 r2446G155
private theorem r2446S2496N32 : Budget r2446Packed 2446 r2446Den 2496 32 162 := @join r2446Packed 2446 r2446Den 2496 16 16 84 78 r2446G156 r2446G157
private theorem r2446S2528N32 : Budget r2446Packed 2446 r2446Den 2528 32 191 := @join r2446Packed 2446 r2446Den 2528 16 16 74 117 r2446G158 r2446G159
private theorem r2446S2560N32 : Budget r2446Packed 2446 r2446Den 2560 32 315 := @join r2446Packed 2446 r2446Den 2560 16 16 149 166 r2446G160 r2446G161
private theorem r2446S2592N32 : Budget r2446Packed 2446 r2446Den 2592 32 555 := @join r2446Packed 2446 r2446Den 2592 16 16 215 340 r2446G162 r2446G163
private theorem r2446S2624N32 : Budget r2446Packed 2446 r2446Den 2624 32 1138 := @join r2446Packed 2446 r2446Den 2624 16 16 477 661 r2446G164 r2446G165
private theorem r2446S2656N32 : Budget r2446Packed 2446 r2446Den 2656 32 1018 := @join r2446Packed 2446 r2446Den 2656 16 16 577 441 r2446G166 r2446G167
private theorem r2446S2688N20 : Budget r2446Packed 2446 r2446Den 2688 20 16 := @join r2446Packed 2446 r2446Den 2688 16 4 16 0 r2446G168 r2446G169
private theorem r2446S2304N64 : Budget r2446Packed 2446 r2446Den 2304 64 4 := @join r2446Packed 2446 r2446Den 2304 32 32 2 2 r2446S2304N32 r2446S2336N32
private theorem r2446S2368N64 : Budget r2446Packed 2446 r2446Den 2368 64 431 := @join r2446Packed 2446 r2446Den 2368 32 32 190 241 r2446S2368N32 r2446S2400N32
private theorem r2446S2432N64 : Budget r2446Packed 2446 r2446Den 2432 64 341 := @join r2446Packed 2446 r2446Den 2432 32 32 206 135 r2446S2432N32 r2446S2464N32
private theorem r2446S2496N64 : Budget r2446Packed 2446 r2446Den 2496 64 353 := @join r2446Packed 2446 r2446Den 2496 32 32 162 191 r2446S2496N32 r2446S2528N32
private theorem r2446S2560N64 : Budget r2446Packed 2446 r2446Den 2560 64 870 := @join r2446Packed 2446 r2446Den 2560 32 32 315 555 r2446S2560N32 r2446S2592N32
private theorem r2446S2624N64 : Budget r2446Packed 2446 r2446Den 2624 64 2156 := @join r2446Packed 2446 r2446Den 2624 32 32 1138 1018 r2446S2624N32 r2446S2656N32
private theorem r2446S2304N128 : Budget r2446Packed 2446 r2446Den 2304 128 435 := @join r2446Packed 2446 r2446Den 2304 64 64 4 431 r2446S2304N64 r2446S2368N64
private theorem r2446S2432N128 : Budget r2446Packed 2446 r2446Den 2432 128 694 := @join r2446Packed 2446 r2446Den 2432 64 64 341 353 r2446S2432N64 r2446S2496N64
private theorem r2446S2560N128 : Budget r2446Packed 2446 r2446Den 2560 128 3026 := @join r2446Packed 2446 r2446Den 2560 64 64 870 2156 r2446S2560N64 r2446S2624N64
private theorem r2446S2304N256 : Budget r2446Packed 2446 r2446Den 2304 256 1129 := @join r2446Packed 2446 r2446Den 2304 128 128 435 694 r2446S2304N128 r2446S2432N128
private theorem r2446S2560N148 : Budget r2446Packed 2446 r2446Den 2560 148 3042 := @join r2446Packed 2446 r2446Den 2560 128 20 3026 16 r2446S2560N128 r2446S2688N20
private theorem r2446S2304N404 : Budget r2446Packed 2446 r2446Den 2304 404 4171 := @join r2446Packed 2446 r2446Den 2304 256 148 1129 3042 r2446S2304N256 r2446S2560N148
theorem r2446Part3 : Budget r2446Packed 2446 r2446Den 2304 404 4171 := r2446S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
