import Round2uBatch2449Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2449G144 : Budget r2449Packed 2449 r2449Den 2304 16 1 := by decide +kernel
private theorem r2449G145 : Budget r2449Packed 2449 r2449Den 2320 16 1 := by decide +kernel
private theorem r2449G146 : Budget r2449Packed 2449 r2449Den 2336 16 1 := by decide +kernel
private theorem r2449G147 : Budget r2449Packed 2449 r2449Den 2352 16 1 := by decide +kernel
private theorem r2449G148 : Budget r2449Packed 2449 r2449Den 2368 16 3 := by decide +kernel
private theorem r2449G149 : Budget r2449Packed 2449 r2449Den 2384 16 107 := by decide +kernel
private theorem r2449G150 : Budget r2449Packed 2449 r2449Den 2400 16 94 := by decide +kernel
private theorem r2449G151 : Budget r2449Packed 2449 r2449Den 2416 16 60 := by decide +kernel
private theorem r2449G152 : Budget r2449Packed 2449 r2449Den 2432 16 85 := by decide +kernel
private theorem r2449G153 : Budget r2449Packed 2449 r2449Den 2448 16 30 := by decide +kernel
private theorem r2449G154 : Budget r2449Packed 2449 r2449Den 2464 16 41 := by decide +kernel
private theorem r2449G155 : Budget r2449Packed 2449 r2449Den 2480 16 18 := by decide +kernel
private theorem r2449G156 : Budget r2449Packed 2449 r2449Den 2496 16 62 := by decide +kernel
private theorem r2449G157 : Budget r2449Packed 2449 r2449Den 2512 16 67 := by decide +kernel
private theorem r2449G158 : Budget r2449Packed 2449 r2449Den 2528 16 62 := by decide +kernel
private theorem r2449G159 : Budget r2449Packed 2449 r2449Den 2544 16 122 := by decide +kernel
private theorem r2449G160 : Budget r2449Packed 2449 r2449Den 2560 16 84 := by decide +kernel
private theorem r2449G161 : Budget r2449Packed 2449 r2449Den 2576 16 151 := by decide +kernel
private theorem r2449G162 : Budget r2449Packed 2449 r2449Den 2592 16 244 := by decide +kernel
private theorem r2449G163 : Budget r2449Packed 2449 r2449Den 2608 16 138 := by decide +kernel
private theorem r2449G164 : Budget r2449Packed 2449 r2449Den 2624 16 230 := by decide +kernel
private theorem r2449G165 : Budget r2449Packed 2449 r2449Den 2640 16 178 := by decide +kernel
private theorem r2449G166 : Budget r2449Packed 2449 r2449Den 2656 16 529 := by decide +kernel
private theorem r2449G167 : Budget r2449Packed 2449 r2449Den 2672 16 312 := by decide +kernel
private theorem r2449G168 : Budget r2449Packed 2449 r2449Den 2688 16 11 := by decide +kernel
private theorem r2449G169 : Budget r2449Packed 2449 r2449Den 2704 4 0 := by decide +kernel
private theorem r2449S2304N32 : Budget r2449Packed 2449 r2449Den 2304 32 2 := @join r2449Packed 2449 r2449Den 2304 16 16 1 1 r2449G144 r2449G145
private theorem r2449S2336N32 : Budget r2449Packed 2449 r2449Den 2336 32 2 := @join r2449Packed 2449 r2449Den 2336 16 16 1 1 r2449G146 r2449G147
private theorem r2449S2368N32 : Budget r2449Packed 2449 r2449Den 2368 32 110 := @join r2449Packed 2449 r2449Den 2368 16 16 3 107 r2449G148 r2449G149
private theorem r2449S2400N32 : Budget r2449Packed 2449 r2449Den 2400 32 154 := @join r2449Packed 2449 r2449Den 2400 16 16 94 60 r2449G150 r2449G151
private theorem r2449S2432N32 : Budget r2449Packed 2449 r2449Den 2432 32 115 := @join r2449Packed 2449 r2449Den 2432 16 16 85 30 r2449G152 r2449G153
private theorem r2449S2464N32 : Budget r2449Packed 2449 r2449Den 2464 32 59 := @join r2449Packed 2449 r2449Den 2464 16 16 41 18 r2449G154 r2449G155
private theorem r2449S2496N32 : Budget r2449Packed 2449 r2449Den 2496 32 129 := @join r2449Packed 2449 r2449Den 2496 16 16 62 67 r2449G156 r2449G157
private theorem r2449S2528N32 : Budget r2449Packed 2449 r2449Den 2528 32 184 := @join r2449Packed 2449 r2449Den 2528 16 16 62 122 r2449G158 r2449G159
private theorem r2449S2560N32 : Budget r2449Packed 2449 r2449Den 2560 32 235 := @join r2449Packed 2449 r2449Den 2560 16 16 84 151 r2449G160 r2449G161
private theorem r2449S2592N32 : Budget r2449Packed 2449 r2449Den 2592 32 382 := @join r2449Packed 2449 r2449Den 2592 16 16 244 138 r2449G162 r2449G163
private theorem r2449S2624N32 : Budget r2449Packed 2449 r2449Den 2624 32 408 := @join r2449Packed 2449 r2449Den 2624 16 16 230 178 r2449G164 r2449G165
private theorem r2449S2656N32 : Budget r2449Packed 2449 r2449Den 2656 32 841 := @join r2449Packed 2449 r2449Den 2656 16 16 529 312 r2449G166 r2449G167
private theorem r2449S2688N20 : Budget r2449Packed 2449 r2449Den 2688 20 11 := @join r2449Packed 2449 r2449Den 2688 16 4 11 0 r2449G168 r2449G169
private theorem r2449S2304N64 : Budget r2449Packed 2449 r2449Den 2304 64 4 := @join r2449Packed 2449 r2449Den 2304 32 32 2 2 r2449S2304N32 r2449S2336N32
private theorem r2449S2368N64 : Budget r2449Packed 2449 r2449Den 2368 64 264 := @join r2449Packed 2449 r2449Den 2368 32 32 110 154 r2449S2368N32 r2449S2400N32
private theorem r2449S2432N64 : Budget r2449Packed 2449 r2449Den 2432 64 174 := @join r2449Packed 2449 r2449Den 2432 32 32 115 59 r2449S2432N32 r2449S2464N32
private theorem r2449S2496N64 : Budget r2449Packed 2449 r2449Den 2496 64 313 := @join r2449Packed 2449 r2449Den 2496 32 32 129 184 r2449S2496N32 r2449S2528N32
private theorem r2449S2560N64 : Budget r2449Packed 2449 r2449Den 2560 64 617 := @join r2449Packed 2449 r2449Den 2560 32 32 235 382 r2449S2560N32 r2449S2592N32
private theorem r2449S2624N64 : Budget r2449Packed 2449 r2449Den 2624 64 1249 := @join r2449Packed 2449 r2449Den 2624 32 32 408 841 r2449S2624N32 r2449S2656N32
private theorem r2449S2304N128 : Budget r2449Packed 2449 r2449Den 2304 128 268 := @join r2449Packed 2449 r2449Den 2304 64 64 4 264 r2449S2304N64 r2449S2368N64
private theorem r2449S2432N128 : Budget r2449Packed 2449 r2449Den 2432 128 487 := @join r2449Packed 2449 r2449Den 2432 64 64 174 313 r2449S2432N64 r2449S2496N64
private theorem r2449S2560N128 : Budget r2449Packed 2449 r2449Den 2560 128 1866 := @join r2449Packed 2449 r2449Den 2560 64 64 617 1249 r2449S2560N64 r2449S2624N64
private theorem r2449S2304N256 : Budget r2449Packed 2449 r2449Den 2304 256 755 := @join r2449Packed 2449 r2449Den 2304 128 128 268 487 r2449S2304N128 r2449S2432N128
private theorem r2449S2560N148 : Budget r2449Packed 2449 r2449Den 2560 148 1877 := @join r2449Packed 2449 r2449Den 2560 128 20 1866 11 r2449S2560N128 r2449S2688N20
private theorem r2449S2304N404 : Budget r2449Packed 2449 r2449Den 2304 404 2632 := @join r2449Packed 2449 r2449Den 2304 256 148 755 1877 r2449S2304N256 r2449S2560N148
theorem r2449Part3 : Budget r2449Packed 2449 r2449Den 2304 404 2632 := r2449S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
