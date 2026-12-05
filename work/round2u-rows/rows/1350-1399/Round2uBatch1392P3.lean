import Round2uBatch1392Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1392G144 : Budget r1392Packed 1392 r1392Den 2304 16 1 := by decide +kernel
private theorem r1392G145 : Budget r1392Packed 1392 r1392Den 2320 16 1 := by decide +kernel
private theorem r1392G146 : Budget r1392Packed 1392 r1392Den 2336 16 1 := by decide +kernel
private theorem r1392G147 : Budget r1392Packed 1392 r1392Den 2352 16 1 := by decide +kernel
private theorem r1392G148 : Budget r1392Packed 1392 r1392Den 2368 16 1 := by decide +kernel
private theorem r1392G149 : Budget r1392Packed 1392 r1392Den 2384 16 1 := by decide +kernel
private theorem r1392G150 : Budget r1392Packed 1392 r1392Den 2400 16 1 := by decide +kernel
private theorem r1392G151 : Budget r1392Packed 1392 r1392Den 2416 16 1 := by decide +kernel
private theorem r1392G152 : Budget r1392Packed 1392 r1392Den 2432 16 1 := by decide +kernel
private theorem r1392G153 : Budget r1392Packed 1392 r1392Den 2448 16 1 := by decide +kernel
private theorem r1392G154 : Budget r1392Packed 1392 r1392Den 2464 16 1 := by decide +kernel
private theorem r1392G155 : Budget r1392Packed 1392 r1392Den 2480 16 1 := by decide +kernel
private theorem r1392G156 : Budget r1392Packed 1392 r1392Den 2496 16 1 := by decide +kernel
private theorem r1392G157 : Budget r1392Packed 1392 r1392Den 2512 16 1 := by decide +kernel
private theorem r1392G158 : Budget r1392Packed 1392 r1392Den 2528 16 1 := by decide +kernel
private theorem r1392G159 : Budget r1392Packed 1392 r1392Den 2544 16 1 := by decide +kernel
private theorem r1392G160 : Budget r1392Packed 1392 r1392Den 2560 16 1 := by decide +kernel
private theorem r1392G161 : Budget r1392Packed 1392 r1392Den 2576 16 1 := by decide +kernel
private theorem r1392G162 : Budget r1392Packed 1392 r1392Den 2592 16 1 := by decide +kernel
private theorem r1392G163 : Budget r1392Packed 1392 r1392Den 2608 16 1 := by decide +kernel
private theorem r1392G164 : Budget r1392Packed 1392 r1392Den 2624 16 1 := by decide +kernel
private theorem r1392G165 : Budget r1392Packed 1392 r1392Den 2640 16 1 := by decide +kernel
private theorem r1392G166 : Budget r1392Packed 1392 r1392Den 2656 16 1 := by decide +kernel
private theorem r1392G167 : Budget r1392Packed 1392 r1392Den 2672 16 1 := by decide +kernel
private theorem r1392G168 : Budget r1392Packed 1392 r1392Den 2688 16 1 := by decide +kernel
private theorem r1392G169 : Budget r1392Packed 1392 r1392Den 2704 4 0 := by decide +kernel
private theorem r1392S2304N32 : Budget r1392Packed 1392 r1392Den 2304 32 2 := @join r1392Packed 1392 r1392Den 2304 16 16 1 1 r1392G144 r1392G145
private theorem r1392S2336N32 : Budget r1392Packed 1392 r1392Den 2336 32 2 := @join r1392Packed 1392 r1392Den 2336 16 16 1 1 r1392G146 r1392G147
private theorem r1392S2368N32 : Budget r1392Packed 1392 r1392Den 2368 32 2 := @join r1392Packed 1392 r1392Den 2368 16 16 1 1 r1392G148 r1392G149
private theorem r1392S2400N32 : Budget r1392Packed 1392 r1392Den 2400 32 2 := @join r1392Packed 1392 r1392Den 2400 16 16 1 1 r1392G150 r1392G151
private theorem r1392S2432N32 : Budget r1392Packed 1392 r1392Den 2432 32 2 := @join r1392Packed 1392 r1392Den 2432 16 16 1 1 r1392G152 r1392G153
private theorem r1392S2464N32 : Budget r1392Packed 1392 r1392Den 2464 32 2 := @join r1392Packed 1392 r1392Den 2464 16 16 1 1 r1392G154 r1392G155
private theorem r1392S2496N32 : Budget r1392Packed 1392 r1392Den 2496 32 2 := @join r1392Packed 1392 r1392Den 2496 16 16 1 1 r1392G156 r1392G157
private theorem r1392S2528N32 : Budget r1392Packed 1392 r1392Den 2528 32 2 := @join r1392Packed 1392 r1392Den 2528 16 16 1 1 r1392G158 r1392G159
private theorem r1392S2560N32 : Budget r1392Packed 1392 r1392Den 2560 32 2 := @join r1392Packed 1392 r1392Den 2560 16 16 1 1 r1392G160 r1392G161
private theorem r1392S2592N32 : Budget r1392Packed 1392 r1392Den 2592 32 2 := @join r1392Packed 1392 r1392Den 2592 16 16 1 1 r1392G162 r1392G163
private theorem r1392S2624N32 : Budget r1392Packed 1392 r1392Den 2624 32 2 := @join r1392Packed 1392 r1392Den 2624 16 16 1 1 r1392G164 r1392G165
private theorem r1392S2656N32 : Budget r1392Packed 1392 r1392Den 2656 32 2 := @join r1392Packed 1392 r1392Den 2656 16 16 1 1 r1392G166 r1392G167
private theorem r1392S2688N20 : Budget r1392Packed 1392 r1392Den 2688 20 1 := @join r1392Packed 1392 r1392Den 2688 16 4 1 0 r1392G168 r1392G169
private theorem r1392S2304N64 : Budget r1392Packed 1392 r1392Den 2304 64 4 := @join r1392Packed 1392 r1392Den 2304 32 32 2 2 r1392S2304N32 r1392S2336N32
private theorem r1392S2368N64 : Budget r1392Packed 1392 r1392Den 2368 64 4 := @join r1392Packed 1392 r1392Den 2368 32 32 2 2 r1392S2368N32 r1392S2400N32
private theorem r1392S2432N64 : Budget r1392Packed 1392 r1392Den 2432 64 4 := @join r1392Packed 1392 r1392Den 2432 32 32 2 2 r1392S2432N32 r1392S2464N32
private theorem r1392S2496N64 : Budget r1392Packed 1392 r1392Den 2496 64 4 := @join r1392Packed 1392 r1392Den 2496 32 32 2 2 r1392S2496N32 r1392S2528N32
private theorem r1392S2560N64 : Budget r1392Packed 1392 r1392Den 2560 64 4 := @join r1392Packed 1392 r1392Den 2560 32 32 2 2 r1392S2560N32 r1392S2592N32
private theorem r1392S2624N64 : Budget r1392Packed 1392 r1392Den 2624 64 4 := @join r1392Packed 1392 r1392Den 2624 32 32 2 2 r1392S2624N32 r1392S2656N32
private theorem r1392S2304N128 : Budget r1392Packed 1392 r1392Den 2304 128 8 := @join r1392Packed 1392 r1392Den 2304 64 64 4 4 r1392S2304N64 r1392S2368N64
private theorem r1392S2432N128 : Budget r1392Packed 1392 r1392Den 2432 128 8 := @join r1392Packed 1392 r1392Den 2432 64 64 4 4 r1392S2432N64 r1392S2496N64
private theorem r1392S2560N128 : Budget r1392Packed 1392 r1392Den 2560 128 8 := @join r1392Packed 1392 r1392Den 2560 64 64 4 4 r1392S2560N64 r1392S2624N64
private theorem r1392S2304N256 : Budget r1392Packed 1392 r1392Den 2304 256 16 := @join r1392Packed 1392 r1392Den 2304 128 128 8 8 r1392S2304N128 r1392S2432N128
private theorem r1392S2560N148 : Budget r1392Packed 1392 r1392Den 2560 148 9 := @join r1392Packed 1392 r1392Den 2560 128 20 8 1 r1392S2560N128 r1392S2688N20
private theorem r1392S2304N404 : Budget r1392Packed 1392 r1392Den 2304 404 25 := @join r1392Packed 1392 r1392Den 2304 256 148 16 9 r1392S2304N256 r1392S2560N148
theorem r1392Part3 : Budget r1392Packed 1392 r1392Den 2304 404 25 := r1392S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
