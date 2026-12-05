import Round2uBatch1496Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1496G144 : Budget r1496Packed 1496 r1496Den 2304 16 1 := by decide +kernel
private theorem r1496G145 : Budget r1496Packed 1496 r1496Den 2320 16 1 := by decide +kernel
private theorem r1496G146 : Budget r1496Packed 1496 r1496Den 2336 16 1 := by decide +kernel
private theorem r1496G147 : Budget r1496Packed 1496 r1496Den 2352 16 1 := by decide +kernel
private theorem r1496G148 : Budget r1496Packed 1496 r1496Den 2368 16 1 := by decide +kernel
private theorem r1496G149 : Budget r1496Packed 1496 r1496Den 2384 16 1 := by decide +kernel
private theorem r1496G150 : Budget r1496Packed 1496 r1496Den 2400 16 1 := by decide +kernel
private theorem r1496G151 : Budget r1496Packed 1496 r1496Den 2416 16 1 := by decide +kernel
private theorem r1496G152 : Budget r1496Packed 1496 r1496Den 2432 16 1 := by decide +kernel
private theorem r1496G153 : Budget r1496Packed 1496 r1496Den 2448 16 1 := by decide +kernel
private theorem r1496G154 : Budget r1496Packed 1496 r1496Den 2464 16 1 := by decide +kernel
private theorem r1496G155 : Budget r1496Packed 1496 r1496Den 2480 16 1 := by decide +kernel
private theorem r1496G156 : Budget r1496Packed 1496 r1496Den 2496 16 1 := by decide +kernel
private theorem r1496G157 : Budget r1496Packed 1496 r1496Den 2512 16 1 := by decide +kernel
private theorem r1496G158 : Budget r1496Packed 1496 r1496Den 2528 16 1 := by decide +kernel
private theorem r1496G159 : Budget r1496Packed 1496 r1496Den 2544 16 1 := by decide +kernel
private theorem r1496G160 : Budget r1496Packed 1496 r1496Den 2560 16 1 := by decide +kernel
private theorem r1496G161 : Budget r1496Packed 1496 r1496Den 2576 16 1 := by decide +kernel
private theorem r1496G162 : Budget r1496Packed 1496 r1496Den 2592 16 1 := by decide +kernel
private theorem r1496G163 : Budget r1496Packed 1496 r1496Den 2608 16 1 := by decide +kernel
private theorem r1496G164 : Budget r1496Packed 1496 r1496Den 2624 16 1 := by decide +kernel
private theorem r1496G165 : Budget r1496Packed 1496 r1496Den 2640 16 1 := by decide +kernel
private theorem r1496G166 : Budget r1496Packed 1496 r1496Den 2656 16 1 := by decide +kernel
private theorem r1496G167 : Budget r1496Packed 1496 r1496Den 2672 16 1 := by decide +kernel
private theorem r1496G168 : Budget r1496Packed 1496 r1496Den 2688 16 1 := by decide +kernel
private theorem r1496G169 : Budget r1496Packed 1496 r1496Den 2704 4 0 := by decide +kernel
private theorem r1496S2304N32 : Budget r1496Packed 1496 r1496Den 2304 32 2 := @join r1496Packed 1496 r1496Den 2304 16 16 1 1 r1496G144 r1496G145
private theorem r1496S2336N32 : Budget r1496Packed 1496 r1496Den 2336 32 2 := @join r1496Packed 1496 r1496Den 2336 16 16 1 1 r1496G146 r1496G147
private theorem r1496S2368N32 : Budget r1496Packed 1496 r1496Den 2368 32 2 := @join r1496Packed 1496 r1496Den 2368 16 16 1 1 r1496G148 r1496G149
private theorem r1496S2400N32 : Budget r1496Packed 1496 r1496Den 2400 32 2 := @join r1496Packed 1496 r1496Den 2400 16 16 1 1 r1496G150 r1496G151
private theorem r1496S2432N32 : Budget r1496Packed 1496 r1496Den 2432 32 2 := @join r1496Packed 1496 r1496Den 2432 16 16 1 1 r1496G152 r1496G153
private theorem r1496S2464N32 : Budget r1496Packed 1496 r1496Den 2464 32 2 := @join r1496Packed 1496 r1496Den 2464 16 16 1 1 r1496G154 r1496G155
private theorem r1496S2496N32 : Budget r1496Packed 1496 r1496Den 2496 32 2 := @join r1496Packed 1496 r1496Den 2496 16 16 1 1 r1496G156 r1496G157
private theorem r1496S2528N32 : Budget r1496Packed 1496 r1496Den 2528 32 2 := @join r1496Packed 1496 r1496Den 2528 16 16 1 1 r1496G158 r1496G159
private theorem r1496S2560N32 : Budget r1496Packed 1496 r1496Den 2560 32 2 := @join r1496Packed 1496 r1496Den 2560 16 16 1 1 r1496G160 r1496G161
private theorem r1496S2592N32 : Budget r1496Packed 1496 r1496Den 2592 32 2 := @join r1496Packed 1496 r1496Den 2592 16 16 1 1 r1496G162 r1496G163
private theorem r1496S2624N32 : Budget r1496Packed 1496 r1496Den 2624 32 2 := @join r1496Packed 1496 r1496Den 2624 16 16 1 1 r1496G164 r1496G165
private theorem r1496S2656N32 : Budget r1496Packed 1496 r1496Den 2656 32 2 := @join r1496Packed 1496 r1496Den 2656 16 16 1 1 r1496G166 r1496G167
private theorem r1496S2688N20 : Budget r1496Packed 1496 r1496Den 2688 20 1 := @join r1496Packed 1496 r1496Den 2688 16 4 1 0 r1496G168 r1496G169
private theorem r1496S2304N64 : Budget r1496Packed 1496 r1496Den 2304 64 4 := @join r1496Packed 1496 r1496Den 2304 32 32 2 2 r1496S2304N32 r1496S2336N32
private theorem r1496S2368N64 : Budget r1496Packed 1496 r1496Den 2368 64 4 := @join r1496Packed 1496 r1496Den 2368 32 32 2 2 r1496S2368N32 r1496S2400N32
private theorem r1496S2432N64 : Budget r1496Packed 1496 r1496Den 2432 64 4 := @join r1496Packed 1496 r1496Den 2432 32 32 2 2 r1496S2432N32 r1496S2464N32
private theorem r1496S2496N64 : Budget r1496Packed 1496 r1496Den 2496 64 4 := @join r1496Packed 1496 r1496Den 2496 32 32 2 2 r1496S2496N32 r1496S2528N32
private theorem r1496S2560N64 : Budget r1496Packed 1496 r1496Den 2560 64 4 := @join r1496Packed 1496 r1496Den 2560 32 32 2 2 r1496S2560N32 r1496S2592N32
private theorem r1496S2624N64 : Budget r1496Packed 1496 r1496Den 2624 64 4 := @join r1496Packed 1496 r1496Den 2624 32 32 2 2 r1496S2624N32 r1496S2656N32
private theorem r1496S2304N128 : Budget r1496Packed 1496 r1496Den 2304 128 8 := @join r1496Packed 1496 r1496Den 2304 64 64 4 4 r1496S2304N64 r1496S2368N64
private theorem r1496S2432N128 : Budget r1496Packed 1496 r1496Den 2432 128 8 := @join r1496Packed 1496 r1496Den 2432 64 64 4 4 r1496S2432N64 r1496S2496N64
private theorem r1496S2560N128 : Budget r1496Packed 1496 r1496Den 2560 128 8 := @join r1496Packed 1496 r1496Den 2560 64 64 4 4 r1496S2560N64 r1496S2624N64
private theorem r1496S2304N256 : Budget r1496Packed 1496 r1496Den 2304 256 16 := @join r1496Packed 1496 r1496Den 2304 128 128 8 8 r1496S2304N128 r1496S2432N128
private theorem r1496S2560N148 : Budget r1496Packed 1496 r1496Den 2560 148 9 := @join r1496Packed 1496 r1496Den 2560 128 20 8 1 r1496S2560N128 r1496S2688N20
private theorem r1496S2304N404 : Budget r1496Packed 1496 r1496Den 2304 404 25 := @join r1496Packed 1496 r1496Den 2304 256 148 16 9 r1496S2304N256 r1496S2560N148
theorem r1496Part3 : Budget r1496Packed 1496 r1496Den 2304 404 25 := r1496S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
