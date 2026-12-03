import Round2uBatch0496Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0496G144 : Budget r0496Packed 496 r0496Den 2304 16 1 := by decide +kernel
private theorem r0496G145 : Budget r0496Packed 496 r0496Den 2320 16 1 := by decide +kernel
private theorem r0496G146 : Budget r0496Packed 496 r0496Den 2336 16 1 := by decide +kernel
private theorem r0496G147 : Budget r0496Packed 496 r0496Den 2352 16 1 := by decide +kernel
private theorem r0496G148 : Budget r0496Packed 496 r0496Den 2368 16 1 := by decide +kernel
private theorem r0496G149 : Budget r0496Packed 496 r0496Den 2384 16 1 := by decide +kernel
private theorem r0496G150 : Budget r0496Packed 496 r0496Den 2400 16 1 := by decide +kernel
private theorem r0496G151 : Budget r0496Packed 496 r0496Den 2416 16 1 := by decide +kernel
private theorem r0496G152 : Budget r0496Packed 496 r0496Den 2432 16 1 := by decide +kernel
private theorem r0496G153 : Budget r0496Packed 496 r0496Den 2448 16 1 := by decide +kernel
private theorem r0496G154 : Budget r0496Packed 496 r0496Den 2464 16 1 := by decide +kernel
private theorem r0496G155 : Budget r0496Packed 496 r0496Den 2480 16 1 := by decide +kernel
private theorem r0496G156 : Budget r0496Packed 496 r0496Den 2496 16 1 := by decide +kernel
private theorem r0496G157 : Budget r0496Packed 496 r0496Den 2512 16 1 := by decide +kernel
private theorem r0496G158 : Budget r0496Packed 496 r0496Den 2528 16 1 := by decide +kernel
private theorem r0496G159 : Budget r0496Packed 496 r0496Den 2544 16 1 := by decide +kernel
private theorem r0496G160 : Budget r0496Packed 496 r0496Den 2560 16 1 := by decide +kernel
private theorem r0496G161 : Budget r0496Packed 496 r0496Den 2576 16 1 := by decide +kernel
private theorem r0496G162 : Budget r0496Packed 496 r0496Den 2592 16 1 := by decide +kernel
private theorem r0496G163 : Budget r0496Packed 496 r0496Den 2608 16 1 := by decide +kernel
private theorem r0496G164 : Budget r0496Packed 496 r0496Den 2624 16 1 := by decide +kernel
private theorem r0496G165 : Budget r0496Packed 496 r0496Den 2640 16 1 := by decide +kernel
private theorem r0496G166 : Budget r0496Packed 496 r0496Den 2656 16 1 := by decide +kernel
private theorem r0496G167 : Budget r0496Packed 496 r0496Den 2672 16 1 := by decide +kernel
private theorem r0496G168 : Budget r0496Packed 496 r0496Den 2688 16 1 := by decide +kernel
private theorem r0496G169 : Budget r0496Packed 496 r0496Den 2704 4 0 := by decide +kernel
private theorem r0496S2304N32 : Budget r0496Packed 496 r0496Den 2304 32 2 := @join r0496Packed 496 r0496Den 2304 16 16 1 1 r0496G144 r0496G145
private theorem r0496S2336N32 : Budget r0496Packed 496 r0496Den 2336 32 2 := @join r0496Packed 496 r0496Den 2336 16 16 1 1 r0496G146 r0496G147
private theorem r0496S2368N32 : Budget r0496Packed 496 r0496Den 2368 32 2 := @join r0496Packed 496 r0496Den 2368 16 16 1 1 r0496G148 r0496G149
private theorem r0496S2400N32 : Budget r0496Packed 496 r0496Den 2400 32 2 := @join r0496Packed 496 r0496Den 2400 16 16 1 1 r0496G150 r0496G151
private theorem r0496S2432N32 : Budget r0496Packed 496 r0496Den 2432 32 2 := @join r0496Packed 496 r0496Den 2432 16 16 1 1 r0496G152 r0496G153
private theorem r0496S2464N32 : Budget r0496Packed 496 r0496Den 2464 32 2 := @join r0496Packed 496 r0496Den 2464 16 16 1 1 r0496G154 r0496G155
private theorem r0496S2496N32 : Budget r0496Packed 496 r0496Den 2496 32 2 := @join r0496Packed 496 r0496Den 2496 16 16 1 1 r0496G156 r0496G157
private theorem r0496S2528N32 : Budget r0496Packed 496 r0496Den 2528 32 2 := @join r0496Packed 496 r0496Den 2528 16 16 1 1 r0496G158 r0496G159
private theorem r0496S2560N32 : Budget r0496Packed 496 r0496Den 2560 32 2 := @join r0496Packed 496 r0496Den 2560 16 16 1 1 r0496G160 r0496G161
private theorem r0496S2592N32 : Budget r0496Packed 496 r0496Den 2592 32 2 := @join r0496Packed 496 r0496Den 2592 16 16 1 1 r0496G162 r0496G163
private theorem r0496S2624N32 : Budget r0496Packed 496 r0496Den 2624 32 2 := @join r0496Packed 496 r0496Den 2624 16 16 1 1 r0496G164 r0496G165
private theorem r0496S2656N32 : Budget r0496Packed 496 r0496Den 2656 32 2 := @join r0496Packed 496 r0496Den 2656 16 16 1 1 r0496G166 r0496G167
private theorem r0496S2688N20 : Budget r0496Packed 496 r0496Den 2688 20 1 := @join r0496Packed 496 r0496Den 2688 16 4 1 0 r0496G168 r0496G169
private theorem r0496S2304N64 : Budget r0496Packed 496 r0496Den 2304 64 4 := @join r0496Packed 496 r0496Den 2304 32 32 2 2 r0496S2304N32 r0496S2336N32
private theorem r0496S2368N64 : Budget r0496Packed 496 r0496Den 2368 64 4 := @join r0496Packed 496 r0496Den 2368 32 32 2 2 r0496S2368N32 r0496S2400N32
private theorem r0496S2432N64 : Budget r0496Packed 496 r0496Den 2432 64 4 := @join r0496Packed 496 r0496Den 2432 32 32 2 2 r0496S2432N32 r0496S2464N32
private theorem r0496S2496N64 : Budget r0496Packed 496 r0496Den 2496 64 4 := @join r0496Packed 496 r0496Den 2496 32 32 2 2 r0496S2496N32 r0496S2528N32
private theorem r0496S2560N64 : Budget r0496Packed 496 r0496Den 2560 64 4 := @join r0496Packed 496 r0496Den 2560 32 32 2 2 r0496S2560N32 r0496S2592N32
private theorem r0496S2624N64 : Budget r0496Packed 496 r0496Den 2624 64 4 := @join r0496Packed 496 r0496Den 2624 32 32 2 2 r0496S2624N32 r0496S2656N32
private theorem r0496S2304N128 : Budget r0496Packed 496 r0496Den 2304 128 8 := @join r0496Packed 496 r0496Den 2304 64 64 4 4 r0496S2304N64 r0496S2368N64
private theorem r0496S2432N128 : Budget r0496Packed 496 r0496Den 2432 128 8 := @join r0496Packed 496 r0496Den 2432 64 64 4 4 r0496S2432N64 r0496S2496N64
private theorem r0496S2560N128 : Budget r0496Packed 496 r0496Den 2560 128 8 := @join r0496Packed 496 r0496Den 2560 64 64 4 4 r0496S2560N64 r0496S2624N64
private theorem r0496S2304N256 : Budget r0496Packed 496 r0496Den 2304 256 16 := @join r0496Packed 496 r0496Den 2304 128 128 8 8 r0496S2304N128 r0496S2432N128
private theorem r0496S2560N148 : Budget r0496Packed 496 r0496Den 2560 148 9 := @join r0496Packed 496 r0496Den 2560 128 20 8 1 r0496S2560N128 r0496S2688N20
private theorem r0496S2304N404 : Budget r0496Packed 496 r0496Den 2304 404 25 := @join r0496Packed 496 r0496Den 2304 256 148 16 9 r0496S2304N256 r0496S2560N148
theorem r0496Part3 : Budget r0496Packed 496 r0496Den 2304 404 25 := r0496S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
