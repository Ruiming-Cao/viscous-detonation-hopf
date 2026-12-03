import Round2uBatch0068Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0068G144 : Budget r0068Packed 68 r0068Den 2304 16 1 := by decide +kernel
private theorem r0068G145 : Budget r0068Packed 68 r0068Den 2320 16 1 := by decide +kernel
private theorem r0068G146 : Budget r0068Packed 68 r0068Den 2336 16 1 := by decide +kernel
private theorem r0068G147 : Budget r0068Packed 68 r0068Den 2352 16 1 := by decide +kernel
private theorem r0068G148 : Budget r0068Packed 68 r0068Den 2368 16 1 := by decide +kernel
private theorem r0068G149 : Budget r0068Packed 68 r0068Den 2384 16 1 := by decide +kernel
private theorem r0068G150 : Budget r0068Packed 68 r0068Den 2400 16 1 := by decide +kernel
private theorem r0068G151 : Budget r0068Packed 68 r0068Den 2416 16 1 := by decide +kernel
private theorem r0068G152 : Budget r0068Packed 68 r0068Den 2432 16 1 := by decide +kernel
private theorem r0068G153 : Budget r0068Packed 68 r0068Den 2448 16 1 := by decide +kernel
private theorem r0068G154 : Budget r0068Packed 68 r0068Den 2464 16 1 := by decide +kernel
private theorem r0068G155 : Budget r0068Packed 68 r0068Den 2480 16 1 := by decide +kernel
private theorem r0068G156 : Budget r0068Packed 68 r0068Den 2496 16 1 := by decide +kernel
private theorem r0068G157 : Budget r0068Packed 68 r0068Den 2512 16 1 := by decide +kernel
private theorem r0068G158 : Budget r0068Packed 68 r0068Den 2528 16 1 := by decide +kernel
private theorem r0068G159 : Budget r0068Packed 68 r0068Den 2544 16 1 := by decide +kernel
private theorem r0068G160 : Budget r0068Packed 68 r0068Den 2560 16 1 := by decide +kernel
private theorem r0068G161 : Budget r0068Packed 68 r0068Den 2576 16 1 := by decide +kernel
private theorem r0068G162 : Budget r0068Packed 68 r0068Den 2592 16 1 := by decide +kernel
private theorem r0068G163 : Budget r0068Packed 68 r0068Den 2608 16 1 := by decide +kernel
private theorem r0068G164 : Budget r0068Packed 68 r0068Den 2624 16 1 := by decide +kernel
private theorem r0068G165 : Budget r0068Packed 68 r0068Den 2640 16 1 := by decide +kernel
private theorem r0068G166 : Budget r0068Packed 68 r0068Den 2656 16 1 := by decide +kernel
private theorem r0068G167 : Budget r0068Packed 68 r0068Den 2672 16 1 := by decide +kernel
private theorem r0068G168 : Budget r0068Packed 68 r0068Den 2688 16 1 := by decide +kernel
private theorem r0068G169 : Budget r0068Packed 68 r0068Den 2704 4 0 := by decide +kernel
private theorem r0068S2304N32 : Budget r0068Packed 68 r0068Den 2304 32 2 := @join r0068Packed 68 r0068Den 2304 16 16 1 1 r0068G144 r0068G145
private theorem r0068S2336N32 : Budget r0068Packed 68 r0068Den 2336 32 2 := @join r0068Packed 68 r0068Den 2336 16 16 1 1 r0068G146 r0068G147
private theorem r0068S2368N32 : Budget r0068Packed 68 r0068Den 2368 32 2 := @join r0068Packed 68 r0068Den 2368 16 16 1 1 r0068G148 r0068G149
private theorem r0068S2400N32 : Budget r0068Packed 68 r0068Den 2400 32 2 := @join r0068Packed 68 r0068Den 2400 16 16 1 1 r0068G150 r0068G151
private theorem r0068S2432N32 : Budget r0068Packed 68 r0068Den 2432 32 2 := @join r0068Packed 68 r0068Den 2432 16 16 1 1 r0068G152 r0068G153
private theorem r0068S2464N32 : Budget r0068Packed 68 r0068Den 2464 32 2 := @join r0068Packed 68 r0068Den 2464 16 16 1 1 r0068G154 r0068G155
private theorem r0068S2496N32 : Budget r0068Packed 68 r0068Den 2496 32 2 := @join r0068Packed 68 r0068Den 2496 16 16 1 1 r0068G156 r0068G157
private theorem r0068S2528N32 : Budget r0068Packed 68 r0068Den 2528 32 2 := @join r0068Packed 68 r0068Den 2528 16 16 1 1 r0068G158 r0068G159
private theorem r0068S2560N32 : Budget r0068Packed 68 r0068Den 2560 32 2 := @join r0068Packed 68 r0068Den 2560 16 16 1 1 r0068G160 r0068G161
private theorem r0068S2592N32 : Budget r0068Packed 68 r0068Den 2592 32 2 := @join r0068Packed 68 r0068Den 2592 16 16 1 1 r0068G162 r0068G163
private theorem r0068S2624N32 : Budget r0068Packed 68 r0068Den 2624 32 2 := @join r0068Packed 68 r0068Den 2624 16 16 1 1 r0068G164 r0068G165
private theorem r0068S2656N32 : Budget r0068Packed 68 r0068Den 2656 32 2 := @join r0068Packed 68 r0068Den 2656 16 16 1 1 r0068G166 r0068G167
private theorem r0068S2688N20 : Budget r0068Packed 68 r0068Den 2688 20 1 := @join r0068Packed 68 r0068Den 2688 16 4 1 0 r0068G168 r0068G169
private theorem r0068S2304N64 : Budget r0068Packed 68 r0068Den 2304 64 4 := @join r0068Packed 68 r0068Den 2304 32 32 2 2 r0068S2304N32 r0068S2336N32
private theorem r0068S2368N64 : Budget r0068Packed 68 r0068Den 2368 64 4 := @join r0068Packed 68 r0068Den 2368 32 32 2 2 r0068S2368N32 r0068S2400N32
private theorem r0068S2432N64 : Budget r0068Packed 68 r0068Den 2432 64 4 := @join r0068Packed 68 r0068Den 2432 32 32 2 2 r0068S2432N32 r0068S2464N32
private theorem r0068S2496N64 : Budget r0068Packed 68 r0068Den 2496 64 4 := @join r0068Packed 68 r0068Den 2496 32 32 2 2 r0068S2496N32 r0068S2528N32
private theorem r0068S2560N64 : Budget r0068Packed 68 r0068Den 2560 64 4 := @join r0068Packed 68 r0068Den 2560 32 32 2 2 r0068S2560N32 r0068S2592N32
private theorem r0068S2624N64 : Budget r0068Packed 68 r0068Den 2624 64 4 := @join r0068Packed 68 r0068Den 2624 32 32 2 2 r0068S2624N32 r0068S2656N32
private theorem r0068S2304N128 : Budget r0068Packed 68 r0068Den 2304 128 8 := @join r0068Packed 68 r0068Den 2304 64 64 4 4 r0068S2304N64 r0068S2368N64
private theorem r0068S2432N128 : Budget r0068Packed 68 r0068Den 2432 128 8 := @join r0068Packed 68 r0068Den 2432 64 64 4 4 r0068S2432N64 r0068S2496N64
private theorem r0068S2560N128 : Budget r0068Packed 68 r0068Den 2560 128 8 := @join r0068Packed 68 r0068Den 2560 64 64 4 4 r0068S2560N64 r0068S2624N64
private theorem r0068S2304N256 : Budget r0068Packed 68 r0068Den 2304 256 16 := @join r0068Packed 68 r0068Den 2304 128 128 8 8 r0068S2304N128 r0068S2432N128
private theorem r0068S2560N148 : Budget r0068Packed 68 r0068Den 2560 148 9 := @join r0068Packed 68 r0068Den 2560 128 20 8 1 r0068S2560N128 r0068S2688N20
private theorem r0068S2304N404 : Budget r0068Packed 68 r0068Den 2304 404 25 := @join r0068Packed 68 r0068Den 2304 256 148 16 9 r0068S2304N256 r0068S2560N148
theorem r0068Part3 : Budget r0068Packed 68 r0068Den 2304 404 25 := r0068S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
