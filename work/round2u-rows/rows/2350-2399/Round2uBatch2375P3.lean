import Round2uBatch2375Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2375G144 : Budget r2375Packed 2375 r2375Den 2304 16 1 := by decide +kernel
private theorem r2375G145 : Budget r2375Packed 2375 r2375Den 2320 16 1 := by decide +kernel
private theorem r2375G146 : Budget r2375Packed 2375 r2375Den 2336 16 4 := by decide +kernel
private theorem r2375G147 : Budget r2375Packed 2375 r2375Den 2352 16 18 := by decide +kernel
private theorem r2375G148 : Budget r2375Packed 2375 r2375Den 2368 16 40 := by decide +kernel
private theorem r2375G149 : Budget r2375Packed 2375 r2375Den 2384 16 9 := by decide +kernel
private theorem r2375G150 : Budget r2375Packed 2375 r2375Den 2400 16 8 := by decide +kernel
private theorem r2375G151 : Budget r2375Packed 2375 r2375Den 2416 16 9 := by decide +kernel
private theorem r2375G152 : Budget r2375Packed 2375 r2375Den 2432 16 8 := by decide +kernel
private theorem r2375G153 : Budget r2375Packed 2375 r2375Den 2448 16 4 := by decide +kernel
private theorem r2375G154 : Budget r2375Packed 2375 r2375Den 2464 16 5 := by decide +kernel
private theorem r2375G155 : Budget r2375Packed 2375 r2375Den 2480 16 5 := by decide +kernel
private theorem r2375G156 : Budget r2375Packed 2375 r2375Den 2496 16 8 := by decide +kernel
private theorem r2375G157 : Budget r2375Packed 2375 r2375Den 2512 16 4 := by decide +kernel
private theorem r2375G158 : Budget r2375Packed 2375 r2375Den 2528 16 8 := by decide +kernel
private theorem r2375G159 : Budget r2375Packed 2375 r2375Den 2544 16 12 := by decide +kernel
private theorem r2375G160 : Budget r2375Packed 2375 r2375Den 2560 16 15 := by decide +kernel
private theorem r2375G161 : Budget r2375Packed 2375 r2375Den 2576 16 18 := by decide +kernel
private theorem r2375G162 : Budget r2375Packed 2375 r2375Den 2592 16 19 := by decide +kernel
private theorem r2375G163 : Budget r2375Packed 2375 r2375Den 2608 16 22 := by decide +kernel
private theorem r2375G164 : Budget r2375Packed 2375 r2375Den 2624 16 17 := by decide +kernel
private theorem r2375G165 : Budget r2375Packed 2375 r2375Den 2640 16 61 := by decide +kernel
private theorem r2375G166 : Budget r2375Packed 2375 r2375Den 2656 16 49 := by decide +kernel
private theorem r2375G167 : Budget r2375Packed 2375 r2375Den 2672 16 50 := by decide +kernel
private theorem r2375G168 : Budget r2375Packed 2375 r2375Den 2688 16 2 := by decide +kernel
private theorem r2375G169 : Budget r2375Packed 2375 r2375Den 2704 4 0 := by decide +kernel
private theorem r2375S2304N32 : Budget r2375Packed 2375 r2375Den 2304 32 2 := @join r2375Packed 2375 r2375Den 2304 16 16 1 1 r2375G144 r2375G145
private theorem r2375S2336N32 : Budget r2375Packed 2375 r2375Den 2336 32 22 := @join r2375Packed 2375 r2375Den 2336 16 16 4 18 r2375G146 r2375G147
private theorem r2375S2368N32 : Budget r2375Packed 2375 r2375Den 2368 32 49 := @join r2375Packed 2375 r2375Den 2368 16 16 40 9 r2375G148 r2375G149
private theorem r2375S2400N32 : Budget r2375Packed 2375 r2375Den 2400 32 17 := @join r2375Packed 2375 r2375Den 2400 16 16 8 9 r2375G150 r2375G151
private theorem r2375S2432N32 : Budget r2375Packed 2375 r2375Den 2432 32 12 := @join r2375Packed 2375 r2375Den 2432 16 16 8 4 r2375G152 r2375G153
private theorem r2375S2464N32 : Budget r2375Packed 2375 r2375Den 2464 32 10 := @join r2375Packed 2375 r2375Den 2464 16 16 5 5 r2375G154 r2375G155
private theorem r2375S2496N32 : Budget r2375Packed 2375 r2375Den 2496 32 12 := @join r2375Packed 2375 r2375Den 2496 16 16 8 4 r2375G156 r2375G157
private theorem r2375S2528N32 : Budget r2375Packed 2375 r2375Den 2528 32 20 := @join r2375Packed 2375 r2375Den 2528 16 16 8 12 r2375G158 r2375G159
private theorem r2375S2560N32 : Budget r2375Packed 2375 r2375Den 2560 32 33 := @join r2375Packed 2375 r2375Den 2560 16 16 15 18 r2375G160 r2375G161
private theorem r2375S2592N32 : Budget r2375Packed 2375 r2375Den 2592 32 41 := @join r2375Packed 2375 r2375Den 2592 16 16 19 22 r2375G162 r2375G163
private theorem r2375S2624N32 : Budget r2375Packed 2375 r2375Den 2624 32 78 := @join r2375Packed 2375 r2375Den 2624 16 16 17 61 r2375G164 r2375G165
private theorem r2375S2656N32 : Budget r2375Packed 2375 r2375Den 2656 32 99 := @join r2375Packed 2375 r2375Den 2656 16 16 49 50 r2375G166 r2375G167
private theorem r2375S2688N20 : Budget r2375Packed 2375 r2375Den 2688 20 2 := @join r2375Packed 2375 r2375Den 2688 16 4 2 0 r2375G168 r2375G169
private theorem r2375S2304N64 : Budget r2375Packed 2375 r2375Den 2304 64 24 := @join r2375Packed 2375 r2375Den 2304 32 32 2 22 r2375S2304N32 r2375S2336N32
private theorem r2375S2368N64 : Budget r2375Packed 2375 r2375Den 2368 64 66 := @join r2375Packed 2375 r2375Den 2368 32 32 49 17 r2375S2368N32 r2375S2400N32
private theorem r2375S2432N64 : Budget r2375Packed 2375 r2375Den 2432 64 22 := @join r2375Packed 2375 r2375Den 2432 32 32 12 10 r2375S2432N32 r2375S2464N32
private theorem r2375S2496N64 : Budget r2375Packed 2375 r2375Den 2496 64 32 := @join r2375Packed 2375 r2375Den 2496 32 32 12 20 r2375S2496N32 r2375S2528N32
private theorem r2375S2560N64 : Budget r2375Packed 2375 r2375Den 2560 64 74 := @join r2375Packed 2375 r2375Den 2560 32 32 33 41 r2375S2560N32 r2375S2592N32
private theorem r2375S2624N64 : Budget r2375Packed 2375 r2375Den 2624 64 177 := @join r2375Packed 2375 r2375Den 2624 32 32 78 99 r2375S2624N32 r2375S2656N32
private theorem r2375S2304N128 : Budget r2375Packed 2375 r2375Den 2304 128 90 := @join r2375Packed 2375 r2375Den 2304 64 64 24 66 r2375S2304N64 r2375S2368N64
private theorem r2375S2432N128 : Budget r2375Packed 2375 r2375Den 2432 128 54 := @join r2375Packed 2375 r2375Den 2432 64 64 22 32 r2375S2432N64 r2375S2496N64
private theorem r2375S2560N128 : Budget r2375Packed 2375 r2375Den 2560 128 251 := @join r2375Packed 2375 r2375Den 2560 64 64 74 177 r2375S2560N64 r2375S2624N64
private theorem r2375S2304N256 : Budget r2375Packed 2375 r2375Den 2304 256 144 := @join r2375Packed 2375 r2375Den 2304 128 128 90 54 r2375S2304N128 r2375S2432N128
private theorem r2375S2560N148 : Budget r2375Packed 2375 r2375Den 2560 148 253 := @join r2375Packed 2375 r2375Den 2560 128 20 251 2 r2375S2560N128 r2375S2688N20
private theorem r2375S2304N404 : Budget r2375Packed 2375 r2375Den 2304 404 397 := @join r2375Packed 2375 r2375Den 2304 256 148 144 253 r2375S2304N256 r2375S2560N148
theorem r2375Part3 : Budget r2375Packed 2375 r2375Den 2304 404 397 := r2375S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
