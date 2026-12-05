import Round2uBatch2452Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2452G144 : Budget r2452Packed 2452 r2452Den 2304 16 1 := by decide +kernel
private theorem r2452G145 : Budget r2452Packed 2452 r2452Den 2320 16 1 := by decide +kernel
private theorem r2452G146 : Budget r2452Packed 2452 r2452Den 2336 16 1 := by decide +kernel
private theorem r2452G147 : Budget r2452Packed 2452 r2452Den 2352 16 1 := by decide +kernel
private theorem r2452G148 : Budget r2452Packed 2452 r2452Den 2368 16 1 := by decide +kernel
private theorem r2452G149 : Budget r2452Packed 2452 r2452Den 2384 16 35 := by decide +kernel
private theorem r2452G150 : Budget r2452Packed 2452 r2452Den 2400 16 21 := by decide +kernel
private theorem r2452G151 : Budget r2452Packed 2452 r2452Den 2416 16 15 := by decide +kernel
private theorem r2452G152 : Budget r2452Packed 2452 r2452Den 2432 16 19 := by decide +kernel
private theorem r2452G153 : Budget r2452Packed 2452 r2452Den 2448 16 24 := by decide +kernel
private theorem r2452G154 : Budget r2452Packed 2452 r2452Den 2464 16 14 := by decide +kernel
private theorem r2452G155 : Budget r2452Packed 2452 r2452Den 2480 16 10 := by decide +kernel
private theorem r2452G156 : Budget r2452Packed 2452 r2452Den 2496 16 16 := by decide +kernel
private theorem r2452G157 : Budget r2452Packed 2452 r2452Den 2512 16 19 := by decide +kernel
private theorem r2452G158 : Budget r2452Packed 2452 r2452Den 2528 16 28 := by decide +kernel
private theorem r2452G159 : Budget r2452Packed 2452 r2452Den 2544 16 28 := by decide +kernel
private theorem r2452G160 : Budget r2452Packed 2452 r2452Den 2560 16 40 := by decide +kernel
private theorem r2452G161 : Budget r2452Packed 2452 r2452Den 2576 16 23 := by decide +kernel
private theorem r2452G162 : Budget r2452Packed 2452 r2452Den 2592 16 77 := by decide +kernel
private theorem r2452G163 : Budget r2452Packed 2452 r2452Den 2608 16 85 := by decide +kernel
private theorem r2452G164 : Budget r2452Packed 2452 r2452Den 2624 16 122 := by decide +kernel
private theorem r2452G165 : Budget r2452Packed 2452 r2452Den 2640 16 145 := by decide +kernel
private theorem r2452G166 : Budget r2452Packed 2452 r2452Den 2656 16 132 := by decide +kernel
private theorem r2452G167 : Budget r2452Packed 2452 r2452Den 2672 16 168 := by decide +kernel
private theorem r2452G168 : Budget r2452Packed 2452 r2452Den 2688 16 4 := by decide +kernel
private theorem r2452G169 : Budget r2452Packed 2452 r2452Den 2704 4 0 := by decide +kernel
private theorem r2452S2304N32 : Budget r2452Packed 2452 r2452Den 2304 32 2 := @join r2452Packed 2452 r2452Den 2304 16 16 1 1 r2452G144 r2452G145
private theorem r2452S2336N32 : Budget r2452Packed 2452 r2452Den 2336 32 2 := @join r2452Packed 2452 r2452Den 2336 16 16 1 1 r2452G146 r2452G147
private theorem r2452S2368N32 : Budget r2452Packed 2452 r2452Den 2368 32 36 := @join r2452Packed 2452 r2452Den 2368 16 16 1 35 r2452G148 r2452G149
private theorem r2452S2400N32 : Budget r2452Packed 2452 r2452Den 2400 32 36 := @join r2452Packed 2452 r2452Den 2400 16 16 21 15 r2452G150 r2452G151
private theorem r2452S2432N32 : Budget r2452Packed 2452 r2452Den 2432 32 43 := @join r2452Packed 2452 r2452Den 2432 16 16 19 24 r2452G152 r2452G153
private theorem r2452S2464N32 : Budget r2452Packed 2452 r2452Den 2464 32 24 := @join r2452Packed 2452 r2452Den 2464 16 16 14 10 r2452G154 r2452G155
private theorem r2452S2496N32 : Budget r2452Packed 2452 r2452Den 2496 32 35 := @join r2452Packed 2452 r2452Den 2496 16 16 16 19 r2452G156 r2452G157
private theorem r2452S2528N32 : Budget r2452Packed 2452 r2452Den 2528 32 56 := @join r2452Packed 2452 r2452Den 2528 16 16 28 28 r2452G158 r2452G159
private theorem r2452S2560N32 : Budget r2452Packed 2452 r2452Den 2560 32 63 := @join r2452Packed 2452 r2452Den 2560 16 16 40 23 r2452G160 r2452G161
private theorem r2452S2592N32 : Budget r2452Packed 2452 r2452Den 2592 32 162 := @join r2452Packed 2452 r2452Den 2592 16 16 77 85 r2452G162 r2452G163
private theorem r2452S2624N32 : Budget r2452Packed 2452 r2452Den 2624 32 267 := @join r2452Packed 2452 r2452Den 2624 16 16 122 145 r2452G164 r2452G165
private theorem r2452S2656N32 : Budget r2452Packed 2452 r2452Den 2656 32 300 := @join r2452Packed 2452 r2452Den 2656 16 16 132 168 r2452G166 r2452G167
private theorem r2452S2688N20 : Budget r2452Packed 2452 r2452Den 2688 20 4 := @join r2452Packed 2452 r2452Den 2688 16 4 4 0 r2452G168 r2452G169
private theorem r2452S2304N64 : Budget r2452Packed 2452 r2452Den 2304 64 4 := @join r2452Packed 2452 r2452Den 2304 32 32 2 2 r2452S2304N32 r2452S2336N32
private theorem r2452S2368N64 : Budget r2452Packed 2452 r2452Den 2368 64 72 := @join r2452Packed 2452 r2452Den 2368 32 32 36 36 r2452S2368N32 r2452S2400N32
private theorem r2452S2432N64 : Budget r2452Packed 2452 r2452Den 2432 64 67 := @join r2452Packed 2452 r2452Den 2432 32 32 43 24 r2452S2432N32 r2452S2464N32
private theorem r2452S2496N64 : Budget r2452Packed 2452 r2452Den 2496 64 91 := @join r2452Packed 2452 r2452Den 2496 32 32 35 56 r2452S2496N32 r2452S2528N32
private theorem r2452S2560N64 : Budget r2452Packed 2452 r2452Den 2560 64 225 := @join r2452Packed 2452 r2452Den 2560 32 32 63 162 r2452S2560N32 r2452S2592N32
private theorem r2452S2624N64 : Budget r2452Packed 2452 r2452Den 2624 64 567 := @join r2452Packed 2452 r2452Den 2624 32 32 267 300 r2452S2624N32 r2452S2656N32
private theorem r2452S2304N128 : Budget r2452Packed 2452 r2452Den 2304 128 76 := @join r2452Packed 2452 r2452Den 2304 64 64 4 72 r2452S2304N64 r2452S2368N64
private theorem r2452S2432N128 : Budget r2452Packed 2452 r2452Den 2432 128 158 := @join r2452Packed 2452 r2452Den 2432 64 64 67 91 r2452S2432N64 r2452S2496N64
private theorem r2452S2560N128 : Budget r2452Packed 2452 r2452Den 2560 128 792 := @join r2452Packed 2452 r2452Den 2560 64 64 225 567 r2452S2560N64 r2452S2624N64
private theorem r2452S2304N256 : Budget r2452Packed 2452 r2452Den 2304 256 234 := @join r2452Packed 2452 r2452Den 2304 128 128 76 158 r2452S2304N128 r2452S2432N128
private theorem r2452S2560N148 : Budget r2452Packed 2452 r2452Den 2560 148 796 := @join r2452Packed 2452 r2452Den 2560 128 20 792 4 r2452S2560N128 r2452S2688N20
private theorem r2452S2304N404 : Budget r2452Packed 2452 r2452Den 2304 404 1030 := @join r2452Packed 2452 r2452Den 2304 256 148 234 796 r2452S2304N256 r2452S2560N148
theorem r2452Part3 : Budget r2452Packed 2452 r2452Den 2304 404 1030 := r2452S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
