import Round2uBatch2528Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2528G144 : Budget r2528Packed 2528 r2528Den 2304 16 1 := by decide +kernel
private theorem r2528G145 : Budget r2528Packed 2528 r2528Den 2320 16 1 := by decide +kernel
private theorem r2528G146 : Budget r2528Packed 2528 r2528Den 2336 16 1 := by decide +kernel
private theorem r2528G147 : Budget r2528Packed 2528 r2528Den 2352 16 1 := by decide +kernel
private theorem r2528G148 : Budget r2528Packed 2528 r2528Den 2368 16 1 := by decide +kernel
private theorem r2528G149 : Budget r2528Packed 2528 r2528Den 2384 16 36 := by decide +kernel
private theorem r2528G150 : Budget r2528Packed 2528 r2528Den 2400 16 26 := by decide +kernel
private theorem r2528G151 : Budget r2528Packed 2528 r2528Den 2416 16 21 := by decide +kernel
private theorem r2528G152 : Budget r2528Packed 2528 r2528Den 2432 16 27 := by decide +kernel
private theorem r2528G153 : Budget r2528Packed 2528 r2528Den 2448 16 22 := by decide +kernel
private theorem r2528G154 : Budget r2528Packed 2528 r2528Den 2464 16 13 := by decide +kernel
private theorem r2528G155 : Budget r2528Packed 2528 r2528Den 2480 16 24 := by decide +kernel
private theorem r2528G156 : Budget r2528Packed 2528 r2528Den 2496 16 18 := by decide +kernel
private theorem r2528G157 : Budget r2528Packed 2528 r2528Den 2512 16 17 := by decide +kernel
private theorem r2528G158 : Budget r2528Packed 2528 r2528Den 2528 16 26 := by decide +kernel
private theorem r2528G159 : Budget r2528Packed 2528 r2528Den 2544 16 24 := by decide +kernel
private theorem r2528G160 : Budget r2528Packed 2528 r2528Den 2560 16 65 := by decide +kernel
private theorem r2528G161 : Budget r2528Packed 2528 r2528Den 2576 16 64 := by decide +kernel
private theorem r2528G162 : Budget r2528Packed 2528 r2528Den 2592 16 49 := by decide +kernel
private theorem r2528G163 : Budget r2528Packed 2528 r2528Den 2608 16 130 := by decide +kernel
private theorem r2528G164 : Budget r2528Packed 2528 r2528Den 2624 16 99 := by decide +kernel
private theorem r2528G165 : Budget r2528Packed 2528 r2528Den 2640 16 107 := by decide +kernel
private theorem r2528G166 : Budget r2528Packed 2528 r2528Den 2656 16 140 := by decide +kernel
private theorem r2528G167 : Budget r2528Packed 2528 r2528Den 2672 16 234 := by decide +kernel
private theorem r2528G168 : Budget r2528Packed 2528 r2528Den 2688 16 4 := by decide +kernel
private theorem r2528G169 : Budget r2528Packed 2528 r2528Den 2704 4 0 := by decide +kernel
private theorem r2528S2304N32 : Budget r2528Packed 2528 r2528Den 2304 32 2 := @join r2528Packed 2528 r2528Den 2304 16 16 1 1 r2528G144 r2528G145
private theorem r2528S2336N32 : Budget r2528Packed 2528 r2528Den 2336 32 2 := @join r2528Packed 2528 r2528Den 2336 16 16 1 1 r2528G146 r2528G147
private theorem r2528S2368N32 : Budget r2528Packed 2528 r2528Den 2368 32 37 := @join r2528Packed 2528 r2528Den 2368 16 16 1 36 r2528G148 r2528G149
private theorem r2528S2400N32 : Budget r2528Packed 2528 r2528Den 2400 32 47 := @join r2528Packed 2528 r2528Den 2400 16 16 26 21 r2528G150 r2528G151
private theorem r2528S2432N32 : Budget r2528Packed 2528 r2528Den 2432 32 49 := @join r2528Packed 2528 r2528Den 2432 16 16 27 22 r2528G152 r2528G153
private theorem r2528S2464N32 : Budget r2528Packed 2528 r2528Den 2464 32 37 := @join r2528Packed 2528 r2528Den 2464 16 16 13 24 r2528G154 r2528G155
private theorem r2528S2496N32 : Budget r2528Packed 2528 r2528Den 2496 32 35 := @join r2528Packed 2528 r2528Den 2496 16 16 18 17 r2528G156 r2528G157
private theorem r2528S2528N32 : Budget r2528Packed 2528 r2528Den 2528 32 50 := @join r2528Packed 2528 r2528Den 2528 16 16 26 24 r2528G158 r2528G159
private theorem r2528S2560N32 : Budget r2528Packed 2528 r2528Den 2560 32 129 := @join r2528Packed 2528 r2528Den 2560 16 16 65 64 r2528G160 r2528G161
private theorem r2528S2592N32 : Budget r2528Packed 2528 r2528Den 2592 32 179 := @join r2528Packed 2528 r2528Den 2592 16 16 49 130 r2528G162 r2528G163
private theorem r2528S2624N32 : Budget r2528Packed 2528 r2528Den 2624 32 206 := @join r2528Packed 2528 r2528Den 2624 16 16 99 107 r2528G164 r2528G165
private theorem r2528S2656N32 : Budget r2528Packed 2528 r2528Den 2656 32 374 := @join r2528Packed 2528 r2528Den 2656 16 16 140 234 r2528G166 r2528G167
private theorem r2528S2688N20 : Budget r2528Packed 2528 r2528Den 2688 20 4 := @join r2528Packed 2528 r2528Den 2688 16 4 4 0 r2528G168 r2528G169
private theorem r2528S2304N64 : Budget r2528Packed 2528 r2528Den 2304 64 4 := @join r2528Packed 2528 r2528Den 2304 32 32 2 2 r2528S2304N32 r2528S2336N32
private theorem r2528S2368N64 : Budget r2528Packed 2528 r2528Den 2368 64 84 := @join r2528Packed 2528 r2528Den 2368 32 32 37 47 r2528S2368N32 r2528S2400N32
private theorem r2528S2432N64 : Budget r2528Packed 2528 r2528Den 2432 64 86 := @join r2528Packed 2528 r2528Den 2432 32 32 49 37 r2528S2432N32 r2528S2464N32
private theorem r2528S2496N64 : Budget r2528Packed 2528 r2528Den 2496 64 85 := @join r2528Packed 2528 r2528Den 2496 32 32 35 50 r2528S2496N32 r2528S2528N32
private theorem r2528S2560N64 : Budget r2528Packed 2528 r2528Den 2560 64 308 := @join r2528Packed 2528 r2528Den 2560 32 32 129 179 r2528S2560N32 r2528S2592N32
private theorem r2528S2624N64 : Budget r2528Packed 2528 r2528Den 2624 64 580 := @join r2528Packed 2528 r2528Den 2624 32 32 206 374 r2528S2624N32 r2528S2656N32
private theorem r2528S2304N128 : Budget r2528Packed 2528 r2528Den 2304 128 88 := @join r2528Packed 2528 r2528Den 2304 64 64 4 84 r2528S2304N64 r2528S2368N64
private theorem r2528S2432N128 : Budget r2528Packed 2528 r2528Den 2432 128 171 := @join r2528Packed 2528 r2528Den 2432 64 64 86 85 r2528S2432N64 r2528S2496N64
private theorem r2528S2560N128 : Budget r2528Packed 2528 r2528Den 2560 128 888 := @join r2528Packed 2528 r2528Den 2560 64 64 308 580 r2528S2560N64 r2528S2624N64
private theorem r2528S2304N256 : Budget r2528Packed 2528 r2528Den 2304 256 259 := @join r2528Packed 2528 r2528Den 2304 128 128 88 171 r2528S2304N128 r2528S2432N128
private theorem r2528S2560N148 : Budget r2528Packed 2528 r2528Den 2560 148 892 := @join r2528Packed 2528 r2528Den 2560 128 20 888 4 r2528S2560N128 r2528S2688N20
private theorem r2528S2304N404 : Budget r2528Packed 2528 r2528Den 2304 404 1151 := @join r2528Packed 2528 r2528Den 2304 256 148 259 892 r2528S2304N256 r2528S2560N148
theorem r2528Part3 : Budget r2528Packed 2528 r2528Den 2304 404 1151 := r2528S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
