import Round2uBatch2555Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2555G144 : Budget r2555Packed 2555 r2555Den 2304 16 1 := by decide +kernel
private theorem r2555G145 : Budget r2555Packed 2555 r2555Den 2320 16 1 := by decide +kernel
private theorem r2555G146 : Budget r2555Packed 2555 r2555Den 2336 16 1 := by decide +kernel
private theorem r2555G147 : Budget r2555Packed 2555 r2555Den 2352 16 1 := by decide +kernel
private theorem r2555G148 : Budget r2555Packed 2555 r2555Den 2368 16 1 := by decide +kernel
private theorem r2555G149 : Budget r2555Packed 2555 r2555Den 2384 16 9 := by decide +kernel
private theorem r2555G150 : Budget r2555Packed 2555 r2555Den 2400 16 8 := by decide +kernel
private theorem r2555G151 : Budget r2555Packed 2555 r2555Den 2416 16 7 := by decide +kernel
private theorem r2555G152 : Budget r2555Packed 2555 r2555Den 2432 16 4 := by decide +kernel
private theorem r2555G153 : Budget r2555Packed 2555 r2555Den 2448 16 8 := by decide +kernel
private theorem r2555G154 : Budget r2555Packed 2555 r2555Den 2464 16 8 := by decide +kernel
private theorem r2555G155 : Budget r2555Packed 2555 r2555Den 2480 16 14 := by decide +kernel
private theorem r2555G156 : Budget r2555Packed 2555 r2555Den 2496 16 14 := by decide +kernel
private theorem r2555G157 : Budget r2555Packed 2555 r2555Den 2512 16 37 := by decide +kernel
private theorem r2555G158 : Budget r2555Packed 2555 r2555Den 2528 16 116 := by decide +kernel
private theorem r2555G159 : Budget r2555Packed 2555 r2555Den 2544 16 152 := by decide +kernel
private theorem r2555G160 : Budget r2555Packed 2555 r2555Den 2560 16 16 := by decide +kernel
private theorem r2555G161 : Budget r2555Packed 2555 r2555Den 2576 16 29 := by decide +kernel
private theorem r2555G162 : Budget r2555Packed 2555 r2555Den 2592 16 25 := by decide +kernel
private theorem r2555G163 : Budget r2555Packed 2555 r2555Den 2608 16 35 := by decide +kernel
private theorem r2555G164 : Budget r2555Packed 2555 r2555Den 2624 16 21 := by decide +kernel
private theorem r2555G165 : Budget r2555Packed 2555 r2555Den 2640 16 34 := by decide +kernel
private theorem r2555G166 : Budget r2555Packed 2555 r2555Den 2656 16 75 := by decide +kernel
private theorem r2555G167 : Budget r2555Packed 2555 r2555Den 2672 16 52 := by decide +kernel
private theorem r2555G168 : Budget r2555Packed 2555 r2555Den 2688 16 2 := by decide +kernel
private theorem r2555G169 : Budget r2555Packed 2555 r2555Den 2704 4 0 := by decide +kernel
private theorem r2555S2304N32 : Budget r2555Packed 2555 r2555Den 2304 32 2 := @join r2555Packed 2555 r2555Den 2304 16 16 1 1 r2555G144 r2555G145
private theorem r2555S2336N32 : Budget r2555Packed 2555 r2555Den 2336 32 2 := @join r2555Packed 2555 r2555Den 2336 16 16 1 1 r2555G146 r2555G147
private theorem r2555S2368N32 : Budget r2555Packed 2555 r2555Den 2368 32 10 := @join r2555Packed 2555 r2555Den 2368 16 16 1 9 r2555G148 r2555G149
private theorem r2555S2400N32 : Budget r2555Packed 2555 r2555Den 2400 32 15 := @join r2555Packed 2555 r2555Den 2400 16 16 8 7 r2555G150 r2555G151
private theorem r2555S2432N32 : Budget r2555Packed 2555 r2555Den 2432 32 12 := @join r2555Packed 2555 r2555Den 2432 16 16 4 8 r2555G152 r2555G153
private theorem r2555S2464N32 : Budget r2555Packed 2555 r2555Den 2464 32 22 := @join r2555Packed 2555 r2555Den 2464 16 16 8 14 r2555G154 r2555G155
private theorem r2555S2496N32 : Budget r2555Packed 2555 r2555Den 2496 32 51 := @join r2555Packed 2555 r2555Den 2496 16 16 14 37 r2555G156 r2555G157
private theorem r2555S2528N32 : Budget r2555Packed 2555 r2555Den 2528 32 268 := @join r2555Packed 2555 r2555Den 2528 16 16 116 152 r2555G158 r2555G159
private theorem r2555S2560N32 : Budget r2555Packed 2555 r2555Den 2560 32 45 := @join r2555Packed 2555 r2555Den 2560 16 16 16 29 r2555G160 r2555G161
private theorem r2555S2592N32 : Budget r2555Packed 2555 r2555Den 2592 32 60 := @join r2555Packed 2555 r2555Den 2592 16 16 25 35 r2555G162 r2555G163
private theorem r2555S2624N32 : Budget r2555Packed 2555 r2555Den 2624 32 55 := @join r2555Packed 2555 r2555Den 2624 16 16 21 34 r2555G164 r2555G165
private theorem r2555S2656N32 : Budget r2555Packed 2555 r2555Den 2656 32 127 := @join r2555Packed 2555 r2555Den 2656 16 16 75 52 r2555G166 r2555G167
private theorem r2555S2688N20 : Budget r2555Packed 2555 r2555Den 2688 20 2 := @join r2555Packed 2555 r2555Den 2688 16 4 2 0 r2555G168 r2555G169
private theorem r2555S2304N64 : Budget r2555Packed 2555 r2555Den 2304 64 4 := @join r2555Packed 2555 r2555Den 2304 32 32 2 2 r2555S2304N32 r2555S2336N32
private theorem r2555S2368N64 : Budget r2555Packed 2555 r2555Den 2368 64 25 := @join r2555Packed 2555 r2555Den 2368 32 32 10 15 r2555S2368N32 r2555S2400N32
private theorem r2555S2432N64 : Budget r2555Packed 2555 r2555Den 2432 64 34 := @join r2555Packed 2555 r2555Den 2432 32 32 12 22 r2555S2432N32 r2555S2464N32
private theorem r2555S2496N64 : Budget r2555Packed 2555 r2555Den 2496 64 319 := @join r2555Packed 2555 r2555Den 2496 32 32 51 268 r2555S2496N32 r2555S2528N32
private theorem r2555S2560N64 : Budget r2555Packed 2555 r2555Den 2560 64 105 := @join r2555Packed 2555 r2555Den 2560 32 32 45 60 r2555S2560N32 r2555S2592N32
private theorem r2555S2624N64 : Budget r2555Packed 2555 r2555Den 2624 64 182 := @join r2555Packed 2555 r2555Den 2624 32 32 55 127 r2555S2624N32 r2555S2656N32
private theorem r2555S2304N128 : Budget r2555Packed 2555 r2555Den 2304 128 29 := @join r2555Packed 2555 r2555Den 2304 64 64 4 25 r2555S2304N64 r2555S2368N64
private theorem r2555S2432N128 : Budget r2555Packed 2555 r2555Den 2432 128 353 := @join r2555Packed 2555 r2555Den 2432 64 64 34 319 r2555S2432N64 r2555S2496N64
private theorem r2555S2560N128 : Budget r2555Packed 2555 r2555Den 2560 128 287 := @join r2555Packed 2555 r2555Den 2560 64 64 105 182 r2555S2560N64 r2555S2624N64
private theorem r2555S2304N256 : Budget r2555Packed 2555 r2555Den 2304 256 382 := @join r2555Packed 2555 r2555Den 2304 128 128 29 353 r2555S2304N128 r2555S2432N128
private theorem r2555S2560N148 : Budget r2555Packed 2555 r2555Den 2560 148 289 := @join r2555Packed 2555 r2555Den 2560 128 20 287 2 r2555S2560N128 r2555S2688N20
private theorem r2555S2304N404 : Budget r2555Packed 2555 r2555Den 2304 404 671 := @join r2555Packed 2555 r2555Den 2304 256 148 382 289 r2555S2304N256 r2555S2560N148
theorem r2555Part3 : Budget r2555Packed 2555 r2555Den 2304 404 671 := r2555S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
