import Round2uBatch2534Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2534G144 : Budget r2534Packed 2534 r2534Den 2304 16 1 := by decide +kernel
private theorem r2534G145 : Budget r2534Packed 2534 r2534Den 2320 16 1 := by decide +kernel
private theorem r2534G146 : Budget r2534Packed 2534 r2534Den 2336 16 1 := by decide +kernel
private theorem r2534G147 : Budget r2534Packed 2534 r2534Den 2352 16 1 := by decide +kernel
private theorem r2534G148 : Budget r2534Packed 2534 r2534Den 2368 16 4 := by decide +kernel
private theorem r2534G149 : Budget r2534Packed 2534 r2534Den 2384 16 207 := by decide +kernel
private theorem r2534G150 : Budget r2534Packed 2534 r2534Den 2400 16 168 := by decide +kernel
private theorem r2534G151 : Budget r2534Packed 2534 r2534Den 2416 16 200 := by decide +kernel
private theorem r2534G152 : Budget r2534Packed 2534 r2534Den 2432 16 92 := by decide +kernel
private theorem r2534G153 : Budget r2534Packed 2534 r2534Den 2448 16 102 := by decide +kernel
private theorem r2534G154 : Budget r2534Packed 2534 r2534Den 2464 16 88 := by decide +kernel
private theorem r2534G155 : Budget r2534Packed 2534 r2534Den 2480 16 87 := by decide +kernel
private theorem r2534G156 : Budget r2534Packed 2534 r2534Den 2496 16 101 := by decide +kernel
private theorem r2534G157 : Budget r2534Packed 2534 r2534Den 2512 16 122 := by decide +kernel
private theorem r2534G158 : Budget r2534Packed 2534 r2534Den 2528 16 104 := by decide +kernel
private theorem r2534G159 : Budget r2534Packed 2534 r2534Den 2544 16 198 := by decide +kernel
private theorem r2534G160 : Budget r2534Packed 2534 r2534Den 2560 16 173 := by decide +kernel
private theorem r2534G161 : Budget r2534Packed 2534 r2534Den 2576 16 256 := by decide +kernel
private theorem r2534G162 : Budget r2534Packed 2534 r2534Den 2592 16 328 := by decide +kernel
private theorem r2534G163 : Budget r2534Packed 2534 r2534Den 2608 16 435 := by decide +kernel
private theorem r2534G164 : Budget r2534Packed 2534 r2534Den 2624 16 358 := by decide +kernel
private theorem r2534G165 : Budget r2534Packed 2534 r2534Den 2640 16 664 := by decide +kernel
private theorem r2534G166 : Budget r2534Packed 2534 r2534Den 2656 16 834 := by decide +kernel
private theorem r2534G167 : Budget r2534Packed 2534 r2534Den 2672 16 786 := by decide +kernel
private theorem r2534G168 : Budget r2534Packed 2534 r2534Den 2688 16 32 := by decide +kernel
private theorem r2534G169 : Budget r2534Packed 2534 r2534Den 2704 4 0 := by decide +kernel
private theorem r2534S2304N32 : Budget r2534Packed 2534 r2534Den 2304 32 2 := @join r2534Packed 2534 r2534Den 2304 16 16 1 1 r2534G144 r2534G145
private theorem r2534S2336N32 : Budget r2534Packed 2534 r2534Den 2336 32 2 := @join r2534Packed 2534 r2534Den 2336 16 16 1 1 r2534G146 r2534G147
private theorem r2534S2368N32 : Budget r2534Packed 2534 r2534Den 2368 32 211 := @join r2534Packed 2534 r2534Den 2368 16 16 4 207 r2534G148 r2534G149
private theorem r2534S2400N32 : Budget r2534Packed 2534 r2534Den 2400 32 368 := @join r2534Packed 2534 r2534Den 2400 16 16 168 200 r2534G150 r2534G151
private theorem r2534S2432N32 : Budget r2534Packed 2534 r2534Den 2432 32 194 := @join r2534Packed 2534 r2534Den 2432 16 16 92 102 r2534G152 r2534G153
private theorem r2534S2464N32 : Budget r2534Packed 2534 r2534Den 2464 32 175 := @join r2534Packed 2534 r2534Den 2464 16 16 88 87 r2534G154 r2534G155
private theorem r2534S2496N32 : Budget r2534Packed 2534 r2534Den 2496 32 223 := @join r2534Packed 2534 r2534Den 2496 16 16 101 122 r2534G156 r2534G157
private theorem r2534S2528N32 : Budget r2534Packed 2534 r2534Den 2528 32 302 := @join r2534Packed 2534 r2534Den 2528 16 16 104 198 r2534G158 r2534G159
private theorem r2534S2560N32 : Budget r2534Packed 2534 r2534Den 2560 32 429 := @join r2534Packed 2534 r2534Den 2560 16 16 173 256 r2534G160 r2534G161
private theorem r2534S2592N32 : Budget r2534Packed 2534 r2534Den 2592 32 763 := @join r2534Packed 2534 r2534Den 2592 16 16 328 435 r2534G162 r2534G163
private theorem r2534S2624N32 : Budget r2534Packed 2534 r2534Den 2624 32 1022 := @join r2534Packed 2534 r2534Den 2624 16 16 358 664 r2534G164 r2534G165
private theorem r2534S2656N32 : Budget r2534Packed 2534 r2534Den 2656 32 1620 := @join r2534Packed 2534 r2534Den 2656 16 16 834 786 r2534G166 r2534G167
private theorem r2534S2688N20 : Budget r2534Packed 2534 r2534Den 2688 20 32 := @join r2534Packed 2534 r2534Den 2688 16 4 32 0 r2534G168 r2534G169
private theorem r2534S2304N64 : Budget r2534Packed 2534 r2534Den 2304 64 4 := @join r2534Packed 2534 r2534Den 2304 32 32 2 2 r2534S2304N32 r2534S2336N32
private theorem r2534S2368N64 : Budget r2534Packed 2534 r2534Den 2368 64 579 := @join r2534Packed 2534 r2534Den 2368 32 32 211 368 r2534S2368N32 r2534S2400N32
private theorem r2534S2432N64 : Budget r2534Packed 2534 r2534Den 2432 64 369 := @join r2534Packed 2534 r2534Den 2432 32 32 194 175 r2534S2432N32 r2534S2464N32
private theorem r2534S2496N64 : Budget r2534Packed 2534 r2534Den 2496 64 525 := @join r2534Packed 2534 r2534Den 2496 32 32 223 302 r2534S2496N32 r2534S2528N32
private theorem r2534S2560N64 : Budget r2534Packed 2534 r2534Den 2560 64 1192 := @join r2534Packed 2534 r2534Den 2560 32 32 429 763 r2534S2560N32 r2534S2592N32
private theorem r2534S2624N64 : Budget r2534Packed 2534 r2534Den 2624 64 2642 := @join r2534Packed 2534 r2534Den 2624 32 32 1022 1620 r2534S2624N32 r2534S2656N32
private theorem r2534S2304N128 : Budget r2534Packed 2534 r2534Den 2304 128 583 := @join r2534Packed 2534 r2534Den 2304 64 64 4 579 r2534S2304N64 r2534S2368N64
private theorem r2534S2432N128 : Budget r2534Packed 2534 r2534Den 2432 128 894 := @join r2534Packed 2534 r2534Den 2432 64 64 369 525 r2534S2432N64 r2534S2496N64
private theorem r2534S2560N128 : Budget r2534Packed 2534 r2534Den 2560 128 3834 := @join r2534Packed 2534 r2534Den 2560 64 64 1192 2642 r2534S2560N64 r2534S2624N64
private theorem r2534S2304N256 : Budget r2534Packed 2534 r2534Den 2304 256 1477 := @join r2534Packed 2534 r2534Den 2304 128 128 583 894 r2534S2304N128 r2534S2432N128
private theorem r2534S2560N148 : Budget r2534Packed 2534 r2534Den 2560 148 3866 := @join r2534Packed 2534 r2534Den 2560 128 20 3834 32 r2534S2560N128 r2534S2688N20
private theorem r2534S2304N404 : Budget r2534Packed 2534 r2534Den 2304 404 5343 := @join r2534Packed 2534 r2534Den 2304 256 148 1477 3866 r2534S2304N256 r2534S2560N148
theorem r2534Part3 : Budget r2534Packed 2534 r2534Den 2304 404 5343 := r2534S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
