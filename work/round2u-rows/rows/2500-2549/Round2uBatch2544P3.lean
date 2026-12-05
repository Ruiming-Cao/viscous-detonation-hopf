import Round2uBatch2544Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2544G144 : Budget r2544Packed 2544 r2544Den 2304 16 1 := by decide +kernel
private theorem r2544G145 : Budget r2544Packed 2544 r2544Den 2320 16 1 := by decide +kernel
private theorem r2544G146 : Budget r2544Packed 2544 r2544Den 2336 16 1 := by decide +kernel
private theorem r2544G147 : Budget r2544Packed 2544 r2544Den 2352 16 1 := by decide +kernel
private theorem r2544G148 : Budget r2544Packed 2544 r2544Den 2368 16 2 := by decide +kernel
private theorem r2544G149 : Budget r2544Packed 2544 r2544Den 2384 16 33 := by decide +kernel
private theorem r2544G150 : Budget r2544Packed 2544 r2544Den 2400 16 28 := by decide +kernel
private theorem r2544G151 : Budget r2544Packed 2544 r2544Den 2416 16 21 := by decide +kernel
private theorem r2544G152 : Budget r2544Packed 2544 r2544Den 2432 16 22 := by decide +kernel
private theorem r2544G153 : Budget r2544Packed 2544 r2544Den 2448 16 16 := by decide +kernel
private theorem r2544G154 : Budget r2544Packed 2544 r2544Den 2464 16 14 := by decide +kernel
private theorem r2544G155 : Budget r2544Packed 2544 r2544Den 2480 16 13 := by decide +kernel
private theorem r2544G156 : Budget r2544Packed 2544 r2544Den 2496 16 7 := by decide +kernel
private theorem r2544G157 : Budget r2544Packed 2544 r2544Den 2512 16 22 := by decide +kernel
private theorem r2544G158 : Budget r2544Packed 2544 r2544Den 2528 16 15 := by decide +kernel
private theorem r2544G159 : Budget r2544Packed 2544 r2544Den 2544 16 25 := by decide +kernel
private theorem r2544G160 : Budget r2544Packed 2544 r2544Den 2560 16 45 := by decide +kernel
private theorem r2544G161 : Budget r2544Packed 2544 r2544Den 2576 16 51 := by decide +kernel
private theorem r2544G162 : Budget r2544Packed 2544 r2544Den 2592 16 31 := by decide +kernel
private theorem r2544G163 : Budget r2544Packed 2544 r2544Den 2608 16 107 := by decide +kernel
private theorem r2544G164 : Budget r2544Packed 2544 r2544Den 2624 16 96 := by decide +kernel
private theorem r2544G165 : Budget r2544Packed 2544 r2544Den 2640 16 117 := by decide +kernel
private theorem r2544G166 : Budget r2544Packed 2544 r2544Den 2656 16 157 := by decide +kernel
private theorem r2544G167 : Budget r2544Packed 2544 r2544Den 2672 16 105 := by decide +kernel
private theorem r2544G168 : Budget r2544Packed 2544 r2544Den 2688 16 5 := by decide +kernel
private theorem r2544G169 : Budget r2544Packed 2544 r2544Den 2704 4 0 := by decide +kernel
private theorem r2544S2304N32 : Budget r2544Packed 2544 r2544Den 2304 32 2 := @join r2544Packed 2544 r2544Den 2304 16 16 1 1 r2544G144 r2544G145
private theorem r2544S2336N32 : Budget r2544Packed 2544 r2544Den 2336 32 2 := @join r2544Packed 2544 r2544Den 2336 16 16 1 1 r2544G146 r2544G147
private theorem r2544S2368N32 : Budget r2544Packed 2544 r2544Den 2368 32 35 := @join r2544Packed 2544 r2544Den 2368 16 16 2 33 r2544G148 r2544G149
private theorem r2544S2400N32 : Budget r2544Packed 2544 r2544Den 2400 32 49 := @join r2544Packed 2544 r2544Den 2400 16 16 28 21 r2544G150 r2544G151
private theorem r2544S2432N32 : Budget r2544Packed 2544 r2544Den 2432 32 38 := @join r2544Packed 2544 r2544Den 2432 16 16 22 16 r2544G152 r2544G153
private theorem r2544S2464N32 : Budget r2544Packed 2544 r2544Den 2464 32 27 := @join r2544Packed 2544 r2544Den 2464 16 16 14 13 r2544G154 r2544G155
private theorem r2544S2496N32 : Budget r2544Packed 2544 r2544Den 2496 32 29 := @join r2544Packed 2544 r2544Den 2496 16 16 7 22 r2544G156 r2544G157
private theorem r2544S2528N32 : Budget r2544Packed 2544 r2544Den 2528 32 40 := @join r2544Packed 2544 r2544Den 2528 16 16 15 25 r2544G158 r2544G159
private theorem r2544S2560N32 : Budget r2544Packed 2544 r2544Den 2560 32 96 := @join r2544Packed 2544 r2544Den 2560 16 16 45 51 r2544G160 r2544G161
private theorem r2544S2592N32 : Budget r2544Packed 2544 r2544Den 2592 32 138 := @join r2544Packed 2544 r2544Den 2592 16 16 31 107 r2544G162 r2544G163
private theorem r2544S2624N32 : Budget r2544Packed 2544 r2544Den 2624 32 213 := @join r2544Packed 2544 r2544Den 2624 16 16 96 117 r2544G164 r2544G165
private theorem r2544S2656N32 : Budget r2544Packed 2544 r2544Den 2656 32 262 := @join r2544Packed 2544 r2544Den 2656 16 16 157 105 r2544G166 r2544G167
private theorem r2544S2688N20 : Budget r2544Packed 2544 r2544Den 2688 20 5 := @join r2544Packed 2544 r2544Den 2688 16 4 5 0 r2544G168 r2544G169
private theorem r2544S2304N64 : Budget r2544Packed 2544 r2544Den 2304 64 4 := @join r2544Packed 2544 r2544Den 2304 32 32 2 2 r2544S2304N32 r2544S2336N32
private theorem r2544S2368N64 : Budget r2544Packed 2544 r2544Den 2368 64 84 := @join r2544Packed 2544 r2544Den 2368 32 32 35 49 r2544S2368N32 r2544S2400N32
private theorem r2544S2432N64 : Budget r2544Packed 2544 r2544Den 2432 64 65 := @join r2544Packed 2544 r2544Den 2432 32 32 38 27 r2544S2432N32 r2544S2464N32
private theorem r2544S2496N64 : Budget r2544Packed 2544 r2544Den 2496 64 69 := @join r2544Packed 2544 r2544Den 2496 32 32 29 40 r2544S2496N32 r2544S2528N32
private theorem r2544S2560N64 : Budget r2544Packed 2544 r2544Den 2560 64 234 := @join r2544Packed 2544 r2544Den 2560 32 32 96 138 r2544S2560N32 r2544S2592N32
private theorem r2544S2624N64 : Budget r2544Packed 2544 r2544Den 2624 64 475 := @join r2544Packed 2544 r2544Den 2624 32 32 213 262 r2544S2624N32 r2544S2656N32
private theorem r2544S2304N128 : Budget r2544Packed 2544 r2544Den 2304 128 88 := @join r2544Packed 2544 r2544Den 2304 64 64 4 84 r2544S2304N64 r2544S2368N64
private theorem r2544S2432N128 : Budget r2544Packed 2544 r2544Den 2432 128 134 := @join r2544Packed 2544 r2544Den 2432 64 64 65 69 r2544S2432N64 r2544S2496N64
private theorem r2544S2560N128 : Budget r2544Packed 2544 r2544Den 2560 128 709 := @join r2544Packed 2544 r2544Den 2560 64 64 234 475 r2544S2560N64 r2544S2624N64
private theorem r2544S2304N256 : Budget r2544Packed 2544 r2544Den 2304 256 222 := @join r2544Packed 2544 r2544Den 2304 128 128 88 134 r2544S2304N128 r2544S2432N128
private theorem r2544S2560N148 : Budget r2544Packed 2544 r2544Den 2560 148 714 := @join r2544Packed 2544 r2544Den 2560 128 20 709 5 r2544S2560N128 r2544S2688N20
private theorem r2544S2304N404 : Budget r2544Packed 2544 r2544Den 2304 404 936 := @join r2544Packed 2544 r2544Den 2304 256 148 222 714 r2544S2304N256 r2544S2560N148
theorem r2544Part3 : Budget r2544Packed 2544 r2544Den 2304 404 936 := r2544S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
