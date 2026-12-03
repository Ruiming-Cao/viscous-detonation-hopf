import Round2uBatch0592Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0592G144 : Budget r0592Packed 592 r0592Den 2304 16 1 := by decide +kernel
private theorem r0592G145 : Budget r0592Packed 592 r0592Den 2320 16 1 := by decide +kernel
private theorem r0592G146 : Budget r0592Packed 592 r0592Den 2336 16 1 := by decide +kernel
private theorem r0592G147 : Budget r0592Packed 592 r0592Den 2352 16 1 := by decide +kernel
private theorem r0592G148 : Budget r0592Packed 592 r0592Den 2368 16 1 := by decide +kernel
private theorem r0592G149 : Budget r0592Packed 592 r0592Den 2384 16 1 := by decide +kernel
private theorem r0592G150 : Budget r0592Packed 592 r0592Den 2400 16 1 := by decide +kernel
private theorem r0592G151 : Budget r0592Packed 592 r0592Den 2416 16 1 := by decide +kernel
private theorem r0592G152 : Budget r0592Packed 592 r0592Den 2432 16 1 := by decide +kernel
private theorem r0592G153 : Budget r0592Packed 592 r0592Den 2448 16 1 := by decide +kernel
private theorem r0592G154 : Budget r0592Packed 592 r0592Den 2464 16 1 := by decide +kernel
private theorem r0592G155 : Budget r0592Packed 592 r0592Den 2480 16 1 := by decide +kernel
private theorem r0592G156 : Budget r0592Packed 592 r0592Den 2496 16 1 := by decide +kernel
private theorem r0592G157 : Budget r0592Packed 592 r0592Den 2512 16 1 := by decide +kernel
private theorem r0592G158 : Budget r0592Packed 592 r0592Den 2528 16 1 := by decide +kernel
private theorem r0592G159 : Budget r0592Packed 592 r0592Den 2544 16 1 := by decide +kernel
private theorem r0592G160 : Budget r0592Packed 592 r0592Den 2560 16 1 := by decide +kernel
private theorem r0592G161 : Budget r0592Packed 592 r0592Den 2576 16 1 := by decide +kernel
private theorem r0592G162 : Budget r0592Packed 592 r0592Den 2592 16 1 := by decide +kernel
private theorem r0592G163 : Budget r0592Packed 592 r0592Den 2608 16 1 := by decide +kernel
private theorem r0592G164 : Budget r0592Packed 592 r0592Den 2624 16 1 := by decide +kernel
private theorem r0592G165 : Budget r0592Packed 592 r0592Den 2640 16 1 := by decide +kernel
private theorem r0592G166 : Budget r0592Packed 592 r0592Den 2656 16 1 := by decide +kernel
private theorem r0592G167 : Budget r0592Packed 592 r0592Den 2672 16 1 := by decide +kernel
private theorem r0592G168 : Budget r0592Packed 592 r0592Den 2688 16 1 := by decide +kernel
private theorem r0592G169 : Budget r0592Packed 592 r0592Den 2704 4 0 := by decide +kernel
private theorem r0592S2304N32 : Budget r0592Packed 592 r0592Den 2304 32 2 := @join r0592Packed 592 r0592Den 2304 16 16 1 1 r0592G144 r0592G145
private theorem r0592S2336N32 : Budget r0592Packed 592 r0592Den 2336 32 2 := @join r0592Packed 592 r0592Den 2336 16 16 1 1 r0592G146 r0592G147
private theorem r0592S2368N32 : Budget r0592Packed 592 r0592Den 2368 32 2 := @join r0592Packed 592 r0592Den 2368 16 16 1 1 r0592G148 r0592G149
private theorem r0592S2400N32 : Budget r0592Packed 592 r0592Den 2400 32 2 := @join r0592Packed 592 r0592Den 2400 16 16 1 1 r0592G150 r0592G151
private theorem r0592S2432N32 : Budget r0592Packed 592 r0592Den 2432 32 2 := @join r0592Packed 592 r0592Den 2432 16 16 1 1 r0592G152 r0592G153
private theorem r0592S2464N32 : Budget r0592Packed 592 r0592Den 2464 32 2 := @join r0592Packed 592 r0592Den 2464 16 16 1 1 r0592G154 r0592G155
private theorem r0592S2496N32 : Budget r0592Packed 592 r0592Den 2496 32 2 := @join r0592Packed 592 r0592Den 2496 16 16 1 1 r0592G156 r0592G157
private theorem r0592S2528N32 : Budget r0592Packed 592 r0592Den 2528 32 2 := @join r0592Packed 592 r0592Den 2528 16 16 1 1 r0592G158 r0592G159
private theorem r0592S2560N32 : Budget r0592Packed 592 r0592Den 2560 32 2 := @join r0592Packed 592 r0592Den 2560 16 16 1 1 r0592G160 r0592G161
private theorem r0592S2592N32 : Budget r0592Packed 592 r0592Den 2592 32 2 := @join r0592Packed 592 r0592Den 2592 16 16 1 1 r0592G162 r0592G163
private theorem r0592S2624N32 : Budget r0592Packed 592 r0592Den 2624 32 2 := @join r0592Packed 592 r0592Den 2624 16 16 1 1 r0592G164 r0592G165
private theorem r0592S2656N32 : Budget r0592Packed 592 r0592Den 2656 32 2 := @join r0592Packed 592 r0592Den 2656 16 16 1 1 r0592G166 r0592G167
private theorem r0592S2688N20 : Budget r0592Packed 592 r0592Den 2688 20 1 := @join r0592Packed 592 r0592Den 2688 16 4 1 0 r0592G168 r0592G169
private theorem r0592S2304N64 : Budget r0592Packed 592 r0592Den 2304 64 4 := @join r0592Packed 592 r0592Den 2304 32 32 2 2 r0592S2304N32 r0592S2336N32
private theorem r0592S2368N64 : Budget r0592Packed 592 r0592Den 2368 64 4 := @join r0592Packed 592 r0592Den 2368 32 32 2 2 r0592S2368N32 r0592S2400N32
private theorem r0592S2432N64 : Budget r0592Packed 592 r0592Den 2432 64 4 := @join r0592Packed 592 r0592Den 2432 32 32 2 2 r0592S2432N32 r0592S2464N32
private theorem r0592S2496N64 : Budget r0592Packed 592 r0592Den 2496 64 4 := @join r0592Packed 592 r0592Den 2496 32 32 2 2 r0592S2496N32 r0592S2528N32
private theorem r0592S2560N64 : Budget r0592Packed 592 r0592Den 2560 64 4 := @join r0592Packed 592 r0592Den 2560 32 32 2 2 r0592S2560N32 r0592S2592N32
private theorem r0592S2624N64 : Budget r0592Packed 592 r0592Den 2624 64 4 := @join r0592Packed 592 r0592Den 2624 32 32 2 2 r0592S2624N32 r0592S2656N32
private theorem r0592S2304N128 : Budget r0592Packed 592 r0592Den 2304 128 8 := @join r0592Packed 592 r0592Den 2304 64 64 4 4 r0592S2304N64 r0592S2368N64
private theorem r0592S2432N128 : Budget r0592Packed 592 r0592Den 2432 128 8 := @join r0592Packed 592 r0592Den 2432 64 64 4 4 r0592S2432N64 r0592S2496N64
private theorem r0592S2560N128 : Budget r0592Packed 592 r0592Den 2560 128 8 := @join r0592Packed 592 r0592Den 2560 64 64 4 4 r0592S2560N64 r0592S2624N64
private theorem r0592S2304N256 : Budget r0592Packed 592 r0592Den 2304 256 16 := @join r0592Packed 592 r0592Den 2304 128 128 8 8 r0592S2304N128 r0592S2432N128
private theorem r0592S2560N148 : Budget r0592Packed 592 r0592Den 2560 148 9 := @join r0592Packed 592 r0592Den 2560 128 20 8 1 r0592S2560N128 r0592S2688N20
private theorem r0592S2304N404 : Budget r0592Packed 592 r0592Den 2304 404 25 := @join r0592Packed 592 r0592Den 2304 256 148 16 9 r0592S2304N256 r0592S2560N148
theorem r0592Part3 : Budget r0592Packed 592 r0592Den 2304 404 25 := r0592S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
