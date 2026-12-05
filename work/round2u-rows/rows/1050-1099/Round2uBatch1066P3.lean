import Round2uBatch1066Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1066G144 : Budget r1066Packed 1066 r1066Den 2304 16 2 := by decide +kernel
private theorem r1066G145 : Budget r1066Packed 1066 r1066Den 2320 16 1 := by decide +kernel
private theorem r1066G146 : Budget r1066Packed 1066 r1066Den 2336 16 1 := by decide +kernel
private theorem r1066G147 : Budget r1066Packed 1066 r1066Den 2352 16 1 := by decide +kernel
private theorem r1066G148 : Budget r1066Packed 1066 r1066Den 2368 16 1 := by decide +kernel
private theorem r1066G149 : Budget r1066Packed 1066 r1066Den 2384 16 1 := by decide +kernel
private theorem r1066G150 : Budget r1066Packed 1066 r1066Den 2400 16 1 := by decide +kernel
private theorem r1066G151 : Budget r1066Packed 1066 r1066Den 2416 16 1 := by decide +kernel
private theorem r1066G152 : Budget r1066Packed 1066 r1066Den 2432 16 1 := by decide +kernel
private theorem r1066G153 : Budget r1066Packed 1066 r1066Den 2448 16 1 := by decide +kernel
private theorem r1066G154 : Budget r1066Packed 1066 r1066Den 2464 16 1 := by decide +kernel
private theorem r1066G155 : Budget r1066Packed 1066 r1066Den 2480 16 1 := by decide +kernel
private theorem r1066G156 : Budget r1066Packed 1066 r1066Den 2496 16 1 := by decide +kernel
private theorem r1066G157 : Budget r1066Packed 1066 r1066Den 2512 16 1 := by decide +kernel
private theorem r1066G158 : Budget r1066Packed 1066 r1066Den 2528 16 1 := by decide +kernel
private theorem r1066G159 : Budget r1066Packed 1066 r1066Den 2544 16 1 := by decide +kernel
private theorem r1066G160 : Budget r1066Packed 1066 r1066Den 2560 16 1 := by decide +kernel
private theorem r1066G161 : Budget r1066Packed 1066 r1066Den 2576 16 1 := by decide +kernel
private theorem r1066G162 : Budget r1066Packed 1066 r1066Den 2592 16 1 := by decide +kernel
private theorem r1066G163 : Budget r1066Packed 1066 r1066Den 2608 16 1 := by decide +kernel
private theorem r1066G164 : Budget r1066Packed 1066 r1066Den 2624 16 1 := by decide +kernel
private theorem r1066G165 : Budget r1066Packed 1066 r1066Den 2640 16 1 := by decide +kernel
private theorem r1066G166 : Budget r1066Packed 1066 r1066Den 2656 16 1 := by decide +kernel
private theorem r1066G167 : Budget r1066Packed 1066 r1066Den 2672 16 1 := by decide +kernel
private theorem r1066G168 : Budget r1066Packed 1066 r1066Den 2688 16 1 := by decide +kernel
private theorem r1066G169 : Budget r1066Packed 1066 r1066Den 2704 4 0 := by decide +kernel
private theorem r1066S2304N32 : Budget r1066Packed 1066 r1066Den 2304 32 3 := @join r1066Packed 1066 r1066Den 2304 16 16 2 1 r1066G144 r1066G145
private theorem r1066S2336N32 : Budget r1066Packed 1066 r1066Den 2336 32 2 := @join r1066Packed 1066 r1066Den 2336 16 16 1 1 r1066G146 r1066G147
private theorem r1066S2368N32 : Budget r1066Packed 1066 r1066Den 2368 32 2 := @join r1066Packed 1066 r1066Den 2368 16 16 1 1 r1066G148 r1066G149
private theorem r1066S2400N32 : Budget r1066Packed 1066 r1066Den 2400 32 2 := @join r1066Packed 1066 r1066Den 2400 16 16 1 1 r1066G150 r1066G151
private theorem r1066S2432N32 : Budget r1066Packed 1066 r1066Den 2432 32 2 := @join r1066Packed 1066 r1066Den 2432 16 16 1 1 r1066G152 r1066G153
private theorem r1066S2464N32 : Budget r1066Packed 1066 r1066Den 2464 32 2 := @join r1066Packed 1066 r1066Den 2464 16 16 1 1 r1066G154 r1066G155
private theorem r1066S2496N32 : Budget r1066Packed 1066 r1066Den 2496 32 2 := @join r1066Packed 1066 r1066Den 2496 16 16 1 1 r1066G156 r1066G157
private theorem r1066S2528N32 : Budget r1066Packed 1066 r1066Den 2528 32 2 := @join r1066Packed 1066 r1066Den 2528 16 16 1 1 r1066G158 r1066G159
private theorem r1066S2560N32 : Budget r1066Packed 1066 r1066Den 2560 32 2 := @join r1066Packed 1066 r1066Den 2560 16 16 1 1 r1066G160 r1066G161
private theorem r1066S2592N32 : Budget r1066Packed 1066 r1066Den 2592 32 2 := @join r1066Packed 1066 r1066Den 2592 16 16 1 1 r1066G162 r1066G163
private theorem r1066S2624N32 : Budget r1066Packed 1066 r1066Den 2624 32 2 := @join r1066Packed 1066 r1066Den 2624 16 16 1 1 r1066G164 r1066G165
private theorem r1066S2656N32 : Budget r1066Packed 1066 r1066Den 2656 32 2 := @join r1066Packed 1066 r1066Den 2656 16 16 1 1 r1066G166 r1066G167
private theorem r1066S2688N20 : Budget r1066Packed 1066 r1066Den 2688 20 1 := @join r1066Packed 1066 r1066Den 2688 16 4 1 0 r1066G168 r1066G169
private theorem r1066S2304N64 : Budget r1066Packed 1066 r1066Den 2304 64 5 := @join r1066Packed 1066 r1066Den 2304 32 32 3 2 r1066S2304N32 r1066S2336N32
private theorem r1066S2368N64 : Budget r1066Packed 1066 r1066Den 2368 64 4 := @join r1066Packed 1066 r1066Den 2368 32 32 2 2 r1066S2368N32 r1066S2400N32
private theorem r1066S2432N64 : Budget r1066Packed 1066 r1066Den 2432 64 4 := @join r1066Packed 1066 r1066Den 2432 32 32 2 2 r1066S2432N32 r1066S2464N32
private theorem r1066S2496N64 : Budget r1066Packed 1066 r1066Den 2496 64 4 := @join r1066Packed 1066 r1066Den 2496 32 32 2 2 r1066S2496N32 r1066S2528N32
private theorem r1066S2560N64 : Budget r1066Packed 1066 r1066Den 2560 64 4 := @join r1066Packed 1066 r1066Den 2560 32 32 2 2 r1066S2560N32 r1066S2592N32
private theorem r1066S2624N64 : Budget r1066Packed 1066 r1066Den 2624 64 4 := @join r1066Packed 1066 r1066Den 2624 32 32 2 2 r1066S2624N32 r1066S2656N32
private theorem r1066S2304N128 : Budget r1066Packed 1066 r1066Den 2304 128 9 := @join r1066Packed 1066 r1066Den 2304 64 64 5 4 r1066S2304N64 r1066S2368N64
private theorem r1066S2432N128 : Budget r1066Packed 1066 r1066Den 2432 128 8 := @join r1066Packed 1066 r1066Den 2432 64 64 4 4 r1066S2432N64 r1066S2496N64
private theorem r1066S2560N128 : Budget r1066Packed 1066 r1066Den 2560 128 8 := @join r1066Packed 1066 r1066Den 2560 64 64 4 4 r1066S2560N64 r1066S2624N64
private theorem r1066S2304N256 : Budget r1066Packed 1066 r1066Den 2304 256 17 := @join r1066Packed 1066 r1066Den 2304 128 128 9 8 r1066S2304N128 r1066S2432N128
private theorem r1066S2560N148 : Budget r1066Packed 1066 r1066Den 2560 148 9 := @join r1066Packed 1066 r1066Den 2560 128 20 8 1 r1066S2560N128 r1066S2688N20
private theorem r1066S2304N404 : Budget r1066Packed 1066 r1066Den 2304 404 26 := @join r1066Packed 1066 r1066Den 2304 256 148 17 9 r1066S2304N256 r1066S2560N148
theorem r1066Part3 : Budget r1066Packed 1066 r1066Den 2304 404 26 := r1066S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
