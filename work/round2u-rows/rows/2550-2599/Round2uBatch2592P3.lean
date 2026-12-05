import Round2uBatch2592Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2592G144 : Budget r2592Packed 2592 r2592Den 2304 16 1 := by decide +kernel
private theorem r2592G145 : Budget r2592Packed 2592 r2592Den 2320 16 1 := by decide +kernel
private theorem r2592G146 : Budget r2592Packed 2592 r2592Den 2336 16 1 := by decide +kernel
private theorem r2592G147 : Budget r2592Packed 2592 r2592Den 2352 16 1 := by decide +kernel
private theorem r2592G148 : Budget r2592Packed 2592 r2592Den 2368 16 1 := by decide +kernel
private theorem r2592G149 : Budget r2592Packed 2592 r2592Den 2384 16 18 := by decide +kernel
private theorem r2592G150 : Budget r2592Packed 2592 r2592Den 2400 16 14 := by decide +kernel
private theorem r2592G151 : Budget r2592Packed 2592 r2592Den 2416 16 13 := by decide +kernel
private theorem r2592G152 : Budget r2592Packed 2592 r2592Den 2432 16 12 := by decide +kernel
private theorem r2592G153 : Budget r2592Packed 2592 r2592Den 2448 16 10 := by decide +kernel
private theorem r2592G154 : Budget r2592Packed 2592 r2592Den 2464 16 7 := by decide +kernel
private theorem r2592G155 : Budget r2592Packed 2592 r2592Den 2480 16 7 := by decide +kernel
private theorem r2592G156 : Budget r2592Packed 2592 r2592Den 2496 16 13 := by decide +kernel
private theorem r2592G157 : Budget r2592Packed 2592 r2592Den 2512 16 16 := by decide +kernel
private theorem r2592G158 : Budget r2592Packed 2592 r2592Den 2528 16 14 := by decide +kernel
private theorem r2592G159 : Budget r2592Packed 2592 r2592Den 2544 16 18 := by decide +kernel
private theorem r2592G160 : Budget r2592Packed 2592 r2592Den 2560 16 24 := by decide +kernel
private theorem r2592G161 : Budget r2592Packed 2592 r2592Den 2576 16 30 := by decide +kernel
private theorem r2592G162 : Budget r2592Packed 2592 r2592Den 2592 16 51 := by decide +kernel
private theorem r2592G163 : Budget r2592Packed 2592 r2592Den 2608 16 40 := by decide +kernel
private theorem r2592G164 : Budget r2592Packed 2592 r2592Den 2624 16 56 := by decide +kernel
private theorem r2592G165 : Budget r2592Packed 2592 r2592Den 2640 16 86 := by decide +kernel
private theorem r2592G166 : Budget r2592Packed 2592 r2592Den 2656 16 97 := by decide +kernel
private theorem r2592G167 : Budget r2592Packed 2592 r2592Den 2672 16 74 := by decide +kernel
private theorem r2592G168 : Budget r2592Packed 2592 r2592Den 2688 16 2 := by decide +kernel
private theorem r2592G169 : Budget r2592Packed 2592 r2592Den 2704 4 0 := by decide +kernel
private theorem r2592S2304N32 : Budget r2592Packed 2592 r2592Den 2304 32 2 := @join r2592Packed 2592 r2592Den 2304 16 16 1 1 r2592G144 r2592G145
private theorem r2592S2336N32 : Budget r2592Packed 2592 r2592Den 2336 32 2 := @join r2592Packed 2592 r2592Den 2336 16 16 1 1 r2592G146 r2592G147
private theorem r2592S2368N32 : Budget r2592Packed 2592 r2592Den 2368 32 19 := @join r2592Packed 2592 r2592Den 2368 16 16 1 18 r2592G148 r2592G149
private theorem r2592S2400N32 : Budget r2592Packed 2592 r2592Den 2400 32 27 := @join r2592Packed 2592 r2592Den 2400 16 16 14 13 r2592G150 r2592G151
private theorem r2592S2432N32 : Budget r2592Packed 2592 r2592Den 2432 32 22 := @join r2592Packed 2592 r2592Den 2432 16 16 12 10 r2592G152 r2592G153
private theorem r2592S2464N32 : Budget r2592Packed 2592 r2592Den 2464 32 14 := @join r2592Packed 2592 r2592Den 2464 16 16 7 7 r2592G154 r2592G155
private theorem r2592S2496N32 : Budget r2592Packed 2592 r2592Den 2496 32 29 := @join r2592Packed 2592 r2592Den 2496 16 16 13 16 r2592G156 r2592G157
private theorem r2592S2528N32 : Budget r2592Packed 2592 r2592Den 2528 32 32 := @join r2592Packed 2592 r2592Den 2528 16 16 14 18 r2592G158 r2592G159
private theorem r2592S2560N32 : Budget r2592Packed 2592 r2592Den 2560 32 54 := @join r2592Packed 2592 r2592Den 2560 16 16 24 30 r2592G160 r2592G161
private theorem r2592S2592N32 : Budget r2592Packed 2592 r2592Den 2592 32 91 := @join r2592Packed 2592 r2592Den 2592 16 16 51 40 r2592G162 r2592G163
private theorem r2592S2624N32 : Budget r2592Packed 2592 r2592Den 2624 32 142 := @join r2592Packed 2592 r2592Den 2624 16 16 56 86 r2592G164 r2592G165
private theorem r2592S2656N32 : Budget r2592Packed 2592 r2592Den 2656 32 171 := @join r2592Packed 2592 r2592Den 2656 16 16 97 74 r2592G166 r2592G167
private theorem r2592S2688N20 : Budget r2592Packed 2592 r2592Den 2688 20 2 := @join r2592Packed 2592 r2592Den 2688 16 4 2 0 r2592G168 r2592G169
private theorem r2592S2304N64 : Budget r2592Packed 2592 r2592Den 2304 64 4 := @join r2592Packed 2592 r2592Den 2304 32 32 2 2 r2592S2304N32 r2592S2336N32
private theorem r2592S2368N64 : Budget r2592Packed 2592 r2592Den 2368 64 46 := @join r2592Packed 2592 r2592Den 2368 32 32 19 27 r2592S2368N32 r2592S2400N32
private theorem r2592S2432N64 : Budget r2592Packed 2592 r2592Den 2432 64 36 := @join r2592Packed 2592 r2592Den 2432 32 32 22 14 r2592S2432N32 r2592S2464N32
private theorem r2592S2496N64 : Budget r2592Packed 2592 r2592Den 2496 64 61 := @join r2592Packed 2592 r2592Den 2496 32 32 29 32 r2592S2496N32 r2592S2528N32
private theorem r2592S2560N64 : Budget r2592Packed 2592 r2592Den 2560 64 145 := @join r2592Packed 2592 r2592Den 2560 32 32 54 91 r2592S2560N32 r2592S2592N32
private theorem r2592S2624N64 : Budget r2592Packed 2592 r2592Den 2624 64 313 := @join r2592Packed 2592 r2592Den 2624 32 32 142 171 r2592S2624N32 r2592S2656N32
private theorem r2592S2304N128 : Budget r2592Packed 2592 r2592Den 2304 128 50 := @join r2592Packed 2592 r2592Den 2304 64 64 4 46 r2592S2304N64 r2592S2368N64
private theorem r2592S2432N128 : Budget r2592Packed 2592 r2592Den 2432 128 97 := @join r2592Packed 2592 r2592Den 2432 64 64 36 61 r2592S2432N64 r2592S2496N64
private theorem r2592S2560N128 : Budget r2592Packed 2592 r2592Den 2560 128 458 := @join r2592Packed 2592 r2592Den 2560 64 64 145 313 r2592S2560N64 r2592S2624N64
private theorem r2592S2304N256 : Budget r2592Packed 2592 r2592Den 2304 256 147 := @join r2592Packed 2592 r2592Den 2304 128 128 50 97 r2592S2304N128 r2592S2432N128
private theorem r2592S2560N148 : Budget r2592Packed 2592 r2592Den 2560 148 460 := @join r2592Packed 2592 r2592Den 2560 128 20 458 2 r2592S2560N128 r2592S2688N20
private theorem r2592S2304N404 : Budget r2592Packed 2592 r2592Den 2304 404 607 := @join r2592Packed 2592 r2592Den 2304 256 148 147 460 r2592S2304N256 r2592S2560N148
theorem r2592Part3 : Budget r2592Packed 2592 r2592Den 2304 404 607 := r2592S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
