import Round2uBatch1822Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1822G144 : Budget r1822Packed 1822 r1822Den 2304 16 2 := by decide +kernel
private theorem r1822G145 : Budget r1822Packed 1822 r1822Den 2320 16 1 := by decide +kernel
private theorem r1822G146 : Budget r1822Packed 1822 r1822Den 2336 16 1 := by decide +kernel
private theorem r1822G147 : Budget r1822Packed 1822 r1822Den 2352 16 1 := by decide +kernel
private theorem r1822G148 : Budget r1822Packed 1822 r1822Den 2368 16 1 := by decide +kernel
private theorem r1822G149 : Budget r1822Packed 1822 r1822Den 2384 16 1 := by decide +kernel
private theorem r1822G150 : Budget r1822Packed 1822 r1822Den 2400 16 1 := by decide +kernel
private theorem r1822G151 : Budget r1822Packed 1822 r1822Den 2416 16 1 := by decide +kernel
private theorem r1822G152 : Budget r1822Packed 1822 r1822Den 2432 16 1 := by decide +kernel
private theorem r1822G153 : Budget r1822Packed 1822 r1822Den 2448 16 1 := by decide +kernel
private theorem r1822G154 : Budget r1822Packed 1822 r1822Den 2464 16 1 := by decide +kernel
private theorem r1822G155 : Budget r1822Packed 1822 r1822Den 2480 16 1 := by decide +kernel
private theorem r1822G156 : Budget r1822Packed 1822 r1822Den 2496 16 1 := by decide +kernel
private theorem r1822G157 : Budget r1822Packed 1822 r1822Den 2512 16 1 := by decide +kernel
private theorem r1822G158 : Budget r1822Packed 1822 r1822Den 2528 16 1 := by decide +kernel
private theorem r1822G159 : Budget r1822Packed 1822 r1822Den 2544 16 1 := by decide +kernel
private theorem r1822G160 : Budget r1822Packed 1822 r1822Den 2560 16 1 := by decide +kernel
private theorem r1822G161 : Budget r1822Packed 1822 r1822Den 2576 16 1 := by decide +kernel
private theorem r1822G162 : Budget r1822Packed 1822 r1822Den 2592 16 1 := by decide +kernel
private theorem r1822G163 : Budget r1822Packed 1822 r1822Den 2608 16 1 := by decide +kernel
private theorem r1822G164 : Budget r1822Packed 1822 r1822Den 2624 16 1 := by decide +kernel
private theorem r1822G165 : Budget r1822Packed 1822 r1822Den 2640 16 1 := by decide +kernel
private theorem r1822G166 : Budget r1822Packed 1822 r1822Den 2656 16 1 := by decide +kernel
private theorem r1822G167 : Budget r1822Packed 1822 r1822Den 2672 16 1 := by decide +kernel
private theorem r1822G168 : Budget r1822Packed 1822 r1822Den 2688 16 1 := by decide +kernel
private theorem r1822G169 : Budget r1822Packed 1822 r1822Den 2704 4 0 := by decide +kernel
private theorem r1822S2304N32 : Budget r1822Packed 1822 r1822Den 2304 32 3 := @join r1822Packed 1822 r1822Den 2304 16 16 2 1 r1822G144 r1822G145
private theorem r1822S2336N32 : Budget r1822Packed 1822 r1822Den 2336 32 2 := @join r1822Packed 1822 r1822Den 2336 16 16 1 1 r1822G146 r1822G147
private theorem r1822S2368N32 : Budget r1822Packed 1822 r1822Den 2368 32 2 := @join r1822Packed 1822 r1822Den 2368 16 16 1 1 r1822G148 r1822G149
private theorem r1822S2400N32 : Budget r1822Packed 1822 r1822Den 2400 32 2 := @join r1822Packed 1822 r1822Den 2400 16 16 1 1 r1822G150 r1822G151
private theorem r1822S2432N32 : Budget r1822Packed 1822 r1822Den 2432 32 2 := @join r1822Packed 1822 r1822Den 2432 16 16 1 1 r1822G152 r1822G153
private theorem r1822S2464N32 : Budget r1822Packed 1822 r1822Den 2464 32 2 := @join r1822Packed 1822 r1822Den 2464 16 16 1 1 r1822G154 r1822G155
private theorem r1822S2496N32 : Budget r1822Packed 1822 r1822Den 2496 32 2 := @join r1822Packed 1822 r1822Den 2496 16 16 1 1 r1822G156 r1822G157
private theorem r1822S2528N32 : Budget r1822Packed 1822 r1822Den 2528 32 2 := @join r1822Packed 1822 r1822Den 2528 16 16 1 1 r1822G158 r1822G159
private theorem r1822S2560N32 : Budget r1822Packed 1822 r1822Den 2560 32 2 := @join r1822Packed 1822 r1822Den 2560 16 16 1 1 r1822G160 r1822G161
private theorem r1822S2592N32 : Budget r1822Packed 1822 r1822Den 2592 32 2 := @join r1822Packed 1822 r1822Den 2592 16 16 1 1 r1822G162 r1822G163
private theorem r1822S2624N32 : Budget r1822Packed 1822 r1822Den 2624 32 2 := @join r1822Packed 1822 r1822Den 2624 16 16 1 1 r1822G164 r1822G165
private theorem r1822S2656N32 : Budget r1822Packed 1822 r1822Den 2656 32 2 := @join r1822Packed 1822 r1822Den 2656 16 16 1 1 r1822G166 r1822G167
private theorem r1822S2688N20 : Budget r1822Packed 1822 r1822Den 2688 20 1 := @join r1822Packed 1822 r1822Den 2688 16 4 1 0 r1822G168 r1822G169
private theorem r1822S2304N64 : Budget r1822Packed 1822 r1822Den 2304 64 5 := @join r1822Packed 1822 r1822Den 2304 32 32 3 2 r1822S2304N32 r1822S2336N32
private theorem r1822S2368N64 : Budget r1822Packed 1822 r1822Den 2368 64 4 := @join r1822Packed 1822 r1822Den 2368 32 32 2 2 r1822S2368N32 r1822S2400N32
private theorem r1822S2432N64 : Budget r1822Packed 1822 r1822Den 2432 64 4 := @join r1822Packed 1822 r1822Den 2432 32 32 2 2 r1822S2432N32 r1822S2464N32
private theorem r1822S2496N64 : Budget r1822Packed 1822 r1822Den 2496 64 4 := @join r1822Packed 1822 r1822Den 2496 32 32 2 2 r1822S2496N32 r1822S2528N32
private theorem r1822S2560N64 : Budget r1822Packed 1822 r1822Den 2560 64 4 := @join r1822Packed 1822 r1822Den 2560 32 32 2 2 r1822S2560N32 r1822S2592N32
private theorem r1822S2624N64 : Budget r1822Packed 1822 r1822Den 2624 64 4 := @join r1822Packed 1822 r1822Den 2624 32 32 2 2 r1822S2624N32 r1822S2656N32
private theorem r1822S2304N128 : Budget r1822Packed 1822 r1822Den 2304 128 9 := @join r1822Packed 1822 r1822Den 2304 64 64 5 4 r1822S2304N64 r1822S2368N64
private theorem r1822S2432N128 : Budget r1822Packed 1822 r1822Den 2432 128 8 := @join r1822Packed 1822 r1822Den 2432 64 64 4 4 r1822S2432N64 r1822S2496N64
private theorem r1822S2560N128 : Budget r1822Packed 1822 r1822Den 2560 128 8 := @join r1822Packed 1822 r1822Den 2560 64 64 4 4 r1822S2560N64 r1822S2624N64
private theorem r1822S2304N256 : Budget r1822Packed 1822 r1822Den 2304 256 17 := @join r1822Packed 1822 r1822Den 2304 128 128 9 8 r1822S2304N128 r1822S2432N128
private theorem r1822S2560N148 : Budget r1822Packed 1822 r1822Den 2560 148 9 := @join r1822Packed 1822 r1822Den 2560 128 20 8 1 r1822S2560N128 r1822S2688N20
private theorem r1822S2304N404 : Budget r1822Packed 1822 r1822Den 2304 404 26 := @join r1822Packed 1822 r1822Den 2304 256 148 17 9 r1822S2304N256 r1822S2560N148
theorem r1822Part3 : Budget r1822Packed 1822 r1822Den 2304 404 26 := r1822S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
