import Round2uBatch2051Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2051G144 : Budget r2051Packed 2051 r2051Den 2304 16 1 := by decide +kernel
private theorem r2051G145 : Budget r2051Packed 2051 r2051Den 2320 16 1 := by decide +kernel
private theorem r2051G146 : Budget r2051Packed 2051 r2051Den 2336 16 1 := by decide +kernel
private theorem r2051G147 : Budget r2051Packed 2051 r2051Den 2352 16 1 := by decide +kernel
private theorem r2051G148 : Budget r2051Packed 2051 r2051Den 2368 16 1 := by decide +kernel
private theorem r2051G149 : Budget r2051Packed 2051 r2051Den 2384 16 1 := by decide +kernel
private theorem r2051G150 : Budget r2051Packed 2051 r2051Den 2400 16 1 := by decide +kernel
private theorem r2051G151 : Budget r2051Packed 2051 r2051Den 2416 16 1 := by decide +kernel
private theorem r2051G152 : Budget r2051Packed 2051 r2051Den 2432 16 1 := by decide +kernel
private theorem r2051G153 : Budget r2051Packed 2051 r2051Den 2448 16 1 := by decide +kernel
private theorem r2051G154 : Budget r2051Packed 2051 r2051Den 2464 16 1 := by decide +kernel
private theorem r2051G155 : Budget r2051Packed 2051 r2051Den 2480 16 1 := by decide +kernel
private theorem r2051G156 : Budget r2051Packed 2051 r2051Den 2496 16 1 := by decide +kernel
private theorem r2051G157 : Budget r2051Packed 2051 r2051Den 2512 16 1 := by decide +kernel
private theorem r2051G158 : Budget r2051Packed 2051 r2051Den 2528 16 1 := by decide +kernel
private theorem r2051G159 : Budget r2051Packed 2051 r2051Den 2544 16 1 := by decide +kernel
private theorem r2051G160 : Budget r2051Packed 2051 r2051Den 2560 16 1 := by decide +kernel
private theorem r2051G161 : Budget r2051Packed 2051 r2051Den 2576 16 1 := by decide +kernel
private theorem r2051G162 : Budget r2051Packed 2051 r2051Den 2592 16 1 := by decide +kernel
private theorem r2051G163 : Budget r2051Packed 2051 r2051Den 2608 16 1 := by decide +kernel
private theorem r2051G164 : Budget r2051Packed 2051 r2051Den 2624 16 1 := by decide +kernel
private theorem r2051G165 : Budget r2051Packed 2051 r2051Den 2640 16 1 := by decide +kernel
private theorem r2051G166 : Budget r2051Packed 2051 r2051Den 2656 16 1 := by decide +kernel
private theorem r2051G167 : Budget r2051Packed 2051 r2051Den 2672 16 1 := by decide +kernel
private theorem r2051G168 : Budget r2051Packed 2051 r2051Den 2688 16 1 := by decide +kernel
private theorem r2051G169 : Budget r2051Packed 2051 r2051Den 2704 4 0 := by decide +kernel
private theorem r2051S2304N32 : Budget r2051Packed 2051 r2051Den 2304 32 2 := @join r2051Packed 2051 r2051Den 2304 16 16 1 1 r2051G144 r2051G145
private theorem r2051S2336N32 : Budget r2051Packed 2051 r2051Den 2336 32 2 := @join r2051Packed 2051 r2051Den 2336 16 16 1 1 r2051G146 r2051G147
private theorem r2051S2368N32 : Budget r2051Packed 2051 r2051Den 2368 32 2 := @join r2051Packed 2051 r2051Den 2368 16 16 1 1 r2051G148 r2051G149
private theorem r2051S2400N32 : Budget r2051Packed 2051 r2051Den 2400 32 2 := @join r2051Packed 2051 r2051Den 2400 16 16 1 1 r2051G150 r2051G151
private theorem r2051S2432N32 : Budget r2051Packed 2051 r2051Den 2432 32 2 := @join r2051Packed 2051 r2051Den 2432 16 16 1 1 r2051G152 r2051G153
private theorem r2051S2464N32 : Budget r2051Packed 2051 r2051Den 2464 32 2 := @join r2051Packed 2051 r2051Den 2464 16 16 1 1 r2051G154 r2051G155
private theorem r2051S2496N32 : Budget r2051Packed 2051 r2051Den 2496 32 2 := @join r2051Packed 2051 r2051Den 2496 16 16 1 1 r2051G156 r2051G157
private theorem r2051S2528N32 : Budget r2051Packed 2051 r2051Den 2528 32 2 := @join r2051Packed 2051 r2051Den 2528 16 16 1 1 r2051G158 r2051G159
private theorem r2051S2560N32 : Budget r2051Packed 2051 r2051Den 2560 32 2 := @join r2051Packed 2051 r2051Den 2560 16 16 1 1 r2051G160 r2051G161
private theorem r2051S2592N32 : Budget r2051Packed 2051 r2051Den 2592 32 2 := @join r2051Packed 2051 r2051Den 2592 16 16 1 1 r2051G162 r2051G163
private theorem r2051S2624N32 : Budget r2051Packed 2051 r2051Den 2624 32 2 := @join r2051Packed 2051 r2051Den 2624 16 16 1 1 r2051G164 r2051G165
private theorem r2051S2656N32 : Budget r2051Packed 2051 r2051Den 2656 32 2 := @join r2051Packed 2051 r2051Den 2656 16 16 1 1 r2051G166 r2051G167
private theorem r2051S2688N20 : Budget r2051Packed 2051 r2051Den 2688 20 1 := @join r2051Packed 2051 r2051Den 2688 16 4 1 0 r2051G168 r2051G169
private theorem r2051S2304N64 : Budget r2051Packed 2051 r2051Den 2304 64 4 := @join r2051Packed 2051 r2051Den 2304 32 32 2 2 r2051S2304N32 r2051S2336N32
private theorem r2051S2368N64 : Budget r2051Packed 2051 r2051Den 2368 64 4 := @join r2051Packed 2051 r2051Den 2368 32 32 2 2 r2051S2368N32 r2051S2400N32
private theorem r2051S2432N64 : Budget r2051Packed 2051 r2051Den 2432 64 4 := @join r2051Packed 2051 r2051Den 2432 32 32 2 2 r2051S2432N32 r2051S2464N32
private theorem r2051S2496N64 : Budget r2051Packed 2051 r2051Den 2496 64 4 := @join r2051Packed 2051 r2051Den 2496 32 32 2 2 r2051S2496N32 r2051S2528N32
private theorem r2051S2560N64 : Budget r2051Packed 2051 r2051Den 2560 64 4 := @join r2051Packed 2051 r2051Den 2560 32 32 2 2 r2051S2560N32 r2051S2592N32
private theorem r2051S2624N64 : Budget r2051Packed 2051 r2051Den 2624 64 4 := @join r2051Packed 2051 r2051Den 2624 32 32 2 2 r2051S2624N32 r2051S2656N32
private theorem r2051S2304N128 : Budget r2051Packed 2051 r2051Den 2304 128 8 := @join r2051Packed 2051 r2051Den 2304 64 64 4 4 r2051S2304N64 r2051S2368N64
private theorem r2051S2432N128 : Budget r2051Packed 2051 r2051Den 2432 128 8 := @join r2051Packed 2051 r2051Den 2432 64 64 4 4 r2051S2432N64 r2051S2496N64
private theorem r2051S2560N128 : Budget r2051Packed 2051 r2051Den 2560 128 8 := @join r2051Packed 2051 r2051Den 2560 64 64 4 4 r2051S2560N64 r2051S2624N64
private theorem r2051S2304N256 : Budget r2051Packed 2051 r2051Den 2304 256 16 := @join r2051Packed 2051 r2051Den 2304 128 128 8 8 r2051S2304N128 r2051S2432N128
private theorem r2051S2560N148 : Budget r2051Packed 2051 r2051Den 2560 148 9 := @join r2051Packed 2051 r2051Den 2560 128 20 8 1 r2051S2560N128 r2051S2688N20
private theorem r2051S2304N404 : Budget r2051Packed 2051 r2051Den 2304 404 25 := @join r2051Packed 2051 r2051Den 2304 256 148 16 9 r2051S2304N256 r2051S2560N148
theorem r2051Part3 : Budget r2051Packed 2051 r2051Den 2304 404 25 := r2051S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
