import Round2uBatch2335Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2335G144 : Budget r2335Packed 2335 r2335Den 2304 16 12 := by decide +kernel
private theorem r2335G145 : Budget r2335Packed 2335 r2335Den 2320 16 39 := by decide +kernel
private theorem r2335G146 : Budget r2335Packed 2335 r2335Den 2336 16 11 := by decide +kernel
private theorem r2335G147 : Budget r2335Packed 2335 r2335Den 2352 16 9 := by decide +kernel
private theorem r2335G148 : Budget r2335Packed 2335 r2335Den 2368 16 6 := by decide +kernel
private theorem r2335G149 : Budget r2335Packed 2335 r2335Den 2384 16 3 := by decide +kernel
private theorem r2335G150 : Budget r2335Packed 2335 r2335Den 2400 16 3 := by decide +kernel
private theorem r2335G151 : Budget r2335Packed 2335 r2335Den 2416 16 2 := by decide +kernel
private theorem r2335G152 : Budget r2335Packed 2335 r2335Den 2432 16 3 := by decide +kernel
private theorem r2335G153 : Budget r2335Packed 2335 r2335Den 2448 16 2 := by decide +kernel
private theorem r2335G154 : Budget r2335Packed 2335 r2335Den 2464 16 2 := by decide +kernel
private theorem r2335G155 : Budget r2335Packed 2335 r2335Den 2480 16 2 := by decide +kernel
private theorem r2335G156 : Budget r2335Packed 2335 r2335Den 2496 16 3 := by decide +kernel
private theorem r2335G157 : Budget r2335Packed 2335 r2335Den 2512 16 3 := by decide +kernel
private theorem r2335G158 : Budget r2335Packed 2335 r2335Den 2528 16 4 := by decide +kernel
private theorem r2335G159 : Budget r2335Packed 2335 r2335Den 2544 16 5 := by decide +kernel
private theorem r2335G160 : Budget r2335Packed 2335 r2335Den 2560 16 6 := by decide +kernel
private theorem r2335G161 : Budget r2335Packed 2335 r2335Den 2576 16 3 := by decide +kernel
private theorem r2335G162 : Budget r2335Packed 2335 r2335Den 2592 16 5 := by decide +kernel
private theorem r2335G163 : Budget r2335Packed 2335 r2335Den 2608 16 8 := by decide +kernel
private theorem r2335G164 : Budget r2335Packed 2335 r2335Den 2624 16 11 := by decide +kernel
private theorem r2335G165 : Budget r2335Packed 2335 r2335Den 2640 16 10 := by decide +kernel
private theorem r2335G166 : Budget r2335Packed 2335 r2335Den 2656 16 13 := by decide +kernel
private theorem r2335G167 : Budget r2335Packed 2335 r2335Den 2672 16 14 := by decide +kernel
private theorem r2335G168 : Budget r2335Packed 2335 r2335Den 2688 16 1 := by decide +kernel
private theorem r2335G169 : Budget r2335Packed 2335 r2335Den 2704 4 0 := by decide +kernel
private theorem r2335S2304N32 : Budget r2335Packed 2335 r2335Den 2304 32 51 := @join r2335Packed 2335 r2335Den 2304 16 16 12 39 r2335G144 r2335G145
private theorem r2335S2336N32 : Budget r2335Packed 2335 r2335Den 2336 32 20 := @join r2335Packed 2335 r2335Den 2336 16 16 11 9 r2335G146 r2335G147
private theorem r2335S2368N32 : Budget r2335Packed 2335 r2335Den 2368 32 9 := @join r2335Packed 2335 r2335Den 2368 16 16 6 3 r2335G148 r2335G149
private theorem r2335S2400N32 : Budget r2335Packed 2335 r2335Den 2400 32 5 := @join r2335Packed 2335 r2335Den 2400 16 16 3 2 r2335G150 r2335G151
private theorem r2335S2432N32 : Budget r2335Packed 2335 r2335Den 2432 32 5 := @join r2335Packed 2335 r2335Den 2432 16 16 3 2 r2335G152 r2335G153
private theorem r2335S2464N32 : Budget r2335Packed 2335 r2335Den 2464 32 4 := @join r2335Packed 2335 r2335Den 2464 16 16 2 2 r2335G154 r2335G155
private theorem r2335S2496N32 : Budget r2335Packed 2335 r2335Den 2496 32 6 := @join r2335Packed 2335 r2335Den 2496 16 16 3 3 r2335G156 r2335G157
private theorem r2335S2528N32 : Budget r2335Packed 2335 r2335Den 2528 32 9 := @join r2335Packed 2335 r2335Den 2528 16 16 4 5 r2335G158 r2335G159
private theorem r2335S2560N32 : Budget r2335Packed 2335 r2335Den 2560 32 9 := @join r2335Packed 2335 r2335Den 2560 16 16 6 3 r2335G160 r2335G161
private theorem r2335S2592N32 : Budget r2335Packed 2335 r2335Den 2592 32 13 := @join r2335Packed 2335 r2335Den 2592 16 16 5 8 r2335G162 r2335G163
private theorem r2335S2624N32 : Budget r2335Packed 2335 r2335Den 2624 32 21 := @join r2335Packed 2335 r2335Den 2624 16 16 11 10 r2335G164 r2335G165
private theorem r2335S2656N32 : Budget r2335Packed 2335 r2335Den 2656 32 27 := @join r2335Packed 2335 r2335Den 2656 16 16 13 14 r2335G166 r2335G167
private theorem r2335S2688N20 : Budget r2335Packed 2335 r2335Den 2688 20 1 := @join r2335Packed 2335 r2335Den 2688 16 4 1 0 r2335G168 r2335G169
private theorem r2335S2304N64 : Budget r2335Packed 2335 r2335Den 2304 64 71 := @join r2335Packed 2335 r2335Den 2304 32 32 51 20 r2335S2304N32 r2335S2336N32
private theorem r2335S2368N64 : Budget r2335Packed 2335 r2335Den 2368 64 14 := @join r2335Packed 2335 r2335Den 2368 32 32 9 5 r2335S2368N32 r2335S2400N32
private theorem r2335S2432N64 : Budget r2335Packed 2335 r2335Den 2432 64 9 := @join r2335Packed 2335 r2335Den 2432 32 32 5 4 r2335S2432N32 r2335S2464N32
private theorem r2335S2496N64 : Budget r2335Packed 2335 r2335Den 2496 64 15 := @join r2335Packed 2335 r2335Den 2496 32 32 6 9 r2335S2496N32 r2335S2528N32
private theorem r2335S2560N64 : Budget r2335Packed 2335 r2335Den 2560 64 22 := @join r2335Packed 2335 r2335Den 2560 32 32 9 13 r2335S2560N32 r2335S2592N32
private theorem r2335S2624N64 : Budget r2335Packed 2335 r2335Den 2624 64 48 := @join r2335Packed 2335 r2335Den 2624 32 32 21 27 r2335S2624N32 r2335S2656N32
private theorem r2335S2304N128 : Budget r2335Packed 2335 r2335Den 2304 128 85 := @join r2335Packed 2335 r2335Den 2304 64 64 71 14 r2335S2304N64 r2335S2368N64
private theorem r2335S2432N128 : Budget r2335Packed 2335 r2335Den 2432 128 24 := @join r2335Packed 2335 r2335Den 2432 64 64 9 15 r2335S2432N64 r2335S2496N64
private theorem r2335S2560N128 : Budget r2335Packed 2335 r2335Den 2560 128 70 := @join r2335Packed 2335 r2335Den 2560 64 64 22 48 r2335S2560N64 r2335S2624N64
private theorem r2335S2304N256 : Budget r2335Packed 2335 r2335Den 2304 256 109 := @join r2335Packed 2335 r2335Den 2304 128 128 85 24 r2335S2304N128 r2335S2432N128
private theorem r2335S2560N148 : Budget r2335Packed 2335 r2335Den 2560 148 71 := @join r2335Packed 2335 r2335Den 2560 128 20 70 1 r2335S2560N128 r2335S2688N20
private theorem r2335S2304N404 : Budget r2335Packed 2335 r2335Den 2304 404 180 := @join r2335Packed 2335 r2335Den 2304 256 148 109 71 r2335S2304N256 r2335S2560N148
theorem r2335Part3 : Budget r2335Packed 2335 r2335Den 2304 404 180 := r2335S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
