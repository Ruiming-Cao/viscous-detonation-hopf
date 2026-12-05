import Round2uBatch1482Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1482G144 : Budget r1482Packed 1482 r1482Den 2304 16 1 := by decide +kernel
private theorem r1482G145 : Budget r1482Packed 1482 r1482Den 2320 16 1 := by decide +kernel
private theorem r1482G146 : Budget r1482Packed 1482 r1482Den 2336 16 1 := by decide +kernel
private theorem r1482G147 : Budget r1482Packed 1482 r1482Den 2352 16 1 := by decide +kernel
private theorem r1482G148 : Budget r1482Packed 1482 r1482Den 2368 16 1 := by decide +kernel
private theorem r1482G149 : Budget r1482Packed 1482 r1482Den 2384 16 1 := by decide +kernel
private theorem r1482G150 : Budget r1482Packed 1482 r1482Den 2400 16 1 := by decide +kernel
private theorem r1482G151 : Budget r1482Packed 1482 r1482Den 2416 16 1 := by decide +kernel
private theorem r1482G152 : Budget r1482Packed 1482 r1482Den 2432 16 1 := by decide +kernel
private theorem r1482G153 : Budget r1482Packed 1482 r1482Den 2448 16 1 := by decide +kernel
private theorem r1482G154 : Budget r1482Packed 1482 r1482Den 2464 16 1 := by decide +kernel
private theorem r1482G155 : Budget r1482Packed 1482 r1482Den 2480 16 1 := by decide +kernel
private theorem r1482G156 : Budget r1482Packed 1482 r1482Den 2496 16 1 := by decide +kernel
private theorem r1482G157 : Budget r1482Packed 1482 r1482Den 2512 16 1 := by decide +kernel
private theorem r1482G158 : Budget r1482Packed 1482 r1482Den 2528 16 1 := by decide +kernel
private theorem r1482G159 : Budget r1482Packed 1482 r1482Den 2544 16 1 := by decide +kernel
private theorem r1482G160 : Budget r1482Packed 1482 r1482Den 2560 16 1 := by decide +kernel
private theorem r1482G161 : Budget r1482Packed 1482 r1482Den 2576 16 1 := by decide +kernel
private theorem r1482G162 : Budget r1482Packed 1482 r1482Den 2592 16 1 := by decide +kernel
private theorem r1482G163 : Budget r1482Packed 1482 r1482Den 2608 16 1 := by decide +kernel
private theorem r1482G164 : Budget r1482Packed 1482 r1482Den 2624 16 1 := by decide +kernel
private theorem r1482G165 : Budget r1482Packed 1482 r1482Den 2640 16 1 := by decide +kernel
private theorem r1482G166 : Budget r1482Packed 1482 r1482Den 2656 16 1 := by decide +kernel
private theorem r1482G167 : Budget r1482Packed 1482 r1482Den 2672 16 1 := by decide +kernel
private theorem r1482G168 : Budget r1482Packed 1482 r1482Den 2688 16 1 := by decide +kernel
private theorem r1482G169 : Budget r1482Packed 1482 r1482Den 2704 4 0 := by decide +kernel
private theorem r1482S2304N32 : Budget r1482Packed 1482 r1482Den 2304 32 2 := @join r1482Packed 1482 r1482Den 2304 16 16 1 1 r1482G144 r1482G145
private theorem r1482S2336N32 : Budget r1482Packed 1482 r1482Den 2336 32 2 := @join r1482Packed 1482 r1482Den 2336 16 16 1 1 r1482G146 r1482G147
private theorem r1482S2368N32 : Budget r1482Packed 1482 r1482Den 2368 32 2 := @join r1482Packed 1482 r1482Den 2368 16 16 1 1 r1482G148 r1482G149
private theorem r1482S2400N32 : Budget r1482Packed 1482 r1482Den 2400 32 2 := @join r1482Packed 1482 r1482Den 2400 16 16 1 1 r1482G150 r1482G151
private theorem r1482S2432N32 : Budget r1482Packed 1482 r1482Den 2432 32 2 := @join r1482Packed 1482 r1482Den 2432 16 16 1 1 r1482G152 r1482G153
private theorem r1482S2464N32 : Budget r1482Packed 1482 r1482Den 2464 32 2 := @join r1482Packed 1482 r1482Den 2464 16 16 1 1 r1482G154 r1482G155
private theorem r1482S2496N32 : Budget r1482Packed 1482 r1482Den 2496 32 2 := @join r1482Packed 1482 r1482Den 2496 16 16 1 1 r1482G156 r1482G157
private theorem r1482S2528N32 : Budget r1482Packed 1482 r1482Den 2528 32 2 := @join r1482Packed 1482 r1482Den 2528 16 16 1 1 r1482G158 r1482G159
private theorem r1482S2560N32 : Budget r1482Packed 1482 r1482Den 2560 32 2 := @join r1482Packed 1482 r1482Den 2560 16 16 1 1 r1482G160 r1482G161
private theorem r1482S2592N32 : Budget r1482Packed 1482 r1482Den 2592 32 2 := @join r1482Packed 1482 r1482Den 2592 16 16 1 1 r1482G162 r1482G163
private theorem r1482S2624N32 : Budget r1482Packed 1482 r1482Den 2624 32 2 := @join r1482Packed 1482 r1482Den 2624 16 16 1 1 r1482G164 r1482G165
private theorem r1482S2656N32 : Budget r1482Packed 1482 r1482Den 2656 32 2 := @join r1482Packed 1482 r1482Den 2656 16 16 1 1 r1482G166 r1482G167
private theorem r1482S2688N20 : Budget r1482Packed 1482 r1482Den 2688 20 1 := @join r1482Packed 1482 r1482Den 2688 16 4 1 0 r1482G168 r1482G169
private theorem r1482S2304N64 : Budget r1482Packed 1482 r1482Den 2304 64 4 := @join r1482Packed 1482 r1482Den 2304 32 32 2 2 r1482S2304N32 r1482S2336N32
private theorem r1482S2368N64 : Budget r1482Packed 1482 r1482Den 2368 64 4 := @join r1482Packed 1482 r1482Den 2368 32 32 2 2 r1482S2368N32 r1482S2400N32
private theorem r1482S2432N64 : Budget r1482Packed 1482 r1482Den 2432 64 4 := @join r1482Packed 1482 r1482Den 2432 32 32 2 2 r1482S2432N32 r1482S2464N32
private theorem r1482S2496N64 : Budget r1482Packed 1482 r1482Den 2496 64 4 := @join r1482Packed 1482 r1482Den 2496 32 32 2 2 r1482S2496N32 r1482S2528N32
private theorem r1482S2560N64 : Budget r1482Packed 1482 r1482Den 2560 64 4 := @join r1482Packed 1482 r1482Den 2560 32 32 2 2 r1482S2560N32 r1482S2592N32
private theorem r1482S2624N64 : Budget r1482Packed 1482 r1482Den 2624 64 4 := @join r1482Packed 1482 r1482Den 2624 32 32 2 2 r1482S2624N32 r1482S2656N32
private theorem r1482S2304N128 : Budget r1482Packed 1482 r1482Den 2304 128 8 := @join r1482Packed 1482 r1482Den 2304 64 64 4 4 r1482S2304N64 r1482S2368N64
private theorem r1482S2432N128 : Budget r1482Packed 1482 r1482Den 2432 128 8 := @join r1482Packed 1482 r1482Den 2432 64 64 4 4 r1482S2432N64 r1482S2496N64
private theorem r1482S2560N128 : Budget r1482Packed 1482 r1482Den 2560 128 8 := @join r1482Packed 1482 r1482Den 2560 64 64 4 4 r1482S2560N64 r1482S2624N64
private theorem r1482S2304N256 : Budget r1482Packed 1482 r1482Den 2304 256 16 := @join r1482Packed 1482 r1482Den 2304 128 128 8 8 r1482S2304N128 r1482S2432N128
private theorem r1482S2560N148 : Budget r1482Packed 1482 r1482Den 2560 148 9 := @join r1482Packed 1482 r1482Den 2560 128 20 8 1 r1482S2560N128 r1482S2688N20
private theorem r1482S2304N404 : Budget r1482Packed 1482 r1482Den 2304 404 25 := @join r1482Packed 1482 r1482Den 2304 256 148 16 9 r1482S2304N256 r1482S2560N148
theorem r1482Part3 : Budget r1482Packed 1482 r1482Den 2304 404 25 := r1482S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
