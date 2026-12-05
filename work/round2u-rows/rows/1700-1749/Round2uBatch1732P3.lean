import Round2uBatch1732Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1732G144 : Budget r1732Packed 1732 r1732Den 2304 16 1 := by decide +kernel
private theorem r1732G145 : Budget r1732Packed 1732 r1732Den 2320 16 1 := by decide +kernel
private theorem r1732G146 : Budget r1732Packed 1732 r1732Den 2336 16 1 := by decide +kernel
private theorem r1732G147 : Budget r1732Packed 1732 r1732Den 2352 16 1 := by decide +kernel
private theorem r1732G148 : Budget r1732Packed 1732 r1732Den 2368 16 1 := by decide +kernel
private theorem r1732G149 : Budget r1732Packed 1732 r1732Den 2384 16 1 := by decide +kernel
private theorem r1732G150 : Budget r1732Packed 1732 r1732Den 2400 16 1 := by decide +kernel
private theorem r1732G151 : Budget r1732Packed 1732 r1732Den 2416 16 1 := by decide +kernel
private theorem r1732G152 : Budget r1732Packed 1732 r1732Den 2432 16 1 := by decide +kernel
private theorem r1732G153 : Budget r1732Packed 1732 r1732Den 2448 16 1 := by decide +kernel
private theorem r1732G154 : Budget r1732Packed 1732 r1732Den 2464 16 1 := by decide +kernel
private theorem r1732G155 : Budget r1732Packed 1732 r1732Den 2480 16 1 := by decide +kernel
private theorem r1732G156 : Budget r1732Packed 1732 r1732Den 2496 16 1 := by decide +kernel
private theorem r1732G157 : Budget r1732Packed 1732 r1732Den 2512 16 1 := by decide +kernel
private theorem r1732G158 : Budget r1732Packed 1732 r1732Den 2528 16 1 := by decide +kernel
private theorem r1732G159 : Budget r1732Packed 1732 r1732Den 2544 16 1 := by decide +kernel
private theorem r1732G160 : Budget r1732Packed 1732 r1732Den 2560 16 1 := by decide +kernel
private theorem r1732G161 : Budget r1732Packed 1732 r1732Den 2576 16 1 := by decide +kernel
private theorem r1732G162 : Budget r1732Packed 1732 r1732Den 2592 16 1 := by decide +kernel
private theorem r1732G163 : Budget r1732Packed 1732 r1732Den 2608 16 1 := by decide +kernel
private theorem r1732G164 : Budget r1732Packed 1732 r1732Den 2624 16 1 := by decide +kernel
private theorem r1732G165 : Budget r1732Packed 1732 r1732Den 2640 16 1 := by decide +kernel
private theorem r1732G166 : Budget r1732Packed 1732 r1732Den 2656 16 1 := by decide +kernel
private theorem r1732G167 : Budget r1732Packed 1732 r1732Den 2672 16 1 := by decide +kernel
private theorem r1732G168 : Budget r1732Packed 1732 r1732Den 2688 16 1 := by decide +kernel
private theorem r1732G169 : Budget r1732Packed 1732 r1732Den 2704 4 0 := by decide +kernel
private theorem r1732S2304N32 : Budget r1732Packed 1732 r1732Den 2304 32 2 := @join r1732Packed 1732 r1732Den 2304 16 16 1 1 r1732G144 r1732G145
private theorem r1732S2336N32 : Budget r1732Packed 1732 r1732Den 2336 32 2 := @join r1732Packed 1732 r1732Den 2336 16 16 1 1 r1732G146 r1732G147
private theorem r1732S2368N32 : Budget r1732Packed 1732 r1732Den 2368 32 2 := @join r1732Packed 1732 r1732Den 2368 16 16 1 1 r1732G148 r1732G149
private theorem r1732S2400N32 : Budget r1732Packed 1732 r1732Den 2400 32 2 := @join r1732Packed 1732 r1732Den 2400 16 16 1 1 r1732G150 r1732G151
private theorem r1732S2432N32 : Budget r1732Packed 1732 r1732Den 2432 32 2 := @join r1732Packed 1732 r1732Den 2432 16 16 1 1 r1732G152 r1732G153
private theorem r1732S2464N32 : Budget r1732Packed 1732 r1732Den 2464 32 2 := @join r1732Packed 1732 r1732Den 2464 16 16 1 1 r1732G154 r1732G155
private theorem r1732S2496N32 : Budget r1732Packed 1732 r1732Den 2496 32 2 := @join r1732Packed 1732 r1732Den 2496 16 16 1 1 r1732G156 r1732G157
private theorem r1732S2528N32 : Budget r1732Packed 1732 r1732Den 2528 32 2 := @join r1732Packed 1732 r1732Den 2528 16 16 1 1 r1732G158 r1732G159
private theorem r1732S2560N32 : Budget r1732Packed 1732 r1732Den 2560 32 2 := @join r1732Packed 1732 r1732Den 2560 16 16 1 1 r1732G160 r1732G161
private theorem r1732S2592N32 : Budget r1732Packed 1732 r1732Den 2592 32 2 := @join r1732Packed 1732 r1732Den 2592 16 16 1 1 r1732G162 r1732G163
private theorem r1732S2624N32 : Budget r1732Packed 1732 r1732Den 2624 32 2 := @join r1732Packed 1732 r1732Den 2624 16 16 1 1 r1732G164 r1732G165
private theorem r1732S2656N32 : Budget r1732Packed 1732 r1732Den 2656 32 2 := @join r1732Packed 1732 r1732Den 2656 16 16 1 1 r1732G166 r1732G167
private theorem r1732S2688N20 : Budget r1732Packed 1732 r1732Den 2688 20 1 := @join r1732Packed 1732 r1732Den 2688 16 4 1 0 r1732G168 r1732G169
private theorem r1732S2304N64 : Budget r1732Packed 1732 r1732Den 2304 64 4 := @join r1732Packed 1732 r1732Den 2304 32 32 2 2 r1732S2304N32 r1732S2336N32
private theorem r1732S2368N64 : Budget r1732Packed 1732 r1732Den 2368 64 4 := @join r1732Packed 1732 r1732Den 2368 32 32 2 2 r1732S2368N32 r1732S2400N32
private theorem r1732S2432N64 : Budget r1732Packed 1732 r1732Den 2432 64 4 := @join r1732Packed 1732 r1732Den 2432 32 32 2 2 r1732S2432N32 r1732S2464N32
private theorem r1732S2496N64 : Budget r1732Packed 1732 r1732Den 2496 64 4 := @join r1732Packed 1732 r1732Den 2496 32 32 2 2 r1732S2496N32 r1732S2528N32
private theorem r1732S2560N64 : Budget r1732Packed 1732 r1732Den 2560 64 4 := @join r1732Packed 1732 r1732Den 2560 32 32 2 2 r1732S2560N32 r1732S2592N32
private theorem r1732S2624N64 : Budget r1732Packed 1732 r1732Den 2624 64 4 := @join r1732Packed 1732 r1732Den 2624 32 32 2 2 r1732S2624N32 r1732S2656N32
private theorem r1732S2304N128 : Budget r1732Packed 1732 r1732Den 2304 128 8 := @join r1732Packed 1732 r1732Den 2304 64 64 4 4 r1732S2304N64 r1732S2368N64
private theorem r1732S2432N128 : Budget r1732Packed 1732 r1732Den 2432 128 8 := @join r1732Packed 1732 r1732Den 2432 64 64 4 4 r1732S2432N64 r1732S2496N64
private theorem r1732S2560N128 : Budget r1732Packed 1732 r1732Den 2560 128 8 := @join r1732Packed 1732 r1732Den 2560 64 64 4 4 r1732S2560N64 r1732S2624N64
private theorem r1732S2304N256 : Budget r1732Packed 1732 r1732Den 2304 256 16 := @join r1732Packed 1732 r1732Den 2304 128 128 8 8 r1732S2304N128 r1732S2432N128
private theorem r1732S2560N148 : Budget r1732Packed 1732 r1732Den 2560 148 9 := @join r1732Packed 1732 r1732Den 2560 128 20 8 1 r1732S2560N128 r1732S2688N20
private theorem r1732S2304N404 : Budget r1732Packed 1732 r1732Den 2304 404 25 := @join r1732Packed 1732 r1732Den 2304 256 148 16 9 r1732S2304N256 r1732S2560N148
theorem r1732Part3 : Budget r1732Packed 1732 r1732Den 2304 404 25 := r1732S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
