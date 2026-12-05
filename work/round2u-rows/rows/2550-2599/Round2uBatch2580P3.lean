import Round2uBatch2580Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2580G144 : Budget r2580Packed 2580 r2580Den 2304 16 1 := by decide +kernel
private theorem r2580G145 : Budget r2580Packed 2580 r2580Den 2320 16 1 := by decide +kernel
private theorem r2580G146 : Budget r2580Packed 2580 r2580Den 2336 16 1 := by decide +kernel
private theorem r2580G147 : Budget r2580Packed 2580 r2580Den 2352 16 1 := by decide +kernel
private theorem r2580G148 : Budget r2580Packed 2580 r2580Den 2368 16 1 := by decide +kernel
private theorem r2580G149 : Budget r2580Packed 2580 r2580Den 2384 16 15 := by decide +kernel
private theorem r2580G150 : Budget r2580Packed 2580 r2580Den 2400 16 14 := by decide +kernel
private theorem r2580G151 : Budget r2580Packed 2580 r2580Den 2416 16 16 := by decide +kernel
private theorem r2580G152 : Budget r2580Packed 2580 r2580Den 2432 16 9 := by decide +kernel
private theorem r2580G153 : Budget r2580Packed 2580 r2580Den 2448 16 11 := by decide +kernel
private theorem r2580G154 : Budget r2580Packed 2580 r2580Den 2464 16 10 := by decide +kernel
private theorem r2580G155 : Budget r2580Packed 2580 r2580Den 2480 16 8 := by decide +kernel
private theorem r2580G156 : Budget r2580Packed 2580 r2580Den 2496 16 9 := by decide +kernel
private theorem r2580G157 : Budget r2580Packed 2580 r2580Den 2512 16 10 := by decide +kernel
private theorem r2580G158 : Budget r2580Packed 2580 r2580Den 2528 16 14 := by decide +kernel
private theorem r2580G159 : Budget r2580Packed 2580 r2580Den 2544 16 29 := by decide +kernel
private theorem r2580G160 : Budget r2580Packed 2580 r2580Den 2560 16 36 := by decide +kernel
private theorem r2580G161 : Budget r2580Packed 2580 r2580Den 2576 16 42 := by decide +kernel
private theorem r2580G162 : Budget r2580Packed 2580 r2580Den 2592 16 44 := by decide +kernel
private theorem r2580G163 : Budget r2580Packed 2580 r2580Den 2608 16 68 := by decide +kernel
private theorem r2580G164 : Budget r2580Packed 2580 r2580Den 2624 16 44 := by decide +kernel
private theorem r2580G165 : Budget r2580Packed 2580 r2580Den 2640 16 59 := by decide +kernel
private theorem r2580G166 : Budget r2580Packed 2580 r2580Den 2656 16 95 := by decide +kernel
private theorem r2580G167 : Budget r2580Packed 2580 r2580Den 2672 16 90 := by decide +kernel
private theorem r2580G168 : Budget r2580Packed 2580 r2580Den 2688 16 4 := by decide +kernel
private theorem r2580G169 : Budget r2580Packed 2580 r2580Den 2704 4 0 := by decide +kernel
private theorem r2580S2304N32 : Budget r2580Packed 2580 r2580Den 2304 32 2 := @join r2580Packed 2580 r2580Den 2304 16 16 1 1 r2580G144 r2580G145
private theorem r2580S2336N32 : Budget r2580Packed 2580 r2580Den 2336 32 2 := @join r2580Packed 2580 r2580Den 2336 16 16 1 1 r2580G146 r2580G147
private theorem r2580S2368N32 : Budget r2580Packed 2580 r2580Den 2368 32 16 := @join r2580Packed 2580 r2580Den 2368 16 16 1 15 r2580G148 r2580G149
private theorem r2580S2400N32 : Budget r2580Packed 2580 r2580Den 2400 32 30 := @join r2580Packed 2580 r2580Den 2400 16 16 14 16 r2580G150 r2580G151
private theorem r2580S2432N32 : Budget r2580Packed 2580 r2580Den 2432 32 20 := @join r2580Packed 2580 r2580Den 2432 16 16 9 11 r2580G152 r2580G153
private theorem r2580S2464N32 : Budget r2580Packed 2580 r2580Den 2464 32 18 := @join r2580Packed 2580 r2580Den 2464 16 16 10 8 r2580G154 r2580G155
private theorem r2580S2496N32 : Budget r2580Packed 2580 r2580Den 2496 32 19 := @join r2580Packed 2580 r2580Den 2496 16 16 9 10 r2580G156 r2580G157
private theorem r2580S2528N32 : Budget r2580Packed 2580 r2580Den 2528 32 43 := @join r2580Packed 2580 r2580Den 2528 16 16 14 29 r2580G158 r2580G159
private theorem r2580S2560N32 : Budget r2580Packed 2580 r2580Den 2560 32 78 := @join r2580Packed 2580 r2580Den 2560 16 16 36 42 r2580G160 r2580G161
private theorem r2580S2592N32 : Budget r2580Packed 2580 r2580Den 2592 32 112 := @join r2580Packed 2580 r2580Den 2592 16 16 44 68 r2580G162 r2580G163
private theorem r2580S2624N32 : Budget r2580Packed 2580 r2580Den 2624 32 103 := @join r2580Packed 2580 r2580Den 2624 16 16 44 59 r2580G164 r2580G165
private theorem r2580S2656N32 : Budget r2580Packed 2580 r2580Den 2656 32 185 := @join r2580Packed 2580 r2580Den 2656 16 16 95 90 r2580G166 r2580G167
private theorem r2580S2688N20 : Budget r2580Packed 2580 r2580Den 2688 20 4 := @join r2580Packed 2580 r2580Den 2688 16 4 4 0 r2580G168 r2580G169
private theorem r2580S2304N64 : Budget r2580Packed 2580 r2580Den 2304 64 4 := @join r2580Packed 2580 r2580Den 2304 32 32 2 2 r2580S2304N32 r2580S2336N32
private theorem r2580S2368N64 : Budget r2580Packed 2580 r2580Den 2368 64 46 := @join r2580Packed 2580 r2580Den 2368 32 32 16 30 r2580S2368N32 r2580S2400N32
private theorem r2580S2432N64 : Budget r2580Packed 2580 r2580Den 2432 64 38 := @join r2580Packed 2580 r2580Den 2432 32 32 20 18 r2580S2432N32 r2580S2464N32
private theorem r2580S2496N64 : Budget r2580Packed 2580 r2580Den 2496 64 62 := @join r2580Packed 2580 r2580Den 2496 32 32 19 43 r2580S2496N32 r2580S2528N32
private theorem r2580S2560N64 : Budget r2580Packed 2580 r2580Den 2560 64 190 := @join r2580Packed 2580 r2580Den 2560 32 32 78 112 r2580S2560N32 r2580S2592N32
private theorem r2580S2624N64 : Budget r2580Packed 2580 r2580Den 2624 64 288 := @join r2580Packed 2580 r2580Den 2624 32 32 103 185 r2580S2624N32 r2580S2656N32
private theorem r2580S2304N128 : Budget r2580Packed 2580 r2580Den 2304 128 50 := @join r2580Packed 2580 r2580Den 2304 64 64 4 46 r2580S2304N64 r2580S2368N64
private theorem r2580S2432N128 : Budget r2580Packed 2580 r2580Den 2432 128 100 := @join r2580Packed 2580 r2580Den 2432 64 64 38 62 r2580S2432N64 r2580S2496N64
private theorem r2580S2560N128 : Budget r2580Packed 2580 r2580Den 2560 128 478 := @join r2580Packed 2580 r2580Den 2560 64 64 190 288 r2580S2560N64 r2580S2624N64
private theorem r2580S2304N256 : Budget r2580Packed 2580 r2580Den 2304 256 150 := @join r2580Packed 2580 r2580Den 2304 128 128 50 100 r2580S2304N128 r2580S2432N128
private theorem r2580S2560N148 : Budget r2580Packed 2580 r2580Den 2560 148 482 := @join r2580Packed 2580 r2580Den 2560 128 20 478 4 r2580S2560N128 r2580S2688N20
private theorem r2580S2304N404 : Budget r2580Packed 2580 r2580Den 2304 404 632 := @join r2580Packed 2580 r2580Den 2304 256 148 150 482 r2580S2304N256 r2580S2560N148
theorem r2580Part3 : Budget r2580Packed 2580 r2580Den 2304 404 632 := r2580S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
