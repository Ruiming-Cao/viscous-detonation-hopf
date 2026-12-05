import Round2uBatch2622Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2622G144 : Budget r2622Packed 2622 r2622Den 2304 16 1 := by decide +kernel
private theorem r2622G145 : Budget r2622Packed 2622 r2622Den 2320 16 1 := by decide +kernel
private theorem r2622G146 : Budget r2622Packed 2622 r2622Den 2336 16 1 := by decide +kernel
private theorem r2622G147 : Budget r2622Packed 2622 r2622Den 2352 16 1 := by decide +kernel
private theorem r2622G148 : Budget r2622Packed 2622 r2622Den 2368 16 5 := by decide +kernel
private theorem r2622G149 : Budget r2622Packed 2622 r2622Den 2384 16 151 := by decide +kernel
private theorem r2622G150 : Budget r2622Packed 2622 r2622Den 2400 16 86 := by decide +kernel
private theorem r2622G151 : Budget r2622Packed 2622 r2622Den 2416 16 100 := by decide +kernel
private theorem r2622G152 : Budget r2622Packed 2622 r2622Den 2432 16 89 := by decide +kernel
private theorem r2622G153 : Budget r2622Packed 2622 r2622Den 2448 16 79 := by decide +kernel
private theorem r2622G154 : Budget r2622Packed 2622 r2622Den 2464 16 50 := by decide +kernel
private theorem r2622G155 : Budget r2622Packed 2622 r2622Den 2480 16 38 := by decide +kernel
private theorem r2622G156 : Budget r2622Packed 2622 r2622Den 2496 16 80 := by decide +kernel
private theorem r2622G157 : Budget r2622Packed 2622 r2622Den 2512 16 73 := by decide +kernel
private theorem r2622G158 : Budget r2622Packed 2622 r2622Den 2528 16 60 := by decide +kernel
private theorem r2622G159 : Budget r2622Packed 2622 r2622Den 2544 16 123 := by decide +kernel
private theorem r2622G160 : Budget r2622Packed 2622 r2622Den 2560 16 138 := by decide +kernel
private theorem r2622G161 : Budget r2622Packed 2622 r2622Den 2576 16 151 := by decide +kernel
private theorem r2622G162 : Budget r2622Packed 2622 r2622Den 2592 16 242 := by decide +kernel
private theorem r2622G163 : Budget r2622Packed 2622 r2622Den 2608 16 158 := by decide +kernel
private theorem r2622G164 : Budget r2622Packed 2622 r2622Den 2624 16 357 := by decide +kernel
private theorem r2622G165 : Budget r2622Packed 2622 r2622Den 2640 16 799 := by decide +kernel
private theorem r2622G166 : Budget r2622Packed 2622 r2622Den 2656 16 593 := by decide +kernel
private theorem r2622G167 : Budget r2622Packed 2622 r2622Den 2672 16 418 := by decide +kernel
private theorem r2622G168 : Budget r2622Packed 2622 r2622Den 2688 16 15 := by decide +kernel
private theorem r2622G169 : Budget r2622Packed 2622 r2622Den 2704 4 0 := by decide +kernel
private theorem r2622S2304N32 : Budget r2622Packed 2622 r2622Den 2304 32 2 := @join r2622Packed 2622 r2622Den 2304 16 16 1 1 r2622G144 r2622G145
private theorem r2622S2336N32 : Budget r2622Packed 2622 r2622Den 2336 32 2 := @join r2622Packed 2622 r2622Den 2336 16 16 1 1 r2622G146 r2622G147
private theorem r2622S2368N32 : Budget r2622Packed 2622 r2622Den 2368 32 156 := @join r2622Packed 2622 r2622Den 2368 16 16 5 151 r2622G148 r2622G149
private theorem r2622S2400N32 : Budget r2622Packed 2622 r2622Den 2400 32 186 := @join r2622Packed 2622 r2622Den 2400 16 16 86 100 r2622G150 r2622G151
private theorem r2622S2432N32 : Budget r2622Packed 2622 r2622Den 2432 32 168 := @join r2622Packed 2622 r2622Den 2432 16 16 89 79 r2622G152 r2622G153
private theorem r2622S2464N32 : Budget r2622Packed 2622 r2622Den 2464 32 88 := @join r2622Packed 2622 r2622Den 2464 16 16 50 38 r2622G154 r2622G155
private theorem r2622S2496N32 : Budget r2622Packed 2622 r2622Den 2496 32 153 := @join r2622Packed 2622 r2622Den 2496 16 16 80 73 r2622G156 r2622G157
private theorem r2622S2528N32 : Budget r2622Packed 2622 r2622Den 2528 32 183 := @join r2622Packed 2622 r2622Den 2528 16 16 60 123 r2622G158 r2622G159
private theorem r2622S2560N32 : Budget r2622Packed 2622 r2622Den 2560 32 289 := @join r2622Packed 2622 r2622Den 2560 16 16 138 151 r2622G160 r2622G161
private theorem r2622S2592N32 : Budget r2622Packed 2622 r2622Den 2592 32 400 := @join r2622Packed 2622 r2622Den 2592 16 16 242 158 r2622G162 r2622G163
private theorem r2622S2624N32 : Budget r2622Packed 2622 r2622Den 2624 32 1156 := @join r2622Packed 2622 r2622Den 2624 16 16 357 799 r2622G164 r2622G165
private theorem r2622S2656N32 : Budget r2622Packed 2622 r2622Den 2656 32 1011 := @join r2622Packed 2622 r2622Den 2656 16 16 593 418 r2622G166 r2622G167
private theorem r2622S2688N20 : Budget r2622Packed 2622 r2622Den 2688 20 15 := @join r2622Packed 2622 r2622Den 2688 16 4 15 0 r2622G168 r2622G169
private theorem r2622S2304N64 : Budget r2622Packed 2622 r2622Den 2304 64 4 := @join r2622Packed 2622 r2622Den 2304 32 32 2 2 r2622S2304N32 r2622S2336N32
private theorem r2622S2368N64 : Budget r2622Packed 2622 r2622Den 2368 64 342 := @join r2622Packed 2622 r2622Den 2368 32 32 156 186 r2622S2368N32 r2622S2400N32
private theorem r2622S2432N64 : Budget r2622Packed 2622 r2622Den 2432 64 256 := @join r2622Packed 2622 r2622Den 2432 32 32 168 88 r2622S2432N32 r2622S2464N32
private theorem r2622S2496N64 : Budget r2622Packed 2622 r2622Den 2496 64 336 := @join r2622Packed 2622 r2622Den 2496 32 32 153 183 r2622S2496N32 r2622S2528N32
private theorem r2622S2560N64 : Budget r2622Packed 2622 r2622Den 2560 64 689 := @join r2622Packed 2622 r2622Den 2560 32 32 289 400 r2622S2560N32 r2622S2592N32
private theorem r2622S2624N64 : Budget r2622Packed 2622 r2622Den 2624 64 2167 := @join r2622Packed 2622 r2622Den 2624 32 32 1156 1011 r2622S2624N32 r2622S2656N32
private theorem r2622S2304N128 : Budget r2622Packed 2622 r2622Den 2304 128 346 := @join r2622Packed 2622 r2622Den 2304 64 64 4 342 r2622S2304N64 r2622S2368N64
private theorem r2622S2432N128 : Budget r2622Packed 2622 r2622Den 2432 128 592 := @join r2622Packed 2622 r2622Den 2432 64 64 256 336 r2622S2432N64 r2622S2496N64
private theorem r2622S2560N128 : Budget r2622Packed 2622 r2622Den 2560 128 2856 := @join r2622Packed 2622 r2622Den 2560 64 64 689 2167 r2622S2560N64 r2622S2624N64
private theorem r2622S2304N256 : Budget r2622Packed 2622 r2622Den 2304 256 938 := @join r2622Packed 2622 r2622Den 2304 128 128 346 592 r2622S2304N128 r2622S2432N128
private theorem r2622S2560N148 : Budget r2622Packed 2622 r2622Den 2560 148 2871 := @join r2622Packed 2622 r2622Den 2560 128 20 2856 15 r2622S2560N128 r2622S2688N20
private theorem r2622S2304N404 : Budget r2622Packed 2622 r2622Den 2304 404 3809 := @join r2622Packed 2622 r2622Den 2304 256 148 938 2871 r2622S2304N256 r2622S2560N148
theorem r2622Part3 : Budget r2622Packed 2622 r2622Den 2304 404 3809 := r2622S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
