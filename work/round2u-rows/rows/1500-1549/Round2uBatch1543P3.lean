import Round2uBatch1543Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1543G144 : Budget r1543Packed 1543 r1543Den 2304 16 1 := by decide +kernel
private theorem r1543G145 : Budget r1543Packed 1543 r1543Den 2320 16 1 := by decide +kernel
private theorem r1543G146 : Budget r1543Packed 1543 r1543Den 2336 16 1 := by decide +kernel
private theorem r1543G147 : Budget r1543Packed 1543 r1543Den 2352 16 1 := by decide +kernel
private theorem r1543G148 : Budget r1543Packed 1543 r1543Den 2368 16 1 := by decide +kernel
private theorem r1543G149 : Budget r1543Packed 1543 r1543Den 2384 16 1 := by decide +kernel
private theorem r1543G150 : Budget r1543Packed 1543 r1543Den 2400 16 1 := by decide +kernel
private theorem r1543G151 : Budget r1543Packed 1543 r1543Den 2416 16 1 := by decide +kernel
private theorem r1543G152 : Budget r1543Packed 1543 r1543Den 2432 16 1 := by decide +kernel
private theorem r1543G153 : Budget r1543Packed 1543 r1543Den 2448 16 1 := by decide +kernel
private theorem r1543G154 : Budget r1543Packed 1543 r1543Den 2464 16 1 := by decide +kernel
private theorem r1543G155 : Budget r1543Packed 1543 r1543Den 2480 16 1 := by decide +kernel
private theorem r1543G156 : Budget r1543Packed 1543 r1543Den 2496 16 1 := by decide +kernel
private theorem r1543G157 : Budget r1543Packed 1543 r1543Den 2512 16 1 := by decide +kernel
private theorem r1543G158 : Budget r1543Packed 1543 r1543Den 2528 16 1 := by decide +kernel
private theorem r1543G159 : Budget r1543Packed 1543 r1543Den 2544 16 1 := by decide +kernel
private theorem r1543G160 : Budget r1543Packed 1543 r1543Den 2560 16 1 := by decide +kernel
private theorem r1543G161 : Budget r1543Packed 1543 r1543Den 2576 16 1 := by decide +kernel
private theorem r1543G162 : Budget r1543Packed 1543 r1543Den 2592 16 1 := by decide +kernel
private theorem r1543G163 : Budget r1543Packed 1543 r1543Den 2608 16 1 := by decide +kernel
private theorem r1543G164 : Budget r1543Packed 1543 r1543Den 2624 16 1 := by decide +kernel
private theorem r1543G165 : Budget r1543Packed 1543 r1543Den 2640 16 1 := by decide +kernel
private theorem r1543G166 : Budget r1543Packed 1543 r1543Den 2656 16 1 := by decide +kernel
private theorem r1543G167 : Budget r1543Packed 1543 r1543Den 2672 16 1 := by decide +kernel
private theorem r1543G168 : Budget r1543Packed 1543 r1543Den 2688 16 1 := by decide +kernel
private theorem r1543G169 : Budget r1543Packed 1543 r1543Den 2704 4 0 := by decide +kernel
private theorem r1543S2304N32 : Budget r1543Packed 1543 r1543Den 2304 32 2 := @join r1543Packed 1543 r1543Den 2304 16 16 1 1 r1543G144 r1543G145
private theorem r1543S2336N32 : Budget r1543Packed 1543 r1543Den 2336 32 2 := @join r1543Packed 1543 r1543Den 2336 16 16 1 1 r1543G146 r1543G147
private theorem r1543S2368N32 : Budget r1543Packed 1543 r1543Den 2368 32 2 := @join r1543Packed 1543 r1543Den 2368 16 16 1 1 r1543G148 r1543G149
private theorem r1543S2400N32 : Budget r1543Packed 1543 r1543Den 2400 32 2 := @join r1543Packed 1543 r1543Den 2400 16 16 1 1 r1543G150 r1543G151
private theorem r1543S2432N32 : Budget r1543Packed 1543 r1543Den 2432 32 2 := @join r1543Packed 1543 r1543Den 2432 16 16 1 1 r1543G152 r1543G153
private theorem r1543S2464N32 : Budget r1543Packed 1543 r1543Den 2464 32 2 := @join r1543Packed 1543 r1543Den 2464 16 16 1 1 r1543G154 r1543G155
private theorem r1543S2496N32 : Budget r1543Packed 1543 r1543Den 2496 32 2 := @join r1543Packed 1543 r1543Den 2496 16 16 1 1 r1543G156 r1543G157
private theorem r1543S2528N32 : Budget r1543Packed 1543 r1543Den 2528 32 2 := @join r1543Packed 1543 r1543Den 2528 16 16 1 1 r1543G158 r1543G159
private theorem r1543S2560N32 : Budget r1543Packed 1543 r1543Den 2560 32 2 := @join r1543Packed 1543 r1543Den 2560 16 16 1 1 r1543G160 r1543G161
private theorem r1543S2592N32 : Budget r1543Packed 1543 r1543Den 2592 32 2 := @join r1543Packed 1543 r1543Den 2592 16 16 1 1 r1543G162 r1543G163
private theorem r1543S2624N32 : Budget r1543Packed 1543 r1543Den 2624 32 2 := @join r1543Packed 1543 r1543Den 2624 16 16 1 1 r1543G164 r1543G165
private theorem r1543S2656N32 : Budget r1543Packed 1543 r1543Den 2656 32 2 := @join r1543Packed 1543 r1543Den 2656 16 16 1 1 r1543G166 r1543G167
private theorem r1543S2688N20 : Budget r1543Packed 1543 r1543Den 2688 20 1 := @join r1543Packed 1543 r1543Den 2688 16 4 1 0 r1543G168 r1543G169
private theorem r1543S2304N64 : Budget r1543Packed 1543 r1543Den 2304 64 4 := @join r1543Packed 1543 r1543Den 2304 32 32 2 2 r1543S2304N32 r1543S2336N32
private theorem r1543S2368N64 : Budget r1543Packed 1543 r1543Den 2368 64 4 := @join r1543Packed 1543 r1543Den 2368 32 32 2 2 r1543S2368N32 r1543S2400N32
private theorem r1543S2432N64 : Budget r1543Packed 1543 r1543Den 2432 64 4 := @join r1543Packed 1543 r1543Den 2432 32 32 2 2 r1543S2432N32 r1543S2464N32
private theorem r1543S2496N64 : Budget r1543Packed 1543 r1543Den 2496 64 4 := @join r1543Packed 1543 r1543Den 2496 32 32 2 2 r1543S2496N32 r1543S2528N32
private theorem r1543S2560N64 : Budget r1543Packed 1543 r1543Den 2560 64 4 := @join r1543Packed 1543 r1543Den 2560 32 32 2 2 r1543S2560N32 r1543S2592N32
private theorem r1543S2624N64 : Budget r1543Packed 1543 r1543Den 2624 64 4 := @join r1543Packed 1543 r1543Den 2624 32 32 2 2 r1543S2624N32 r1543S2656N32
private theorem r1543S2304N128 : Budget r1543Packed 1543 r1543Den 2304 128 8 := @join r1543Packed 1543 r1543Den 2304 64 64 4 4 r1543S2304N64 r1543S2368N64
private theorem r1543S2432N128 : Budget r1543Packed 1543 r1543Den 2432 128 8 := @join r1543Packed 1543 r1543Den 2432 64 64 4 4 r1543S2432N64 r1543S2496N64
private theorem r1543S2560N128 : Budget r1543Packed 1543 r1543Den 2560 128 8 := @join r1543Packed 1543 r1543Den 2560 64 64 4 4 r1543S2560N64 r1543S2624N64
private theorem r1543S2304N256 : Budget r1543Packed 1543 r1543Den 2304 256 16 := @join r1543Packed 1543 r1543Den 2304 128 128 8 8 r1543S2304N128 r1543S2432N128
private theorem r1543S2560N148 : Budget r1543Packed 1543 r1543Den 2560 148 9 := @join r1543Packed 1543 r1543Den 2560 128 20 8 1 r1543S2560N128 r1543S2688N20
private theorem r1543S2304N404 : Budget r1543Packed 1543 r1543Den 2304 404 25 := @join r1543Packed 1543 r1543Den 2304 256 148 16 9 r1543S2304N256 r1543S2560N148
theorem r1543Part3 : Budget r1543Packed 1543 r1543Den 2304 404 25 := r1543S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
