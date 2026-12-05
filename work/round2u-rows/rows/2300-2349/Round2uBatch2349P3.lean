import Round2uBatch2349Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2349G144 : Budget r2349Packed 2349 r2349Den 2304 16 1 := by decide +kernel
private theorem r2349G145 : Budget r2349Packed 2349 r2349Den 2320 16 1 := by decide +kernel
private theorem r2349G146 : Budget r2349Packed 2349 r2349Den 2336 16 22 := by decide +kernel
private theorem r2349G147 : Budget r2349Packed 2349 r2349Den 2352 16 22 := by decide +kernel
private theorem r2349G148 : Budget r2349Packed 2349 r2349Den 2368 16 25 := by decide +kernel
private theorem r2349G149 : Budget r2349Packed 2349 r2349Den 2384 16 7 := by decide +kernel
private theorem r2349G150 : Budget r2349Packed 2349 r2349Den 2400 16 8 := by decide +kernel
private theorem r2349G151 : Budget r2349Packed 2349 r2349Den 2416 16 5 := by decide +kernel
private theorem r2349G152 : Budget r2349Packed 2349 r2349Den 2432 16 5 := by decide +kernel
private theorem r2349G153 : Budget r2349Packed 2349 r2349Den 2448 16 5 := by decide +kernel
private theorem r2349G154 : Budget r2349Packed 2349 r2349Den 2464 16 3 := by decide +kernel
private theorem r2349G155 : Budget r2349Packed 2349 r2349Den 2480 16 4 := by decide +kernel
private theorem r2349G156 : Budget r2349Packed 2349 r2349Den 2496 16 4 := by decide +kernel
private theorem r2349G157 : Budget r2349Packed 2349 r2349Den 2512 16 6 := by decide +kernel
private theorem r2349G158 : Budget r2349Packed 2349 r2349Den 2528 16 5 := by decide +kernel
private theorem r2349G159 : Budget r2349Packed 2349 r2349Den 2544 16 8 := by decide +kernel
private theorem r2349G160 : Budget r2349Packed 2349 r2349Den 2560 16 18 := by decide +kernel
private theorem r2349G161 : Budget r2349Packed 2349 r2349Den 2576 16 24 := by decide +kernel
private theorem r2349G162 : Budget r2349Packed 2349 r2349Den 2592 16 27 := by decide +kernel
private theorem r2349G163 : Budget r2349Packed 2349 r2349Den 2608 16 33 := by decide +kernel
private theorem r2349G164 : Budget r2349Packed 2349 r2349Den 2624 16 21 := by decide +kernel
private theorem r2349G165 : Budget r2349Packed 2349 r2349Den 2640 16 31 := by decide +kernel
private theorem r2349G166 : Budget r2349Packed 2349 r2349Den 2656 16 35 := by decide +kernel
private theorem r2349G167 : Budget r2349Packed 2349 r2349Den 2672 16 47 := by decide +kernel
private theorem r2349G168 : Budget r2349Packed 2349 r2349Den 2688 16 2 := by decide +kernel
private theorem r2349G169 : Budget r2349Packed 2349 r2349Den 2704 4 0 := by decide +kernel
private theorem r2349S2304N32 : Budget r2349Packed 2349 r2349Den 2304 32 2 := @join r2349Packed 2349 r2349Den 2304 16 16 1 1 r2349G144 r2349G145
private theorem r2349S2336N32 : Budget r2349Packed 2349 r2349Den 2336 32 44 := @join r2349Packed 2349 r2349Den 2336 16 16 22 22 r2349G146 r2349G147
private theorem r2349S2368N32 : Budget r2349Packed 2349 r2349Den 2368 32 32 := @join r2349Packed 2349 r2349Den 2368 16 16 25 7 r2349G148 r2349G149
private theorem r2349S2400N32 : Budget r2349Packed 2349 r2349Den 2400 32 13 := @join r2349Packed 2349 r2349Den 2400 16 16 8 5 r2349G150 r2349G151
private theorem r2349S2432N32 : Budget r2349Packed 2349 r2349Den 2432 32 10 := @join r2349Packed 2349 r2349Den 2432 16 16 5 5 r2349G152 r2349G153
private theorem r2349S2464N32 : Budget r2349Packed 2349 r2349Den 2464 32 7 := @join r2349Packed 2349 r2349Den 2464 16 16 3 4 r2349G154 r2349G155
private theorem r2349S2496N32 : Budget r2349Packed 2349 r2349Den 2496 32 10 := @join r2349Packed 2349 r2349Den 2496 16 16 4 6 r2349G156 r2349G157
private theorem r2349S2528N32 : Budget r2349Packed 2349 r2349Den 2528 32 13 := @join r2349Packed 2349 r2349Den 2528 16 16 5 8 r2349G158 r2349G159
private theorem r2349S2560N32 : Budget r2349Packed 2349 r2349Den 2560 32 42 := @join r2349Packed 2349 r2349Den 2560 16 16 18 24 r2349G160 r2349G161
private theorem r2349S2592N32 : Budget r2349Packed 2349 r2349Den 2592 32 60 := @join r2349Packed 2349 r2349Den 2592 16 16 27 33 r2349G162 r2349G163
private theorem r2349S2624N32 : Budget r2349Packed 2349 r2349Den 2624 32 52 := @join r2349Packed 2349 r2349Den 2624 16 16 21 31 r2349G164 r2349G165
private theorem r2349S2656N32 : Budget r2349Packed 2349 r2349Den 2656 32 82 := @join r2349Packed 2349 r2349Den 2656 16 16 35 47 r2349G166 r2349G167
private theorem r2349S2688N20 : Budget r2349Packed 2349 r2349Den 2688 20 2 := @join r2349Packed 2349 r2349Den 2688 16 4 2 0 r2349G168 r2349G169
private theorem r2349S2304N64 : Budget r2349Packed 2349 r2349Den 2304 64 46 := @join r2349Packed 2349 r2349Den 2304 32 32 2 44 r2349S2304N32 r2349S2336N32
private theorem r2349S2368N64 : Budget r2349Packed 2349 r2349Den 2368 64 45 := @join r2349Packed 2349 r2349Den 2368 32 32 32 13 r2349S2368N32 r2349S2400N32
private theorem r2349S2432N64 : Budget r2349Packed 2349 r2349Den 2432 64 17 := @join r2349Packed 2349 r2349Den 2432 32 32 10 7 r2349S2432N32 r2349S2464N32
private theorem r2349S2496N64 : Budget r2349Packed 2349 r2349Den 2496 64 23 := @join r2349Packed 2349 r2349Den 2496 32 32 10 13 r2349S2496N32 r2349S2528N32
private theorem r2349S2560N64 : Budget r2349Packed 2349 r2349Den 2560 64 102 := @join r2349Packed 2349 r2349Den 2560 32 32 42 60 r2349S2560N32 r2349S2592N32
private theorem r2349S2624N64 : Budget r2349Packed 2349 r2349Den 2624 64 134 := @join r2349Packed 2349 r2349Den 2624 32 32 52 82 r2349S2624N32 r2349S2656N32
private theorem r2349S2304N128 : Budget r2349Packed 2349 r2349Den 2304 128 91 := @join r2349Packed 2349 r2349Den 2304 64 64 46 45 r2349S2304N64 r2349S2368N64
private theorem r2349S2432N128 : Budget r2349Packed 2349 r2349Den 2432 128 40 := @join r2349Packed 2349 r2349Den 2432 64 64 17 23 r2349S2432N64 r2349S2496N64
private theorem r2349S2560N128 : Budget r2349Packed 2349 r2349Den 2560 128 236 := @join r2349Packed 2349 r2349Den 2560 64 64 102 134 r2349S2560N64 r2349S2624N64
private theorem r2349S2304N256 : Budget r2349Packed 2349 r2349Den 2304 256 131 := @join r2349Packed 2349 r2349Den 2304 128 128 91 40 r2349S2304N128 r2349S2432N128
private theorem r2349S2560N148 : Budget r2349Packed 2349 r2349Den 2560 148 238 := @join r2349Packed 2349 r2349Den 2560 128 20 236 2 r2349S2560N128 r2349S2688N20
private theorem r2349S2304N404 : Budget r2349Packed 2349 r2349Den 2304 404 369 := @join r2349Packed 2349 r2349Den 2304 256 148 131 238 r2349S2304N256 r2349S2560N148
theorem r2349Part3 : Budget r2349Packed 2349 r2349Den 2304 404 369 := r2349S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
