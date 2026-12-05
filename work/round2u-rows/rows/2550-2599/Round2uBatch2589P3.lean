import Round2uBatch2589Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2589G144 : Budget r2589Packed 2589 r2589Den 2304 16 1 := by decide +kernel
private theorem r2589G145 : Budget r2589Packed 2589 r2589Den 2320 16 1 := by decide +kernel
private theorem r2589G146 : Budget r2589Packed 2589 r2589Den 2336 16 1 := by decide +kernel
private theorem r2589G147 : Budget r2589Packed 2589 r2589Den 2352 16 1 := by decide +kernel
private theorem r2589G148 : Budget r2589Packed 2589 r2589Den 2368 16 1 := by decide +kernel
private theorem r2589G149 : Budget r2589Packed 2589 r2589Den 2384 16 43 := by decide +kernel
private theorem r2589G150 : Budget r2589Packed 2589 r2589Den 2400 16 64 := by decide +kernel
private theorem r2589G151 : Budget r2589Packed 2589 r2589Den 2416 16 62 := by decide +kernel
private theorem r2589G152 : Budget r2589Packed 2589 r2589Den 2432 16 56 := by decide +kernel
private theorem r2589G153 : Budget r2589Packed 2589 r2589Den 2448 16 45 := by decide +kernel
private theorem r2589G154 : Budget r2589Packed 2589 r2589Den 2464 16 14 := by decide +kernel
private theorem r2589G155 : Budget r2589Packed 2589 r2589Den 2480 16 21 := by decide +kernel
private theorem r2589G156 : Budget r2589Packed 2589 r2589Den 2496 16 32 := by decide +kernel
private theorem r2589G157 : Budget r2589Packed 2589 r2589Den 2512 16 34 := by decide +kernel
private theorem r2589G158 : Budget r2589Packed 2589 r2589Den 2528 16 74 := by decide +kernel
private theorem r2589G159 : Budget r2589Packed 2589 r2589Den 2544 16 136 := by decide +kernel
private theorem r2589G160 : Budget r2589Packed 2589 r2589Den 2560 16 76 := by decide +kernel
private theorem r2589G161 : Budget r2589Packed 2589 r2589Den 2576 16 115 := by decide +kernel
private theorem r2589G162 : Budget r2589Packed 2589 r2589Den 2592 16 162 := by decide +kernel
private theorem r2589G163 : Budget r2589Packed 2589 r2589Den 2608 16 118 := by decide +kernel
private theorem r2589G164 : Budget r2589Packed 2589 r2589Den 2624 16 201 := by decide +kernel
private theorem r2589G165 : Budget r2589Packed 2589 r2589Den 2640 16 243 := by decide +kernel
private theorem r2589G166 : Budget r2589Packed 2589 r2589Den 2656 16 338 := by decide +kernel
private theorem r2589G167 : Budget r2589Packed 2589 r2589Den 2672 16 409 := by decide +kernel
private theorem r2589G168 : Budget r2589Packed 2589 r2589Den 2688 16 10 := by decide +kernel
private theorem r2589G169 : Budget r2589Packed 2589 r2589Den 2704 4 0 := by decide +kernel
private theorem r2589S2304N32 : Budget r2589Packed 2589 r2589Den 2304 32 2 := @join r2589Packed 2589 r2589Den 2304 16 16 1 1 r2589G144 r2589G145
private theorem r2589S2336N32 : Budget r2589Packed 2589 r2589Den 2336 32 2 := @join r2589Packed 2589 r2589Den 2336 16 16 1 1 r2589G146 r2589G147
private theorem r2589S2368N32 : Budget r2589Packed 2589 r2589Den 2368 32 44 := @join r2589Packed 2589 r2589Den 2368 16 16 1 43 r2589G148 r2589G149
private theorem r2589S2400N32 : Budget r2589Packed 2589 r2589Den 2400 32 126 := @join r2589Packed 2589 r2589Den 2400 16 16 64 62 r2589G150 r2589G151
private theorem r2589S2432N32 : Budget r2589Packed 2589 r2589Den 2432 32 101 := @join r2589Packed 2589 r2589Den 2432 16 16 56 45 r2589G152 r2589G153
private theorem r2589S2464N32 : Budget r2589Packed 2589 r2589Den 2464 32 35 := @join r2589Packed 2589 r2589Den 2464 16 16 14 21 r2589G154 r2589G155
private theorem r2589S2496N32 : Budget r2589Packed 2589 r2589Den 2496 32 66 := @join r2589Packed 2589 r2589Den 2496 16 16 32 34 r2589G156 r2589G157
private theorem r2589S2528N32 : Budget r2589Packed 2589 r2589Den 2528 32 210 := @join r2589Packed 2589 r2589Den 2528 16 16 74 136 r2589G158 r2589G159
private theorem r2589S2560N32 : Budget r2589Packed 2589 r2589Den 2560 32 191 := @join r2589Packed 2589 r2589Den 2560 16 16 76 115 r2589G160 r2589G161
private theorem r2589S2592N32 : Budget r2589Packed 2589 r2589Den 2592 32 280 := @join r2589Packed 2589 r2589Den 2592 16 16 162 118 r2589G162 r2589G163
private theorem r2589S2624N32 : Budget r2589Packed 2589 r2589Den 2624 32 444 := @join r2589Packed 2589 r2589Den 2624 16 16 201 243 r2589G164 r2589G165
private theorem r2589S2656N32 : Budget r2589Packed 2589 r2589Den 2656 32 747 := @join r2589Packed 2589 r2589Den 2656 16 16 338 409 r2589G166 r2589G167
private theorem r2589S2688N20 : Budget r2589Packed 2589 r2589Den 2688 20 10 := @join r2589Packed 2589 r2589Den 2688 16 4 10 0 r2589G168 r2589G169
private theorem r2589S2304N64 : Budget r2589Packed 2589 r2589Den 2304 64 4 := @join r2589Packed 2589 r2589Den 2304 32 32 2 2 r2589S2304N32 r2589S2336N32
private theorem r2589S2368N64 : Budget r2589Packed 2589 r2589Den 2368 64 170 := @join r2589Packed 2589 r2589Den 2368 32 32 44 126 r2589S2368N32 r2589S2400N32
private theorem r2589S2432N64 : Budget r2589Packed 2589 r2589Den 2432 64 136 := @join r2589Packed 2589 r2589Den 2432 32 32 101 35 r2589S2432N32 r2589S2464N32
private theorem r2589S2496N64 : Budget r2589Packed 2589 r2589Den 2496 64 276 := @join r2589Packed 2589 r2589Den 2496 32 32 66 210 r2589S2496N32 r2589S2528N32
private theorem r2589S2560N64 : Budget r2589Packed 2589 r2589Den 2560 64 471 := @join r2589Packed 2589 r2589Den 2560 32 32 191 280 r2589S2560N32 r2589S2592N32
private theorem r2589S2624N64 : Budget r2589Packed 2589 r2589Den 2624 64 1191 := @join r2589Packed 2589 r2589Den 2624 32 32 444 747 r2589S2624N32 r2589S2656N32
private theorem r2589S2304N128 : Budget r2589Packed 2589 r2589Den 2304 128 174 := @join r2589Packed 2589 r2589Den 2304 64 64 4 170 r2589S2304N64 r2589S2368N64
private theorem r2589S2432N128 : Budget r2589Packed 2589 r2589Den 2432 128 412 := @join r2589Packed 2589 r2589Den 2432 64 64 136 276 r2589S2432N64 r2589S2496N64
private theorem r2589S2560N128 : Budget r2589Packed 2589 r2589Den 2560 128 1662 := @join r2589Packed 2589 r2589Den 2560 64 64 471 1191 r2589S2560N64 r2589S2624N64
private theorem r2589S2304N256 : Budget r2589Packed 2589 r2589Den 2304 256 586 := @join r2589Packed 2589 r2589Den 2304 128 128 174 412 r2589S2304N128 r2589S2432N128
private theorem r2589S2560N148 : Budget r2589Packed 2589 r2589Den 2560 148 1672 := @join r2589Packed 2589 r2589Den 2560 128 20 1662 10 r2589S2560N128 r2589S2688N20
private theorem r2589S2304N404 : Budget r2589Packed 2589 r2589Den 2304 404 2258 := @join r2589Packed 2589 r2589Den 2304 256 148 586 1672 r2589S2304N256 r2589S2560N148
theorem r2589Part3 : Budget r2589Packed 2589 r2589Den 2304 404 2258 := r2589S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
