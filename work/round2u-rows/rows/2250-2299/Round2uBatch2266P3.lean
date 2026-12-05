import Round2uBatch2266Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2266G144 : Budget r2266Packed 2266 r2266Den 2304 16 14 := by decide +kernel
private theorem r2266G145 : Budget r2266Packed 2266 r2266Den 2320 16 12 := by decide +kernel
private theorem r2266G146 : Budget r2266Packed 2266 r2266Den 2336 16 4 := by decide +kernel
private theorem r2266G147 : Budget r2266Packed 2266 r2266Den 2352 16 6 := by decide +kernel
private theorem r2266G148 : Budget r2266Packed 2266 r2266Den 2368 16 6 := by decide +kernel
private theorem r2266G149 : Budget r2266Packed 2266 r2266Den 2384 16 2 := by decide +kernel
private theorem r2266G150 : Budget r2266Packed 2266 r2266Den 2400 16 2 := by decide +kernel
private theorem r2266G151 : Budget r2266Packed 2266 r2266Den 2416 16 2 := by decide +kernel
private theorem r2266G152 : Budget r2266Packed 2266 r2266Den 2432 16 1 := by decide +kernel
private theorem r2266G153 : Budget r2266Packed 2266 r2266Den 2448 16 1 := by decide +kernel
private theorem r2266G154 : Budget r2266Packed 2266 r2266Den 2464 16 1 := by decide +kernel
private theorem r2266G155 : Budget r2266Packed 2266 r2266Den 2480 16 2 := by decide +kernel
private theorem r2266G156 : Budget r2266Packed 2266 r2266Den 2496 16 2 := by decide +kernel
private theorem r2266G157 : Budget r2266Packed 2266 r2266Den 2512 16 2 := by decide +kernel
private theorem r2266G158 : Budget r2266Packed 2266 r2266Den 2528 16 1 := by decide +kernel
private theorem r2266G159 : Budget r2266Packed 2266 r2266Den 2544 16 2 := by decide +kernel
private theorem r2266G160 : Budget r2266Packed 2266 r2266Den 2560 16 4 := by decide +kernel
private theorem r2266G161 : Budget r2266Packed 2266 r2266Den 2576 16 2 := by decide +kernel
private theorem r2266G162 : Budget r2266Packed 2266 r2266Den 2592 16 5 := by decide +kernel
private theorem r2266G163 : Budget r2266Packed 2266 r2266Den 2608 16 4 := by decide +kernel
private theorem r2266G164 : Budget r2266Packed 2266 r2266Den 2624 16 5 := by decide +kernel
private theorem r2266G165 : Budget r2266Packed 2266 r2266Den 2640 16 11 := by decide +kernel
private theorem r2266G166 : Budget r2266Packed 2266 r2266Den 2656 16 12 := by decide +kernel
private theorem r2266G167 : Budget r2266Packed 2266 r2266Den 2672 16 4 := by decide +kernel
private theorem r2266G168 : Budget r2266Packed 2266 r2266Den 2688 16 1 := by decide +kernel
private theorem r2266G169 : Budget r2266Packed 2266 r2266Den 2704 4 0 := by decide +kernel
private theorem r2266S2304N32 : Budget r2266Packed 2266 r2266Den 2304 32 26 := @join r2266Packed 2266 r2266Den 2304 16 16 14 12 r2266G144 r2266G145
private theorem r2266S2336N32 : Budget r2266Packed 2266 r2266Den 2336 32 10 := @join r2266Packed 2266 r2266Den 2336 16 16 4 6 r2266G146 r2266G147
private theorem r2266S2368N32 : Budget r2266Packed 2266 r2266Den 2368 32 8 := @join r2266Packed 2266 r2266Den 2368 16 16 6 2 r2266G148 r2266G149
private theorem r2266S2400N32 : Budget r2266Packed 2266 r2266Den 2400 32 4 := @join r2266Packed 2266 r2266Den 2400 16 16 2 2 r2266G150 r2266G151
private theorem r2266S2432N32 : Budget r2266Packed 2266 r2266Den 2432 32 2 := @join r2266Packed 2266 r2266Den 2432 16 16 1 1 r2266G152 r2266G153
private theorem r2266S2464N32 : Budget r2266Packed 2266 r2266Den 2464 32 3 := @join r2266Packed 2266 r2266Den 2464 16 16 1 2 r2266G154 r2266G155
private theorem r2266S2496N32 : Budget r2266Packed 2266 r2266Den 2496 32 4 := @join r2266Packed 2266 r2266Den 2496 16 16 2 2 r2266G156 r2266G157
private theorem r2266S2528N32 : Budget r2266Packed 2266 r2266Den 2528 32 3 := @join r2266Packed 2266 r2266Den 2528 16 16 1 2 r2266G158 r2266G159
private theorem r2266S2560N32 : Budget r2266Packed 2266 r2266Den 2560 32 6 := @join r2266Packed 2266 r2266Den 2560 16 16 4 2 r2266G160 r2266G161
private theorem r2266S2592N32 : Budget r2266Packed 2266 r2266Den 2592 32 9 := @join r2266Packed 2266 r2266Den 2592 16 16 5 4 r2266G162 r2266G163
private theorem r2266S2624N32 : Budget r2266Packed 2266 r2266Den 2624 32 16 := @join r2266Packed 2266 r2266Den 2624 16 16 5 11 r2266G164 r2266G165
private theorem r2266S2656N32 : Budget r2266Packed 2266 r2266Den 2656 32 16 := @join r2266Packed 2266 r2266Den 2656 16 16 12 4 r2266G166 r2266G167
private theorem r2266S2688N20 : Budget r2266Packed 2266 r2266Den 2688 20 1 := @join r2266Packed 2266 r2266Den 2688 16 4 1 0 r2266G168 r2266G169
private theorem r2266S2304N64 : Budget r2266Packed 2266 r2266Den 2304 64 36 := @join r2266Packed 2266 r2266Den 2304 32 32 26 10 r2266S2304N32 r2266S2336N32
private theorem r2266S2368N64 : Budget r2266Packed 2266 r2266Den 2368 64 12 := @join r2266Packed 2266 r2266Den 2368 32 32 8 4 r2266S2368N32 r2266S2400N32
private theorem r2266S2432N64 : Budget r2266Packed 2266 r2266Den 2432 64 5 := @join r2266Packed 2266 r2266Den 2432 32 32 2 3 r2266S2432N32 r2266S2464N32
private theorem r2266S2496N64 : Budget r2266Packed 2266 r2266Den 2496 64 7 := @join r2266Packed 2266 r2266Den 2496 32 32 4 3 r2266S2496N32 r2266S2528N32
private theorem r2266S2560N64 : Budget r2266Packed 2266 r2266Den 2560 64 15 := @join r2266Packed 2266 r2266Den 2560 32 32 6 9 r2266S2560N32 r2266S2592N32
private theorem r2266S2624N64 : Budget r2266Packed 2266 r2266Den 2624 64 32 := @join r2266Packed 2266 r2266Den 2624 32 32 16 16 r2266S2624N32 r2266S2656N32
private theorem r2266S2304N128 : Budget r2266Packed 2266 r2266Den 2304 128 48 := @join r2266Packed 2266 r2266Den 2304 64 64 36 12 r2266S2304N64 r2266S2368N64
private theorem r2266S2432N128 : Budget r2266Packed 2266 r2266Den 2432 128 12 := @join r2266Packed 2266 r2266Den 2432 64 64 5 7 r2266S2432N64 r2266S2496N64
private theorem r2266S2560N128 : Budget r2266Packed 2266 r2266Den 2560 128 47 := @join r2266Packed 2266 r2266Den 2560 64 64 15 32 r2266S2560N64 r2266S2624N64
private theorem r2266S2304N256 : Budget r2266Packed 2266 r2266Den 2304 256 60 := @join r2266Packed 2266 r2266Den 2304 128 128 48 12 r2266S2304N128 r2266S2432N128
private theorem r2266S2560N148 : Budget r2266Packed 2266 r2266Den 2560 148 48 := @join r2266Packed 2266 r2266Den 2560 128 20 47 1 r2266S2560N128 r2266S2688N20
private theorem r2266S2304N404 : Budget r2266Packed 2266 r2266Den 2304 404 108 := @join r2266Packed 2266 r2266Den 2304 256 148 60 48 r2266S2304N256 r2266S2560N148
theorem r2266Part3 : Budget r2266Packed 2266 r2266Den 2304 404 108 := r2266S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
