import Round2uBatch2635Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2635G144 : Budget r2635Packed 2635 r2635Den 2304 16 1 := by decide +kernel
private theorem r2635G145 : Budget r2635Packed 2635 r2635Den 2320 16 1 := by decide +kernel
private theorem r2635G146 : Budget r2635Packed 2635 r2635Den 2336 16 1 := by decide +kernel
private theorem r2635G147 : Budget r2635Packed 2635 r2635Den 2352 16 1 := by decide +kernel
private theorem r2635G148 : Budget r2635Packed 2635 r2635Den 2368 16 1 := by decide +kernel
private theorem r2635G149 : Budget r2635Packed 2635 r2635Den 2384 16 22 := by decide +kernel
private theorem r2635G150 : Budget r2635Packed 2635 r2635Den 2400 16 13 := by decide +kernel
private theorem r2635G151 : Budget r2635Packed 2635 r2635Den 2416 16 10 := by decide +kernel
private theorem r2635G152 : Budget r2635Packed 2635 r2635Den 2432 16 12 := by decide +kernel
private theorem r2635G153 : Budget r2635Packed 2635 r2635Den 2448 16 12 := by decide +kernel
private theorem r2635G154 : Budget r2635Packed 2635 r2635Den 2464 16 6 := by decide +kernel
private theorem r2635G155 : Budget r2635Packed 2635 r2635Den 2480 16 5 := by decide +kernel
private theorem r2635G156 : Budget r2635Packed 2635 r2635Den 2496 16 6 := by decide +kernel
private theorem r2635G157 : Budget r2635Packed 2635 r2635Den 2512 16 11 := by decide +kernel
private theorem r2635G158 : Budget r2635Packed 2635 r2635Den 2528 16 9 := by decide +kernel
private theorem r2635G159 : Budget r2635Packed 2635 r2635Den 2544 16 25 := by decide +kernel
private theorem r2635G160 : Budget r2635Packed 2635 r2635Den 2560 16 40 := by decide +kernel
private theorem r2635G161 : Budget r2635Packed 2635 r2635Den 2576 16 114 := by decide +kernel
private theorem r2635G162 : Budget r2635Packed 2635 r2635Den 2592 16 103 := by decide +kernel
private theorem r2635G163 : Budget r2635Packed 2635 r2635Den 2608 16 113 := by decide +kernel
private theorem r2635G164 : Budget r2635Packed 2635 r2635Den 2624 16 140 := by decide +kernel
private theorem r2635G165 : Budget r2635Packed 2635 r2635Den 2640 16 45 := by decide +kernel
private theorem r2635G166 : Budget r2635Packed 2635 r2635Den 2656 16 79 := by decide +kernel
private theorem r2635G167 : Budget r2635Packed 2635 r2635Den 2672 16 43 := by decide +kernel
private theorem r2635G168 : Budget r2635Packed 2635 r2635Den 2688 16 2 := by decide +kernel
private theorem r2635G169 : Budget r2635Packed 2635 r2635Den 2704 4 0 := by decide +kernel
private theorem r2635S2304N32 : Budget r2635Packed 2635 r2635Den 2304 32 2 := @join r2635Packed 2635 r2635Den 2304 16 16 1 1 r2635G144 r2635G145
private theorem r2635S2336N32 : Budget r2635Packed 2635 r2635Den 2336 32 2 := @join r2635Packed 2635 r2635Den 2336 16 16 1 1 r2635G146 r2635G147
private theorem r2635S2368N32 : Budget r2635Packed 2635 r2635Den 2368 32 23 := @join r2635Packed 2635 r2635Den 2368 16 16 1 22 r2635G148 r2635G149
private theorem r2635S2400N32 : Budget r2635Packed 2635 r2635Den 2400 32 23 := @join r2635Packed 2635 r2635Den 2400 16 16 13 10 r2635G150 r2635G151
private theorem r2635S2432N32 : Budget r2635Packed 2635 r2635Den 2432 32 24 := @join r2635Packed 2635 r2635Den 2432 16 16 12 12 r2635G152 r2635G153
private theorem r2635S2464N32 : Budget r2635Packed 2635 r2635Den 2464 32 11 := @join r2635Packed 2635 r2635Den 2464 16 16 6 5 r2635G154 r2635G155
private theorem r2635S2496N32 : Budget r2635Packed 2635 r2635Den 2496 32 17 := @join r2635Packed 2635 r2635Den 2496 16 16 6 11 r2635G156 r2635G157
private theorem r2635S2528N32 : Budget r2635Packed 2635 r2635Den 2528 32 34 := @join r2635Packed 2635 r2635Den 2528 16 16 9 25 r2635G158 r2635G159
private theorem r2635S2560N32 : Budget r2635Packed 2635 r2635Den 2560 32 154 := @join r2635Packed 2635 r2635Den 2560 16 16 40 114 r2635G160 r2635G161
private theorem r2635S2592N32 : Budget r2635Packed 2635 r2635Den 2592 32 216 := @join r2635Packed 2635 r2635Den 2592 16 16 103 113 r2635G162 r2635G163
private theorem r2635S2624N32 : Budget r2635Packed 2635 r2635Den 2624 32 185 := @join r2635Packed 2635 r2635Den 2624 16 16 140 45 r2635G164 r2635G165
private theorem r2635S2656N32 : Budget r2635Packed 2635 r2635Den 2656 32 122 := @join r2635Packed 2635 r2635Den 2656 16 16 79 43 r2635G166 r2635G167
private theorem r2635S2688N20 : Budget r2635Packed 2635 r2635Den 2688 20 2 := @join r2635Packed 2635 r2635Den 2688 16 4 2 0 r2635G168 r2635G169
private theorem r2635S2304N64 : Budget r2635Packed 2635 r2635Den 2304 64 4 := @join r2635Packed 2635 r2635Den 2304 32 32 2 2 r2635S2304N32 r2635S2336N32
private theorem r2635S2368N64 : Budget r2635Packed 2635 r2635Den 2368 64 46 := @join r2635Packed 2635 r2635Den 2368 32 32 23 23 r2635S2368N32 r2635S2400N32
private theorem r2635S2432N64 : Budget r2635Packed 2635 r2635Den 2432 64 35 := @join r2635Packed 2635 r2635Den 2432 32 32 24 11 r2635S2432N32 r2635S2464N32
private theorem r2635S2496N64 : Budget r2635Packed 2635 r2635Den 2496 64 51 := @join r2635Packed 2635 r2635Den 2496 32 32 17 34 r2635S2496N32 r2635S2528N32
private theorem r2635S2560N64 : Budget r2635Packed 2635 r2635Den 2560 64 370 := @join r2635Packed 2635 r2635Den 2560 32 32 154 216 r2635S2560N32 r2635S2592N32
private theorem r2635S2624N64 : Budget r2635Packed 2635 r2635Den 2624 64 307 := @join r2635Packed 2635 r2635Den 2624 32 32 185 122 r2635S2624N32 r2635S2656N32
private theorem r2635S2304N128 : Budget r2635Packed 2635 r2635Den 2304 128 50 := @join r2635Packed 2635 r2635Den 2304 64 64 4 46 r2635S2304N64 r2635S2368N64
private theorem r2635S2432N128 : Budget r2635Packed 2635 r2635Den 2432 128 86 := @join r2635Packed 2635 r2635Den 2432 64 64 35 51 r2635S2432N64 r2635S2496N64
private theorem r2635S2560N128 : Budget r2635Packed 2635 r2635Den 2560 128 677 := @join r2635Packed 2635 r2635Den 2560 64 64 370 307 r2635S2560N64 r2635S2624N64
private theorem r2635S2304N256 : Budget r2635Packed 2635 r2635Den 2304 256 136 := @join r2635Packed 2635 r2635Den 2304 128 128 50 86 r2635S2304N128 r2635S2432N128
private theorem r2635S2560N148 : Budget r2635Packed 2635 r2635Den 2560 148 679 := @join r2635Packed 2635 r2635Den 2560 128 20 677 2 r2635S2560N128 r2635S2688N20
private theorem r2635S2304N404 : Budget r2635Packed 2635 r2635Den 2304 404 815 := @join r2635Packed 2635 r2635Den 2304 256 148 136 679 r2635S2304N256 r2635S2560N148
theorem r2635Part3 : Budget r2635Packed 2635 r2635Den 2304 404 815 := r2635S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
