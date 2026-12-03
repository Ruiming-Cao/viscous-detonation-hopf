import Round2uBatch0114Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0114G144 : Budget r0114Packed 114 r0114Den 2304 16 1 := by decide +kernel
private theorem r0114G145 : Budget r0114Packed 114 r0114Den 2320 16 1 := by decide +kernel
private theorem r0114G146 : Budget r0114Packed 114 r0114Den 2336 16 1 := by decide +kernel
private theorem r0114G147 : Budget r0114Packed 114 r0114Den 2352 16 1 := by decide +kernel
private theorem r0114G148 : Budget r0114Packed 114 r0114Den 2368 16 1 := by decide +kernel
private theorem r0114G149 : Budget r0114Packed 114 r0114Den 2384 16 1 := by decide +kernel
private theorem r0114G150 : Budget r0114Packed 114 r0114Den 2400 16 1 := by decide +kernel
private theorem r0114G151 : Budget r0114Packed 114 r0114Den 2416 16 1 := by decide +kernel
private theorem r0114G152 : Budget r0114Packed 114 r0114Den 2432 16 1 := by decide +kernel
private theorem r0114G153 : Budget r0114Packed 114 r0114Den 2448 16 1 := by decide +kernel
private theorem r0114G154 : Budget r0114Packed 114 r0114Den 2464 16 1 := by decide +kernel
private theorem r0114G155 : Budget r0114Packed 114 r0114Den 2480 16 1 := by decide +kernel
private theorem r0114G156 : Budget r0114Packed 114 r0114Den 2496 16 1 := by decide +kernel
private theorem r0114G157 : Budget r0114Packed 114 r0114Den 2512 16 1 := by decide +kernel
private theorem r0114G158 : Budget r0114Packed 114 r0114Den 2528 16 1 := by decide +kernel
private theorem r0114G159 : Budget r0114Packed 114 r0114Den 2544 16 1 := by decide +kernel
private theorem r0114G160 : Budget r0114Packed 114 r0114Den 2560 16 1 := by decide +kernel
private theorem r0114G161 : Budget r0114Packed 114 r0114Den 2576 16 1 := by decide +kernel
private theorem r0114G162 : Budget r0114Packed 114 r0114Den 2592 16 1 := by decide +kernel
private theorem r0114G163 : Budget r0114Packed 114 r0114Den 2608 16 1 := by decide +kernel
private theorem r0114G164 : Budget r0114Packed 114 r0114Den 2624 16 1 := by decide +kernel
private theorem r0114G165 : Budget r0114Packed 114 r0114Den 2640 16 1 := by decide +kernel
private theorem r0114G166 : Budget r0114Packed 114 r0114Den 2656 16 1 := by decide +kernel
private theorem r0114G167 : Budget r0114Packed 114 r0114Den 2672 16 1 := by decide +kernel
private theorem r0114G168 : Budget r0114Packed 114 r0114Den 2688 16 1 := by decide +kernel
private theorem r0114G169 : Budget r0114Packed 114 r0114Den 2704 4 0 := by decide +kernel
private theorem r0114S2304N32 : Budget r0114Packed 114 r0114Den 2304 32 2 := @join r0114Packed 114 r0114Den 2304 16 16 1 1 r0114G144 r0114G145
private theorem r0114S2336N32 : Budget r0114Packed 114 r0114Den 2336 32 2 := @join r0114Packed 114 r0114Den 2336 16 16 1 1 r0114G146 r0114G147
private theorem r0114S2368N32 : Budget r0114Packed 114 r0114Den 2368 32 2 := @join r0114Packed 114 r0114Den 2368 16 16 1 1 r0114G148 r0114G149
private theorem r0114S2400N32 : Budget r0114Packed 114 r0114Den 2400 32 2 := @join r0114Packed 114 r0114Den 2400 16 16 1 1 r0114G150 r0114G151
private theorem r0114S2432N32 : Budget r0114Packed 114 r0114Den 2432 32 2 := @join r0114Packed 114 r0114Den 2432 16 16 1 1 r0114G152 r0114G153
private theorem r0114S2464N32 : Budget r0114Packed 114 r0114Den 2464 32 2 := @join r0114Packed 114 r0114Den 2464 16 16 1 1 r0114G154 r0114G155
private theorem r0114S2496N32 : Budget r0114Packed 114 r0114Den 2496 32 2 := @join r0114Packed 114 r0114Den 2496 16 16 1 1 r0114G156 r0114G157
private theorem r0114S2528N32 : Budget r0114Packed 114 r0114Den 2528 32 2 := @join r0114Packed 114 r0114Den 2528 16 16 1 1 r0114G158 r0114G159
private theorem r0114S2560N32 : Budget r0114Packed 114 r0114Den 2560 32 2 := @join r0114Packed 114 r0114Den 2560 16 16 1 1 r0114G160 r0114G161
private theorem r0114S2592N32 : Budget r0114Packed 114 r0114Den 2592 32 2 := @join r0114Packed 114 r0114Den 2592 16 16 1 1 r0114G162 r0114G163
private theorem r0114S2624N32 : Budget r0114Packed 114 r0114Den 2624 32 2 := @join r0114Packed 114 r0114Den 2624 16 16 1 1 r0114G164 r0114G165
private theorem r0114S2656N32 : Budget r0114Packed 114 r0114Den 2656 32 2 := @join r0114Packed 114 r0114Den 2656 16 16 1 1 r0114G166 r0114G167
private theorem r0114S2688N20 : Budget r0114Packed 114 r0114Den 2688 20 1 := @join r0114Packed 114 r0114Den 2688 16 4 1 0 r0114G168 r0114G169
private theorem r0114S2304N64 : Budget r0114Packed 114 r0114Den 2304 64 4 := @join r0114Packed 114 r0114Den 2304 32 32 2 2 r0114S2304N32 r0114S2336N32
private theorem r0114S2368N64 : Budget r0114Packed 114 r0114Den 2368 64 4 := @join r0114Packed 114 r0114Den 2368 32 32 2 2 r0114S2368N32 r0114S2400N32
private theorem r0114S2432N64 : Budget r0114Packed 114 r0114Den 2432 64 4 := @join r0114Packed 114 r0114Den 2432 32 32 2 2 r0114S2432N32 r0114S2464N32
private theorem r0114S2496N64 : Budget r0114Packed 114 r0114Den 2496 64 4 := @join r0114Packed 114 r0114Den 2496 32 32 2 2 r0114S2496N32 r0114S2528N32
private theorem r0114S2560N64 : Budget r0114Packed 114 r0114Den 2560 64 4 := @join r0114Packed 114 r0114Den 2560 32 32 2 2 r0114S2560N32 r0114S2592N32
private theorem r0114S2624N64 : Budget r0114Packed 114 r0114Den 2624 64 4 := @join r0114Packed 114 r0114Den 2624 32 32 2 2 r0114S2624N32 r0114S2656N32
private theorem r0114S2304N128 : Budget r0114Packed 114 r0114Den 2304 128 8 := @join r0114Packed 114 r0114Den 2304 64 64 4 4 r0114S2304N64 r0114S2368N64
private theorem r0114S2432N128 : Budget r0114Packed 114 r0114Den 2432 128 8 := @join r0114Packed 114 r0114Den 2432 64 64 4 4 r0114S2432N64 r0114S2496N64
private theorem r0114S2560N128 : Budget r0114Packed 114 r0114Den 2560 128 8 := @join r0114Packed 114 r0114Den 2560 64 64 4 4 r0114S2560N64 r0114S2624N64
private theorem r0114S2304N256 : Budget r0114Packed 114 r0114Den 2304 256 16 := @join r0114Packed 114 r0114Den 2304 128 128 8 8 r0114S2304N128 r0114S2432N128
private theorem r0114S2560N148 : Budget r0114Packed 114 r0114Den 2560 148 9 := @join r0114Packed 114 r0114Den 2560 128 20 8 1 r0114S2560N128 r0114S2688N20
private theorem r0114S2304N404 : Budget r0114Packed 114 r0114Den 2304 404 25 := @join r0114Packed 114 r0114Den 2304 256 148 16 9 r0114S2304N256 r0114S2560N148
theorem r0114Part3 : Budget r0114Packed 114 r0114Den 2304 404 25 := r0114S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
