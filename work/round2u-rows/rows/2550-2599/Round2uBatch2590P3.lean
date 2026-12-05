import Round2uBatch2590Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2590G144 : Budget r2590Packed 2590 r2590Den 2304 16 1 := by decide +kernel
private theorem r2590G145 : Budget r2590Packed 2590 r2590Den 2320 16 1 := by decide +kernel
private theorem r2590G146 : Budget r2590Packed 2590 r2590Den 2336 16 1 := by decide +kernel
private theorem r2590G147 : Budget r2590Packed 2590 r2590Den 2352 16 1 := by decide +kernel
private theorem r2590G148 : Budget r2590Packed 2590 r2590Den 2368 16 4 := by decide +kernel
private theorem r2590G149 : Budget r2590Packed 2590 r2590Den 2384 16 163 := by decide +kernel
private theorem r2590G150 : Budget r2590Packed 2590 r2590Den 2400 16 65 := by decide +kernel
private theorem r2590G151 : Budget r2590Packed 2590 r2590Den 2416 16 75 := by decide +kernel
private theorem r2590G152 : Budget r2590Packed 2590 r2590Den 2432 16 115 := by decide +kernel
private theorem r2590G153 : Budget r2590Packed 2590 r2590Den 2448 16 86 := by decide +kernel
private theorem r2590G154 : Budget r2590Packed 2590 r2590Den 2464 16 35 := by decide +kernel
private theorem r2590G155 : Budget r2590Packed 2590 r2590Den 2480 16 49 := by decide +kernel
private theorem r2590G156 : Budget r2590Packed 2590 r2590Den 2496 16 89 := by decide +kernel
private theorem r2590G157 : Budget r2590Packed 2590 r2590Den 2512 16 63 := by decide +kernel
private theorem r2590G158 : Budget r2590Packed 2590 r2590Den 2528 16 92 := by decide +kernel
private theorem r2590G159 : Budget r2590Packed 2590 r2590Den 2544 16 149 := by decide +kernel
private theorem r2590G160 : Budget r2590Packed 2590 r2590Den 2560 16 177 := by decide +kernel
private theorem r2590G161 : Budget r2590Packed 2590 r2590Den 2576 16 134 := by decide +kernel
private theorem r2590G162 : Budget r2590Packed 2590 r2590Den 2592 16 224 := by decide +kernel
private theorem r2590G163 : Budget r2590Packed 2590 r2590Den 2608 16 330 := by decide +kernel
private theorem r2590G164 : Budget r2590Packed 2590 r2590Den 2624 16 413 := by decide +kernel
private theorem r2590G165 : Budget r2590Packed 2590 r2590Den 2640 16 843 := by decide +kernel
private theorem r2590G166 : Budget r2590Packed 2590 r2590Den 2656 16 522 := by decide +kernel
private theorem r2590G167 : Budget r2590Packed 2590 r2590Den 2672 16 576 := by decide +kernel
private theorem r2590G168 : Budget r2590Packed 2590 r2590Den 2688 16 16 := by decide +kernel
private theorem r2590G169 : Budget r2590Packed 2590 r2590Den 2704 4 0 := by decide +kernel
private theorem r2590S2304N32 : Budget r2590Packed 2590 r2590Den 2304 32 2 := @join r2590Packed 2590 r2590Den 2304 16 16 1 1 r2590G144 r2590G145
private theorem r2590S2336N32 : Budget r2590Packed 2590 r2590Den 2336 32 2 := @join r2590Packed 2590 r2590Den 2336 16 16 1 1 r2590G146 r2590G147
private theorem r2590S2368N32 : Budget r2590Packed 2590 r2590Den 2368 32 167 := @join r2590Packed 2590 r2590Den 2368 16 16 4 163 r2590G148 r2590G149
private theorem r2590S2400N32 : Budget r2590Packed 2590 r2590Den 2400 32 140 := @join r2590Packed 2590 r2590Den 2400 16 16 65 75 r2590G150 r2590G151
private theorem r2590S2432N32 : Budget r2590Packed 2590 r2590Den 2432 32 201 := @join r2590Packed 2590 r2590Den 2432 16 16 115 86 r2590G152 r2590G153
private theorem r2590S2464N32 : Budget r2590Packed 2590 r2590Den 2464 32 84 := @join r2590Packed 2590 r2590Den 2464 16 16 35 49 r2590G154 r2590G155
private theorem r2590S2496N32 : Budget r2590Packed 2590 r2590Den 2496 32 152 := @join r2590Packed 2590 r2590Den 2496 16 16 89 63 r2590G156 r2590G157
private theorem r2590S2528N32 : Budget r2590Packed 2590 r2590Den 2528 32 241 := @join r2590Packed 2590 r2590Den 2528 16 16 92 149 r2590G158 r2590G159
private theorem r2590S2560N32 : Budget r2590Packed 2590 r2590Den 2560 32 311 := @join r2590Packed 2590 r2590Den 2560 16 16 177 134 r2590G160 r2590G161
private theorem r2590S2592N32 : Budget r2590Packed 2590 r2590Den 2592 32 554 := @join r2590Packed 2590 r2590Den 2592 16 16 224 330 r2590G162 r2590G163
private theorem r2590S2624N32 : Budget r2590Packed 2590 r2590Den 2624 32 1256 := @join r2590Packed 2590 r2590Den 2624 16 16 413 843 r2590G164 r2590G165
private theorem r2590S2656N32 : Budget r2590Packed 2590 r2590Den 2656 32 1098 := @join r2590Packed 2590 r2590Den 2656 16 16 522 576 r2590G166 r2590G167
private theorem r2590S2688N20 : Budget r2590Packed 2590 r2590Den 2688 20 16 := @join r2590Packed 2590 r2590Den 2688 16 4 16 0 r2590G168 r2590G169
private theorem r2590S2304N64 : Budget r2590Packed 2590 r2590Den 2304 64 4 := @join r2590Packed 2590 r2590Den 2304 32 32 2 2 r2590S2304N32 r2590S2336N32
private theorem r2590S2368N64 : Budget r2590Packed 2590 r2590Den 2368 64 307 := @join r2590Packed 2590 r2590Den 2368 32 32 167 140 r2590S2368N32 r2590S2400N32
private theorem r2590S2432N64 : Budget r2590Packed 2590 r2590Den 2432 64 285 := @join r2590Packed 2590 r2590Den 2432 32 32 201 84 r2590S2432N32 r2590S2464N32
private theorem r2590S2496N64 : Budget r2590Packed 2590 r2590Den 2496 64 393 := @join r2590Packed 2590 r2590Den 2496 32 32 152 241 r2590S2496N32 r2590S2528N32
private theorem r2590S2560N64 : Budget r2590Packed 2590 r2590Den 2560 64 865 := @join r2590Packed 2590 r2590Den 2560 32 32 311 554 r2590S2560N32 r2590S2592N32
private theorem r2590S2624N64 : Budget r2590Packed 2590 r2590Den 2624 64 2354 := @join r2590Packed 2590 r2590Den 2624 32 32 1256 1098 r2590S2624N32 r2590S2656N32
private theorem r2590S2304N128 : Budget r2590Packed 2590 r2590Den 2304 128 311 := @join r2590Packed 2590 r2590Den 2304 64 64 4 307 r2590S2304N64 r2590S2368N64
private theorem r2590S2432N128 : Budget r2590Packed 2590 r2590Den 2432 128 678 := @join r2590Packed 2590 r2590Den 2432 64 64 285 393 r2590S2432N64 r2590S2496N64
private theorem r2590S2560N128 : Budget r2590Packed 2590 r2590Den 2560 128 3219 := @join r2590Packed 2590 r2590Den 2560 64 64 865 2354 r2590S2560N64 r2590S2624N64
private theorem r2590S2304N256 : Budget r2590Packed 2590 r2590Den 2304 256 989 := @join r2590Packed 2590 r2590Den 2304 128 128 311 678 r2590S2304N128 r2590S2432N128
private theorem r2590S2560N148 : Budget r2590Packed 2590 r2590Den 2560 148 3235 := @join r2590Packed 2590 r2590Den 2560 128 20 3219 16 r2590S2560N128 r2590S2688N20
private theorem r2590S2304N404 : Budget r2590Packed 2590 r2590Den 2304 404 4224 := @join r2590Packed 2590 r2590Den 2304 256 148 989 3235 r2590S2304N256 r2590S2560N148
theorem r2590Part3 : Budget r2590Packed 2590 r2590Den 2304 404 4224 := r2590S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
