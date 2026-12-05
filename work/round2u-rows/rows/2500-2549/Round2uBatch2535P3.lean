import Round2uBatch2535Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2535G144 : Budget r2535Packed 2535 r2535Den 2304 16 1 := by decide +kernel
private theorem r2535G145 : Budget r2535Packed 2535 r2535Den 2320 16 1 := by decide +kernel
private theorem r2535G146 : Budget r2535Packed 2535 r2535Den 2336 16 1 := by decide +kernel
private theorem r2535G147 : Budget r2535Packed 2535 r2535Den 2352 16 1 := by decide +kernel
private theorem r2535G148 : Budget r2535Packed 2535 r2535Den 2368 16 1 := by decide +kernel
private theorem r2535G149 : Budget r2535Packed 2535 r2535Den 2384 16 31 := by decide +kernel
private theorem r2535G150 : Budget r2535Packed 2535 r2535Den 2400 16 15 := by decide +kernel
private theorem r2535G151 : Budget r2535Packed 2535 r2535Den 2416 16 17 := by decide +kernel
private theorem r2535G152 : Budget r2535Packed 2535 r2535Den 2432 16 15 := by decide +kernel
private theorem r2535G153 : Budget r2535Packed 2535 r2535Den 2448 16 13 := by decide +kernel
private theorem r2535G154 : Budget r2535Packed 2535 r2535Den 2464 16 10 := by decide +kernel
private theorem r2535G155 : Budget r2535Packed 2535 r2535Den 2480 16 18 := by decide +kernel
private theorem r2535G156 : Budget r2535Packed 2535 r2535Den 2496 16 31 := by decide +kernel
private theorem r2535G157 : Budget r2535Packed 2535 r2535Den 2512 16 114 := by decide +kernel
private theorem r2535G158 : Budget r2535Packed 2535 r2535Den 2528 16 125 := by decide +kernel
private theorem r2535G159 : Budget r2535Packed 2535 r2535Den 2544 16 20 := by decide +kernel
private theorem r2535G160 : Budget r2535Packed 2535 r2535Den 2560 16 36 := by decide +kernel
private theorem r2535G161 : Budget r2535Packed 2535 r2535Den 2576 16 24 := by decide +kernel
private theorem r2535G162 : Budget r2535Packed 2535 r2535Den 2592 16 26 := by decide +kernel
private theorem r2535G163 : Budget r2535Packed 2535 r2535Den 2608 16 50 := by decide +kernel
private theorem r2535G164 : Budget r2535Packed 2535 r2535Den 2624 16 87 := by decide +kernel
private theorem r2535G165 : Budget r2535Packed 2535 r2535Den 2640 16 94 := by decide +kernel
private theorem r2535G166 : Budget r2535Packed 2535 r2535Den 2656 16 132 := by decide +kernel
private theorem r2535G167 : Budget r2535Packed 2535 r2535Den 2672 16 59 := by decide +kernel
private theorem r2535G168 : Budget r2535Packed 2535 r2535Den 2688 16 3 := by decide +kernel
private theorem r2535G169 : Budget r2535Packed 2535 r2535Den 2704 4 0 := by decide +kernel
private theorem r2535S2304N32 : Budget r2535Packed 2535 r2535Den 2304 32 2 := @join r2535Packed 2535 r2535Den 2304 16 16 1 1 r2535G144 r2535G145
private theorem r2535S2336N32 : Budget r2535Packed 2535 r2535Den 2336 32 2 := @join r2535Packed 2535 r2535Den 2336 16 16 1 1 r2535G146 r2535G147
private theorem r2535S2368N32 : Budget r2535Packed 2535 r2535Den 2368 32 32 := @join r2535Packed 2535 r2535Den 2368 16 16 1 31 r2535G148 r2535G149
private theorem r2535S2400N32 : Budget r2535Packed 2535 r2535Den 2400 32 32 := @join r2535Packed 2535 r2535Den 2400 16 16 15 17 r2535G150 r2535G151
private theorem r2535S2432N32 : Budget r2535Packed 2535 r2535Den 2432 32 28 := @join r2535Packed 2535 r2535Den 2432 16 16 15 13 r2535G152 r2535G153
private theorem r2535S2464N32 : Budget r2535Packed 2535 r2535Den 2464 32 28 := @join r2535Packed 2535 r2535Den 2464 16 16 10 18 r2535G154 r2535G155
private theorem r2535S2496N32 : Budget r2535Packed 2535 r2535Den 2496 32 145 := @join r2535Packed 2535 r2535Den 2496 16 16 31 114 r2535G156 r2535G157
private theorem r2535S2528N32 : Budget r2535Packed 2535 r2535Den 2528 32 145 := @join r2535Packed 2535 r2535Den 2528 16 16 125 20 r2535G158 r2535G159
private theorem r2535S2560N32 : Budget r2535Packed 2535 r2535Den 2560 32 60 := @join r2535Packed 2535 r2535Den 2560 16 16 36 24 r2535G160 r2535G161
private theorem r2535S2592N32 : Budget r2535Packed 2535 r2535Den 2592 32 76 := @join r2535Packed 2535 r2535Den 2592 16 16 26 50 r2535G162 r2535G163
private theorem r2535S2624N32 : Budget r2535Packed 2535 r2535Den 2624 32 181 := @join r2535Packed 2535 r2535Den 2624 16 16 87 94 r2535G164 r2535G165
private theorem r2535S2656N32 : Budget r2535Packed 2535 r2535Den 2656 32 191 := @join r2535Packed 2535 r2535Den 2656 16 16 132 59 r2535G166 r2535G167
private theorem r2535S2688N20 : Budget r2535Packed 2535 r2535Den 2688 20 3 := @join r2535Packed 2535 r2535Den 2688 16 4 3 0 r2535G168 r2535G169
private theorem r2535S2304N64 : Budget r2535Packed 2535 r2535Den 2304 64 4 := @join r2535Packed 2535 r2535Den 2304 32 32 2 2 r2535S2304N32 r2535S2336N32
private theorem r2535S2368N64 : Budget r2535Packed 2535 r2535Den 2368 64 64 := @join r2535Packed 2535 r2535Den 2368 32 32 32 32 r2535S2368N32 r2535S2400N32
private theorem r2535S2432N64 : Budget r2535Packed 2535 r2535Den 2432 64 56 := @join r2535Packed 2535 r2535Den 2432 32 32 28 28 r2535S2432N32 r2535S2464N32
private theorem r2535S2496N64 : Budget r2535Packed 2535 r2535Den 2496 64 290 := @join r2535Packed 2535 r2535Den 2496 32 32 145 145 r2535S2496N32 r2535S2528N32
private theorem r2535S2560N64 : Budget r2535Packed 2535 r2535Den 2560 64 136 := @join r2535Packed 2535 r2535Den 2560 32 32 60 76 r2535S2560N32 r2535S2592N32
private theorem r2535S2624N64 : Budget r2535Packed 2535 r2535Den 2624 64 372 := @join r2535Packed 2535 r2535Den 2624 32 32 181 191 r2535S2624N32 r2535S2656N32
private theorem r2535S2304N128 : Budget r2535Packed 2535 r2535Den 2304 128 68 := @join r2535Packed 2535 r2535Den 2304 64 64 4 64 r2535S2304N64 r2535S2368N64
private theorem r2535S2432N128 : Budget r2535Packed 2535 r2535Den 2432 128 346 := @join r2535Packed 2535 r2535Den 2432 64 64 56 290 r2535S2432N64 r2535S2496N64
private theorem r2535S2560N128 : Budget r2535Packed 2535 r2535Den 2560 128 508 := @join r2535Packed 2535 r2535Den 2560 64 64 136 372 r2535S2560N64 r2535S2624N64
private theorem r2535S2304N256 : Budget r2535Packed 2535 r2535Den 2304 256 414 := @join r2535Packed 2535 r2535Den 2304 128 128 68 346 r2535S2304N128 r2535S2432N128
private theorem r2535S2560N148 : Budget r2535Packed 2535 r2535Den 2560 148 511 := @join r2535Packed 2535 r2535Den 2560 128 20 508 3 r2535S2560N128 r2535S2688N20
private theorem r2535S2304N404 : Budget r2535Packed 2535 r2535Den 2304 404 925 := @join r2535Packed 2535 r2535Den 2304 256 148 414 511 r2535S2304N256 r2535S2560N148
theorem r2535Part3 : Budget r2535Packed 2535 r2535Den 2304 404 925 := r2535S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
