import Round2uBatch1635Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1635G144 : Budget r1635Packed 1635 r1635Den 2304 16 1 := by decide +kernel
private theorem r1635G145 : Budget r1635Packed 1635 r1635Den 2320 16 1 := by decide +kernel
private theorem r1635G146 : Budget r1635Packed 1635 r1635Den 2336 16 1 := by decide +kernel
private theorem r1635G147 : Budget r1635Packed 1635 r1635Den 2352 16 1 := by decide +kernel
private theorem r1635G148 : Budget r1635Packed 1635 r1635Den 2368 16 1 := by decide +kernel
private theorem r1635G149 : Budget r1635Packed 1635 r1635Den 2384 16 1 := by decide +kernel
private theorem r1635G150 : Budget r1635Packed 1635 r1635Den 2400 16 1 := by decide +kernel
private theorem r1635G151 : Budget r1635Packed 1635 r1635Den 2416 16 1 := by decide +kernel
private theorem r1635G152 : Budget r1635Packed 1635 r1635Den 2432 16 1 := by decide +kernel
private theorem r1635G153 : Budget r1635Packed 1635 r1635Den 2448 16 1 := by decide +kernel
private theorem r1635G154 : Budget r1635Packed 1635 r1635Den 2464 16 1 := by decide +kernel
private theorem r1635G155 : Budget r1635Packed 1635 r1635Den 2480 16 1 := by decide +kernel
private theorem r1635G156 : Budget r1635Packed 1635 r1635Den 2496 16 1 := by decide +kernel
private theorem r1635G157 : Budget r1635Packed 1635 r1635Den 2512 16 1 := by decide +kernel
private theorem r1635G158 : Budget r1635Packed 1635 r1635Den 2528 16 1 := by decide +kernel
private theorem r1635G159 : Budget r1635Packed 1635 r1635Den 2544 16 1 := by decide +kernel
private theorem r1635G160 : Budget r1635Packed 1635 r1635Den 2560 16 1 := by decide +kernel
private theorem r1635G161 : Budget r1635Packed 1635 r1635Den 2576 16 1 := by decide +kernel
private theorem r1635G162 : Budget r1635Packed 1635 r1635Den 2592 16 1 := by decide +kernel
private theorem r1635G163 : Budget r1635Packed 1635 r1635Den 2608 16 1 := by decide +kernel
private theorem r1635G164 : Budget r1635Packed 1635 r1635Den 2624 16 1 := by decide +kernel
private theorem r1635G165 : Budget r1635Packed 1635 r1635Den 2640 16 1 := by decide +kernel
private theorem r1635G166 : Budget r1635Packed 1635 r1635Den 2656 16 1 := by decide +kernel
private theorem r1635G167 : Budget r1635Packed 1635 r1635Den 2672 16 1 := by decide +kernel
private theorem r1635G168 : Budget r1635Packed 1635 r1635Den 2688 16 1 := by decide +kernel
private theorem r1635G169 : Budget r1635Packed 1635 r1635Den 2704 4 0 := by decide +kernel
private theorem r1635S2304N32 : Budget r1635Packed 1635 r1635Den 2304 32 2 := @join r1635Packed 1635 r1635Den 2304 16 16 1 1 r1635G144 r1635G145
private theorem r1635S2336N32 : Budget r1635Packed 1635 r1635Den 2336 32 2 := @join r1635Packed 1635 r1635Den 2336 16 16 1 1 r1635G146 r1635G147
private theorem r1635S2368N32 : Budget r1635Packed 1635 r1635Den 2368 32 2 := @join r1635Packed 1635 r1635Den 2368 16 16 1 1 r1635G148 r1635G149
private theorem r1635S2400N32 : Budget r1635Packed 1635 r1635Den 2400 32 2 := @join r1635Packed 1635 r1635Den 2400 16 16 1 1 r1635G150 r1635G151
private theorem r1635S2432N32 : Budget r1635Packed 1635 r1635Den 2432 32 2 := @join r1635Packed 1635 r1635Den 2432 16 16 1 1 r1635G152 r1635G153
private theorem r1635S2464N32 : Budget r1635Packed 1635 r1635Den 2464 32 2 := @join r1635Packed 1635 r1635Den 2464 16 16 1 1 r1635G154 r1635G155
private theorem r1635S2496N32 : Budget r1635Packed 1635 r1635Den 2496 32 2 := @join r1635Packed 1635 r1635Den 2496 16 16 1 1 r1635G156 r1635G157
private theorem r1635S2528N32 : Budget r1635Packed 1635 r1635Den 2528 32 2 := @join r1635Packed 1635 r1635Den 2528 16 16 1 1 r1635G158 r1635G159
private theorem r1635S2560N32 : Budget r1635Packed 1635 r1635Den 2560 32 2 := @join r1635Packed 1635 r1635Den 2560 16 16 1 1 r1635G160 r1635G161
private theorem r1635S2592N32 : Budget r1635Packed 1635 r1635Den 2592 32 2 := @join r1635Packed 1635 r1635Den 2592 16 16 1 1 r1635G162 r1635G163
private theorem r1635S2624N32 : Budget r1635Packed 1635 r1635Den 2624 32 2 := @join r1635Packed 1635 r1635Den 2624 16 16 1 1 r1635G164 r1635G165
private theorem r1635S2656N32 : Budget r1635Packed 1635 r1635Den 2656 32 2 := @join r1635Packed 1635 r1635Den 2656 16 16 1 1 r1635G166 r1635G167
private theorem r1635S2688N20 : Budget r1635Packed 1635 r1635Den 2688 20 1 := @join r1635Packed 1635 r1635Den 2688 16 4 1 0 r1635G168 r1635G169
private theorem r1635S2304N64 : Budget r1635Packed 1635 r1635Den 2304 64 4 := @join r1635Packed 1635 r1635Den 2304 32 32 2 2 r1635S2304N32 r1635S2336N32
private theorem r1635S2368N64 : Budget r1635Packed 1635 r1635Den 2368 64 4 := @join r1635Packed 1635 r1635Den 2368 32 32 2 2 r1635S2368N32 r1635S2400N32
private theorem r1635S2432N64 : Budget r1635Packed 1635 r1635Den 2432 64 4 := @join r1635Packed 1635 r1635Den 2432 32 32 2 2 r1635S2432N32 r1635S2464N32
private theorem r1635S2496N64 : Budget r1635Packed 1635 r1635Den 2496 64 4 := @join r1635Packed 1635 r1635Den 2496 32 32 2 2 r1635S2496N32 r1635S2528N32
private theorem r1635S2560N64 : Budget r1635Packed 1635 r1635Den 2560 64 4 := @join r1635Packed 1635 r1635Den 2560 32 32 2 2 r1635S2560N32 r1635S2592N32
private theorem r1635S2624N64 : Budget r1635Packed 1635 r1635Den 2624 64 4 := @join r1635Packed 1635 r1635Den 2624 32 32 2 2 r1635S2624N32 r1635S2656N32
private theorem r1635S2304N128 : Budget r1635Packed 1635 r1635Den 2304 128 8 := @join r1635Packed 1635 r1635Den 2304 64 64 4 4 r1635S2304N64 r1635S2368N64
private theorem r1635S2432N128 : Budget r1635Packed 1635 r1635Den 2432 128 8 := @join r1635Packed 1635 r1635Den 2432 64 64 4 4 r1635S2432N64 r1635S2496N64
private theorem r1635S2560N128 : Budget r1635Packed 1635 r1635Den 2560 128 8 := @join r1635Packed 1635 r1635Den 2560 64 64 4 4 r1635S2560N64 r1635S2624N64
private theorem r1635S2304N256 : Budget r1635Packed 1635 r1635Den 2304 256 16 := @join r1635Packed 1635 r1635Den 2304 128 128 8 8 r1635S2304N128 r1635S2432N128
private theorem r1635S2560N148 : Budget r1635Packed 1635 r1635Den 2560 148 9 := @join r1635Packed 1635 r1635Den 2560 128 20 8 1 r1635S2560N128 r1635S2688N20
private theorem r1635S2304N404 : Budget r1635Packed 1635 r1635Den 2304 404 25 := @join r1635Packed 1635 r1635Den 2304 256 148 16 9 r1635S2304N256 r1635S2560N148
theorem r1635Part3 : Budget r1635Packed 1635 r1635Den 2304 404 25 := r1635S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
