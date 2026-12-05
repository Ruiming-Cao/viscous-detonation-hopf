import Round2uBatch2653Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2653G144 : Budget r2653Packed 2653 r2653Den 2304 16 1 := by decide +kernel
private theorem r2653G145 : Budget r2653Packed 2653 r2653Den 2320 16 1 := by decide +kernel
private theorem r2653G146 : Budget r2653Packed 2653 r2653Den 2336 16 1 := by decide +kernel
private theorem r2653G147 : Budget r2653Packed 2653 r2653Den 2352 16 1 := by decide +kernel
private theorem r2653G148 : Budget r2653Packed 2653 r2653Den 2368 16 1 := by decide +kernel
private theorem r2653G149 : Budget r2653Packed 2653 r2653Den 2384 16 49 := by decide +kernel
private theorem r2653G150 : Budget r2653Packed 2653 r2653Den 2400 16 48 := by decide +kernel
private theorem r2653G151 : Budget r2653Packed 2653 r2653Den 2416 16 27 := by decide +kernel
private theorem r2653G152 : Budget r2653Packed 2653 r2653Den 2432 16 18 := by decide +kernel
private theorem r2653G153 : Budget r2653Packed 2653 r2653Den 2448 16 24 := by decide +kernel
private theorem r2653G154 : Budget r2653Packed 2653 r2653Den 2464 16 14 := by decide +kernel
private theorem r2653G155 : Budget r2653Packed 2653 r2653Den 2480 16 21 := by decide +kernel
private theorem r2653G156 : Budget r2653Packed 2653 r2653Den 2496 16 28 := by decide +kernel
private theorem r2653G157 : Budget r2653Packed 2653 r2653Den 2512 16 38 := by decide +kernel
private theorem r2653G158 : Budget r2653Packed 2653 r2653Den 2528 16 27 := by decide +kernel
private theorem r2653G159 : Budget r2653Packed 2653 r2653Den 2544 16 55 := by decide +kernel
private theorem r2653G160 : Budget r2653Packed 2653 r2653Den 2560 16 60 := by decide +kernel
private theorem r2653G161 : Budget r2653Packed 2653 r2653Den 2576 16 77 := by decide +kernel
private theorem r2653G162 : Budget r2653Packed 2653 r2653Den 2592 16 89 := by decide +kernel
private theorem r2653G163 : Budget r2653Packed 2653 r2653Den 2608 16 28 := by decide +kernel
private theorem r2653G164 : Budget r2653Packed 2653 r2653Den 2624 16 74 := by decide +kernel
private theorem r2653G165 : Budget r2653Packed 2653 r2653Den 2640 16 74 := by decide +kernel
private theorem r2653G166 : Budget r2653Packed 2653 r2653Den 2656 16 173 := by decide +kernel
private theorem r2653G167 : Budget r2653Packed 2653 r2653Den 2672 16 247 := by decide +kernel
private theorem r2653G168 : Budget r2653Packed 2653 r2653Den 2688 16 4 := by decide +kernel
private theorem r2653G169 : Budget r2653Packed 2653 r2653Den 2704 4 0 := by decide +kernel
private theorem r2653S2304N32 : Budget r2653Packed 2653 r2653Den 2304 32 2 := @join r2653Packed 2653 r2653Den 2304 16 16 1 1 r2653G144 r2653G145
private theorem r2653S2336N32 : Budget r2653Packed 2653 r2653Den 2336 32 2 := @join r2653Packed 2653 r2653Den 2336 16 16 1 1 r2653G146 r2653G147
private theorem r2653S2368N32 : Budget r2653Packed 2653 r2653Den 2368 32 50 := @join r2653Packed 2653 r2653Den 2368 16 16 1 49 r2653G148 r2653G149
private theorem r2653S2400N32 : Budget r2653Packed 2653 r2653Den 2400 32 75 := @join r2653Packed 2653 r2653Den 2400 16 16 48 27 r2653G150 r2653G151
private theorem r2653S2432N32 : Budget r2653Packed 2653 r2653Den 2432 32 42 := @join r2653Packed 2653 r2653Den 2432 16 16 18 24 r2653G152 r2653G153
private theorem r2653S2464N32 : Budget r2653Packed 2653 r2653Den 2464 32 35 := @join r2653Packed 2653 r2653Den 2464 16 16 14 21 r2653G154 r2653G155
private theorem r2653S2496N32 : Budget r2653Packed 2653 r2653Den 2496 32 66 := @join r2653Packed 2653 r2653Den 2496 16 16 28 38 r2653G156 r2653G157
private theorem r2653S2528N32 : Budget r2653Packed 2653 r2653Den 2528 32 82 := @join r2653Packed 2653 r2653Den 2528 16 16 27 55 r2653G158 r2653G159
private theorem r2653S2560N32 : Budget r2653Packed 2653 r2653Den 2560 32 137 := @join r2653Packed 2653 r2653Den 2560 16 16 60 77 r2653G160 r2653G161
private theorem r2653S2592N32 : Budget r2653Packed 2653 r2653Den 2592 32 117 := @join r2653Packed 2653 r2653Den 2592 16 16 89 28 r2653G162 r2653G163
private theorem r2653S2624N32 : Budget r2653Packed 2653 r2653Den 2624 32 148 := @join r2653Packed 2653 r2653Den 2624 16 16 74 74 r2653G164 r2653G165
private theorem r2653S2656N32 : Budget r2653Packed 2653 r2653Den 2656 32 420 := @join r2653Packed 2653 r2653Den 2656 16 16 173 247 r2653G166 r2653G167
private theorem r2653S2688N20 : Budget r2653Packed 2653 r2653Den 2688 20 4 := @join r2653Packed 2653 r2653Den 2688 16 4 4 0 r2653G168 r2653G169
private theorem r2653S2304N64 : Budget r2653Packed 2653 r2653Den 2304 64 4 := @join r2653Packed 2653 r2653Den 2304 32 32 2 2 r2653S2304N32 r2653S2336N32
private theorem r2653S2368N64 : Budget r2653Packed 2653 r2653Den 2368 64 125 := @join r2653Packed 2653 r2653Den 2368 32 32 50 75 r2653S2368N32 r2653S2400N32
private theorem r2653S2432N64 : Budget r2653Packed 2653 r2653Den 2432 64 77 := @join r2653Packed 2653 r2653Den 2432 32 32 42 35 r2653S2432N32 r2653S2464N32
private theorem r2653S2496N64 : Budget r2653Packed 2653 r2653Den 2496 64 148 := @join r2653Packed 2653 r2653Den 2496 32 32 66 82 r2653S2496N32 r2653S2528N32
private theorem r2653S2560N64 : Budget r2653Packed 2653 r2653Den 2560 64 254 := @join r2653Packed 2653 r2653Den 2560 32 32 137 117 r2653S2560N32 r2653S2592N32
private theorem r2653S2624N64 : Budget r2653Packed 2653 r2653Den 2624 64 568 := @join r2653Packed 2653 r2653Den 2624 32 32 148 420 r2653S2624N32 r2653S2656N32
private theorem r2653S2304N128 : Budget r2653Packed 2653 r2653Den 2304 128 129 := @join r2653Packed 2653 r2653Den 2304 64 64 4 125 r2653S2304N64 r2653S2368N64
private theorem r2653S2432N128 : Budget r2653Packed 2653 r2653Den 2432 128 225 := @join r2653Packed 2653 r2653Den 2432 64 64 77 148 r2653S2432N64 r2653S2496N64
private theorem r2653S2560N128 : Budget r2653Packed 2653 r2653Den 2560 128 822 := @join r2653Packed 2653 r2653Den 2560 64 64 254 568 r2653S2560N64 r2653S2624N64
private theorem r2653S2304N256 : Budget r2653Packed 2653 r2653Den 2304 256 354 := @join r2653Packed 2653 r2653Den 2304 128 128 129 225 r2653S2304N128 r2653S2432N128
private theorem r2653S2560N148 : Budget r2653Packed 2653 r2653Den 2560 148 826 := @join r2653Packed 2653 r2653Den 2560 128 20 822 4 r2653S2560N128 r2653S2688N20
private theorem r2653S2304N404 : Budget r2653Packed 2653 r2653Den 2304 404 1180 := @join r2653Packed 2653 r2653Den 2304 256 148 354 826 r2653S2304N256 r2653S2560N148
theorem r2653Part3 : Budget r2653Packed 2653 r2653Den 2304 404 1180 := r2653S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
