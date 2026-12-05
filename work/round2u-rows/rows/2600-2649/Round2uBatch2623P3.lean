import Round2uBatch2623Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2623G144 : Budget r2623Packed 2623 r2623Den 2304 16 1 := by decide +kernel
private theorem r2623G145 : Budget r2623Packed 2623 r2623Den 2320 16 1 := by decide +kernel
private theorem r2623G146 : Budget r2623Packed 2623 r2623Den 2336 16 1 := by decide +kernel
private theorem r2623G147 : Budget r2623Packed 2623 r2623Den 2352 16 1 := by decide +kernel
private theorem r2623G148 : Budget r2623Packed 2623 r2623Den 2368 16 1 := by decide +kernel
private theorem r2623G149 : Budget r2623Packed 2623 r2623Den 2384 16 15 := by decide +kernel
private theorem r2623G150 : Budget r2623Packed 2623 r2623Den 2400 16 13 := by decide +kernel
private theorem r2623G151 : Budget r2623Packed 2623 r2623Den 2416 16 14 := by decide +kernel
private theorem r2623G152 : Budget r2623Packed 2623 r2623Den 2432 16 16 := by decide +kernel
private theorem r2623G153 : Budget r2623Packed 2623 r2623Den 2448 16 4 := by decide +kernel
private theorem r2623G154 : Budget r2623Packed 2623 r2623Den 2464 16 6 := by decide +kernel
private theorem r2623G155 : Budget r2623Packed 2623 r2623Den 2480 16 6 := by decide +kernel
private theorem r2623G156 : Budget r2623Packed 2623 r2623Den 2496 16 5 := by decide +kernel
private theorem r2623G157 : Budget r2623Packed 2623 r2623Den 2512 16 10 := by decide +kernel
private theorem r2623G158 : Budget r2623Packed 2623 r2623Den 2528 16 9 := by decide +kernel
private theorem r2623G159 : Budget r2623Packed 2623 r2623Den 2544 16 44 := by decide +kernel
private theorem r2623G160 : Budget r2623Packed 2623 r2623Den 2560 16 70 := by decide +kernel
private theorem r2623G161 : Budget r2623Packed 2623 r2623Den 2576 16 53 := by decide +kernel
private theorem r2623G162 : Budget r2623Packed 2623 r2623Den 2592 16 140 := by decide +kernel
private theorem r2623G163 : Budget r2623Packed 2623 r2623Den 2608 16 123 := by decide +kernel
private theorem r2623G164 : Budget r2623Packed 2623 r2623Den 2624 16 51 := by decide +kernel
private theorem r2623G165 : Budget r2623Packed 2623 r2623Den 2640 16 45 := by decide +kernel
private theorem r2623G166 : Budget r2623Packed 2623 r2623Den 2656 16 72 := by decide +kernel
private theorem r2623G167 : Budget r2623Packed 2623 r2623Den 2672 16 61 := by decide +kernel
private theorem r2623G168 : Budget r2623Packed 2623 r2623Den 2688 16 2 := by decide +kernel
private theorem r2623G169 : Budget r2623Packed 2623 r2623Den 2704 4 0 := by decide +kernel
private theorem r2623S2304N32 : Budget r2623Packed 2623 r2623Den 2304 32 2 := @join r2623Packed 2623 r2623Den 2304 16 16 1 1 r2623G144 r2623G145
private theorem r2623S2336N32 : Budget r2623Packed 2623 r2623Den 2336 32 2 := @join r2623Packed 2623 r2623Den 2336 16 16 1 1 r2623G146 r2623G147
private theorem r2623S2368N32 : Budget r2623Packed 2623 r2623Den 2368 32 16 := @join r2623Packed 2623 r2623Den 2368 16 16 1 15 r2623G148 r2623G149
private theorem r2623S2400N32 : Budget r2623Packed 2623 r2623Den 2400 32 27 := @join r2623Packed 2623 r2623Den 2400 16 16 13 14 r2623G150 r2623G151
private theorem r2623S2432N32 : Budget r2623Packed 2623 r2623Den 2432 32 20 := @join r2623Packed 2623 r2623Den 2432 16 16 16 4 r2623G152 r2623G153
private theorem r2623S2464N32 : Budget r2623Packed 2623 r2623Den 2464 32 12 := @join r2623Packed 2623 r2623Den 2464 16 16 6 6 r2623G154 r2623G155
private theorem r2623S2496N32 : Budget r2623Packed 2623 r2623Den 2496 32 15 := @join r2623Packed 2623 r2623Den 2496 16 16 5 10 r2623G156 r2623G157
private theorem r2623S2528N32 : Budget r2623Packed 2623 r2623Den 2528 32 53 := @join r2623Packed 2623 r2623Den 2528 16 16 9 44 r2623G158 r2623G159
private theorem r2623S2560N32 : Budget r2623Packed 2623 r2623Den 2560 32 123 := @join r2623Packed 2623 r2623Den 2560 16 16 70 53 r2623G160 r2623G161
private theorem r2623S2592N32 : Budget r2623Packed 2623 r2623Den 2592 32 263 := @join r2623Packed 2623 r2623Den 2592 16 16 140 123 r2623G162 r2623G163
private theorem r2623S2624N32 : Budget r2623Packed 2623 r2623Den 2624 32 96 := @join r2623Packed 2623 r2623Den 2624 16 16 51 45 r2623G164 r2623G165
private theorem r2623S2656N32 : Budget r2623Packed 2623 r2623Den 2656 32 133 := @join r2623Packed 2623 r2623Den 2656 16 16 72 61 r2623G166 r2623G167
private theorem r2623S2688N20 : Budget r2623Packed 2623 r2623Den 2688 20 2 := @join r2623Packed 2623 r2623Den 2688 16 4 2 0 r2623G168 r2623G169
private theorem r2623S2304N64 : Budget r2623Packed 2623 r2623Den 2304 64 4 := @join r2623Packed 2623 r2623Den 2304 32 32 2 2 r2623S2304N32 r2623S2336N32
private theorem r2623S2368N64 : Budget r2623Packed 2623 r2623Den 2368 64 43 := @join r2623Packed 2623 r2623Den 2368 32 32 16 27 r2623S2368N32 r2623S2400N32
private theorem r2623S2432N64 : Budget r2623Packed 2623 r2623Den 2432 64 32 := @join r2623Packed 2623 r2623Den 2432 32 32 20 12 r2623S2432N32 r2623S2464N32
private theorem r2623S2496N64 : Budget r2623Packed 2623 r2623Den 2496 64 68 := @join r2623Packed 2623 r2623Den 2496 32 32 15 53 r2623S2496N32 r2623S2528N32
private theorem r2623S2560N64 : Budget r2623Packed 2623 r2623Den 2560 64 386 := @join r2623Packed 2623 r2623Den 2560 32 32 123 263 r2623S2560N32 r2623S2592N32
private theorem r2623S2624N64 : Budget r2623Packed 2623 r2623Den 2624 64 229 := @join r2623Packed 2623 r2623Den 2624 32 32 96 133 r2623S2624N32 r2623S2656N32
private theorem r2623S2304N128 : Budget r2623Packed 2623 r2623Den 2304 128 47 := @join r2623Packed 2623 r2623Den 2304 64 64 4 43 r2623S2304N64 r2623S2368N64
private theorem r2623S2432N128 : Budget r2623Packed 2623 r2623Den 2432 128 100 := @join r2623Packed 2623 r2623Den 2432 64 64 32 68 r2623S2432N64 r2623S2496N64
private theorem r2623S2560N128 : Budget r2623Packed 2623 r2623Den 2560 128 615 := @join r2623Packed 2623 r2623Den 2560 64 64 386 229 r2623S2560N64 r2623S2624N64
private theorem r2623S2304N256 : Budget r2623Packed 2623 r2623Den 2304 256 147 := @join r2623Packed 2623 r2623Den 2304 128 128 47 100 r2623S2304N128 r2623S2432N128
private theorem r2623S2560N148 : Budget r2623Packed 2623 r2623Den 2560 148 617 := @join r2623Packed 2623 r2623Den 2560 128 20 615 2 r2623S2560N128 r2623S2688N20
private theorem r2623S2304N404 : Budget r2623Packed 2623 r2623Den 2304 404 764 := @join r2623Packed 2623 r2623Den 2304 256 148 147 617 r2623S2304N256 r2623S2560N148
theorem r2623Part3 : Budget r2623Packed 2623 r2623Den 2304 404 764 := r2623S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
