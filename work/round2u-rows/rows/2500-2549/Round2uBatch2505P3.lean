import Round2uBatch2505Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2505G144 : Budget r2505Packed 2505 r2505Den 2304 16 1 := by decide +kernel
private theorem r2505G145 : Budget r2505Packed 2505 r2505Den 2320 16 1 := by decide +kernel
private theorem r2505G146 : Budget r2505Packed 2505 r2505Den 2336 16 1 := by decide +kernel
private theorem r2505G147 : Budget r2505Packed 2505 r2505Den 2352 16 1 := by decide +kernel
private theorem r2505G148 : Budget r2505Packed 2505 r2505Den 2368 16 3 := by decide +kernel
private theorem r2505G149 : Budget r2505Packed 2505 r2505Den 2384 16 100 := by decide +kernel
private theorem r2505G150 : Budget r2505Packed 2505 r2505Den 2400 16 84 := by decide +kernel
private theorem r2505G151 : Budget r2505Packed 2505 r2505Den 2416 16 47 := by decide +kernel
private theorem r2505G152 : Budget r2505Packed 2505 r2505Den 2432 16 114 := by decide +kernel
private theorem r2505G153 : Budget r2505Packed 2505 r2505Den 2448 16 69 := by decide +kernel
private theorem r2505G154 : Budget r2505Packed 2505 r2505Den 2464 16 33 := by decide +kernel
private theorem r2505G155 : Budget r2505Packed 2505 r2505Den 2480 16 58 := by decide +kernel
private theorem r2505G156 : Budget r2505Packed 2505 r2505Den 2496 16 75 := by decide +kernel
private theorem r2505G157 : Budget r2505Packed 2505 r2505Den 2512 16 67 := by decide +kernel
private theorem r2505G158 : Budget r2505Packed 2505 r2505Den 2528 16 69 := by decide +kernel
private theorem r2505G159 : Budget r2505Packed 2505 r2505Den 2544 16 84 := by decide +kernel
private theorem r2505G160 : Budget r2505Packed 2505 r2505Den 2560 16 152 := by decide +kernel
private theorem r2505G161 : Budget r2505Packed 2505 r2505Den 2576 16 129 := by decide +kernel
private theorem r2505G162 : Budget r2505Packed 2505 r2505Den 2592 16 208 := by decide +kernel
private theorem r2505G163 : Budget r2505Packed 2505 r2505Den 2608 16 323 := by decide +kernel
private theorem r2505G164 : Budget r2505Packed 2505 r2505Den 2624 16 312 := by decide +kernel
private theorem r2505G165 : Budget r2505Packed 2505 r2505Den 2640 16 414 := by decide +kernel
private theorem r2505G166 : Budget r2505Packed 2505 r2505Den 2656 16 433 := by decide +kernel
private theorem r2505G167 : Budget r2505Packed 2505 r2505Den 2672 16 548 := by decide +kernel
private theorem r2505G168 : Budget r2505Packed 2505 r2505Den 2688 16 15 := by decide +kernel
private theorem r2505G169 : Budget r2505Packed 2505 r2505Den 2704 4 0 := by decide +kernel
private theorem r2505S2304N32 : Budget r2505Packed 2505 r2505Den 2304 32 2 := @join r2505Packed 2505 r2505Den 2304 16 16 1 1 r2505G144 r2505G145
private theorem r2505S2336N32 : Budget r2505Packed 2505 r2505Den 2336 32 2 := @join r2505Packed 2505 r2505Den 2336 16 16 1 1 r2505G146 r2505G147
private theorem r2505S2368N32 : Budget r2505Packed 2505 r2505Den 2368 32 103 := @join r2505Packed 2505 r2505Den 2368 16 16 3 100 r2505G148 r2505G149
private theorem r2505S2400N32 : Budget r2505Packed 2505 r2505Den 2400 32 131 := @join r2505Packed 2505 r2505Den 2400 16 16 84 47 r2505G150 r2505G151
private theorem r2505S2432N32 : Budget r2505Packed 2505 r2505Den 2432 32 183 := @join r2505Packed 2505 r2505Den 2432 16 16 114 69 r2505G152 r2505G153
private theorem r2505S2464N32 : Budget r2505Packed 2505 r2505Den 2464 32 91 := @join r2505Packed 2505 r2505Den 2464 16 16 33 58 r2505G154 r2505G155
private theorem r2505S2496N32 : Budget r2505Packed 2505 r2505Den 2496 32 142 := @join r2505Packed 2505 r2505Den 2496 16 16 75 67 r2505G156 r2505G157
private theorem r2505S2528N32 : Budget r2505Packed 2505 r2505Den 2528 32 153 := @join r2505Packed 2505 r2505Den 2528 16 16 69 84 r2505G158 r2505G159
private theorem r2505S2560N32 : Budget r2505Packed 2505 r2505Den 2560 32 281 := @join r2505Packed 2505 r2505Den 2560 16 16 152 129 r2505G160 r2505G161
private theorem r2505S2592N32 : Budget r2505Packed 2505 r2505Den 2592 32 531 := @join r2505Packed 2505 r2505Den 2592 16 16 208 323 r2505G162 r2505G163
private theorem r2505S2624N32 : Budget r2505Packed 2505 r2505Den 2624 32 726 := @join r2505Packed 2505 r2505Den 2624 16 16 312 414 r2505G164 r2505G165
private theorem r2505S2656N32 : Budget r2505Packed 2505 r2505Den 2656 32 981 := @join r2505Packed 2505 r2505Den 2656 16 16 433 548 r2505G166 r2505G167
private theorem r2505S2688N20 : Budget r2505Packed 2505 r2505Den 2688 20 15 := @join r2505Packed 2505 r2505Den 2688 16 4 15 0 r2505G168 r2505G169
private theorem r2505S2304N64 : Budget r2505Packed 2505 r2505Den 2304 64 4 := @join r2505Packed 2505 r2505Den 2304 32 32 2 2 r2505S2304N32 r2505S2336N32
private theorem r2505S2368N64 : Budget r2505Packed 2505 r2505Den 2368 64 234 := @join r2505Packed 2505 r2505Den 2368 32 32 103 131 r2505S2368N32 r2505S2400N32
private theorem r2505S2432N64 : Budget r2505Packed 2505 r2505Den 2432 64 274 := @join r2505Packed 2505 r2505Den 2432 32 32 183 91 r2505S2432N32 r2505S2464N32
private theorem r2505S2496N64 : Budget r2505Packed 2505 r2505Den 2496 64 295 := @join r2505Packed 2505 r2505Den 2496 32 32 142 153 r2505S2496N32 r2505S2528N32
private theorem r2505S2560N64 : Budget r2505Packed 2505 r2505Den 2560 64 812 := @join r2505Packed 2505 r2505Den 2560 32 32 281 531 r2505S2560N32 r2505S2592N32
private theorem r2505S2624N64 : Budget r2505Packed 2505 r2505Den 2624 64 1707 := @join r2505Packed 2505 r2505Den 2624 32 32 726 981 r2505S2624N32 r2505S2656N32
private theorem r2505S2304N128 : Budget r2505Packed 2505 r2505Den 2304 128 238 := @join r2505Packed 2505 r2505Den 2304 64 64 4 234 r2505S2304N64 r2505S2368N64
private theorem r2505S2432N128 : Budget r2505Packed 2505 r2505Den 2432 128 569 := @join r2505Packed 2505 r2505Den 2432 64 64 274 295 r2505S2432N64 r2505S2496N64
private theorem r2505S2560N128 : Budget r2505Packed 2505 r2505Den 2560 128 2519 := @join r2505Packed 2505 r2505Den 2560 64 64 812 1707 r2505S2560N64 r2505S2624N64
private theorem r2505S2304N256 : Budget r2505Packed 2505 r2505Den 2304 256 807 := @join r2505Packed 2505 r2505Den 2304 128 128 238 569 r2505S2304N128 r2505S2432N128
private theorem r2505S2560N148 : Budget r2505Packed 2505 r2505Den 2560 148 2534 := @join r2505Packed 2505 r2505Den 2560 128 20 2519 15 r2505S2560N128 r2505S2688N20
private theorem r2505S2304N404 : Budget r2505Packed 2505 r2505Den 2304 404 3341 := @join r2505Packed 2505 r2505Den 2304 256 148 807 2534 r2505S2304N256 r2505S2560N148
theorem r2505Part3 : Budget r2505Packed 2505 r2505Den 2304 404 3341 := r2505S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
