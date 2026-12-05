import Round2uBatch1690Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1690G144 : Budget r1690Packed 1690 r1690Den 2304 16 1 := by decide +kernel
private theorem r1690G145 : Budget r1690Packed 1690 r1690Den 2320 16 1 := by decide +kernel
private theorem r1690G146 : Budget r1690Packed 1690 r1690Den 2336 16 1 := by decide +kernel
private theorem r1690G147 : Budget r1690Packed 1690 r1690Den 2352 16 1 := by decide +kernel
private theorem r1690G148 : Budget r1690Packed 1690 r1690Den 2368 16 1 := by decide +kernel
private theorem r1690G149 : Budget r1690Packed 1690 r1690Den 2384 16 1 := by decide +kernel
private theorem r1690G150 : Budget r1690Packed 1690 r1690Den 2400 16 1 := by decide +kernel
private theorem r1690G151 : Budget r1690Packed 1690 r1690Den 2416 16 1 := by decide +kernel
private theorem r1690G152 : Budget r1690Packed 1690 r1690Den 2432 16 1 := by decide +kernel
private theorem r1690G153 : Budget r1690Packed 1690 r1690Den 2448 16 1 := by decide +kernel
private theorem r1690G154 : Budget r1690Packed 1690 r1690Den 2464 16 1 := by decide +kernel
private theorem r1690G155 : Budget r1690Packed 1690 r1690Den 2480 16 1 := by decide +kernel
private theorem r1690G156 : Budget r1690Packed 1690 r1690Den 2496 16 1 := by decide +kernel
private theorem r1690G157 : Budget r1690Packed 1690 r1690Den 2512 16 1 := by decide +kernel
private theorem r1690G158 : Budget r1690Packed 1690 r1690Den 2528 16 1 := by decide +kernel
private theorem r1690G159 : Budget r1690Packed 1690 r1690Den 2544 16 1 := by decide +kernel
private theorem r1690G160 : Budget r1690Packed 1690 r1690Den 2560 16 1 := by decide +kernel
private theorem r1690G161 : Budget r1690Packed 1690 r1690Den 2576 16 1 := by decide +kernel
private theorem r1690G162 : Budget r1690Packed 1690 r1690Den 2592 16 1 := by decide +kernel
private theorem r1690G163 : Budget r1690Packed 1690 r1690Den 2608 16 1 := by decide +kernel
private theorem r1690G164 : Budget r1690Packed 1690 r1690Den 2624 16 1 := by decide +kernel
private theorem r1690G165 : Budget r1690Packed 1690 r1690Den 2640 16 1 := by decide +kernel
private theorem r1690G166 : Budget r1690Packed 1690 r1690Den 2656 16 1 := by decide +kernel
private theorem r1690G167 : Budget r1690Packed 1690 r1690Den 2672 16 1 := by decide +kernel
private theorem r1690G168 : Budget r1690Packed 1690 r1690Den 2688 16 1 := by decide +kernel
private theorem r1690G169 : Budget r1690Packed 1690 r1690Den 2704 4 0 := by decide +kernel
private theorem r1690S2304N32 : Budget r1690Packed 1690 r1690Den 2304 32 2 := @join r1690Packed 1690 r1690Den 2304 16 16 1 1 r1690G144 r1690G145
private theorem r1690S2336N32 : Budget r1690Packed 1690 r1690Den 2336 32 2 := @join r1690Packed 1690 r1690Den 2336 16 16 1 1 r1690G146 r1690G147
private theorem r1690S2368N32 : Budget r1690Packed 1690 r1690Den 2368 32 2 := @join r1690Packed 1690 r1690Den 2368 16 16 1 1 r1690G148 r1690G149
private theorem r1690S2400N32 : Budget r1690Packed 1690 r1690Den 2400 32 2 := @join r1690Packed 1690 r1690Den 2400 16 16 1 1 r1690G150 r1690G151
private theorem r1690S2432N32 : Budget r1690Packed 1690 r1690Den 2432 32 2 := @join r1690Packed 1690 r1690Den 2432 16 16 1 1 r1690G152 r1690G153
private theorem r1690S2464N32 : Budget r1690Packed 1690 r1690Den 2464 32 2 := @join r1690Packed 1690 r1690Den 2464 16 16 1 1 r1690G154 r1690G155
private theorem r1690S2496N32 : Budget r1690Packed 1690 r1690Den 2496 32 2 := @join r1690Packed 1690 r1690Den 2496 16 16 1 1 r1690G156 r1690G157
private theorem r1690S2528N32 : Budget r1690Packed 1690 r1690Den 2528 32 2 := @join r1690Packed 1690 r1690Den 2528 16 16 1 1 r1690G158 r1690G159
private theorem r1690S2560N32 : Budget r1690Packed 1690 r1690Den 2560 32 2 := @join r1690Packed 1690 r1690Den 2560 16 16 1 1 r1690G160 r1690G161
private theorem r1690S2592N32 : Budget r1690Packed 1690 r1690Den 2592 32 2 := @join r1690Packed 1690 r1690Den 2592 16 16 1 1 r1690G162 r1690G163
private theorem r1690S2624N32 : Budget r1690Packed 1690 r1690Den 2624 32 2 := @join r1690Packed 1690 r1690Den 2624 16 16 1 1 r1690G164 r1690G165
private theorem r1690S2656N32 : Budget r1690Packed 1690 r1690Den 2656 32 2 := @join r1690Packed 1690 r1690Den 2656 16 16 1 1 r1690G166 r1690G167
private theorem r1690S2688N20 : Budget r1690Packed 1690 r1690Den 2688 20 1 := @join r1690Packed 1690 r1690Den 2688 16 4 1 0 r1690G168 r1690G169
private theorem r1690S2304N64 : Budget r1690Packed 1690 r1690Den 2304 64 4 := @join r1690Packed 1690 r1690Den 2304 32 32 2 2 r1690S2304N32 r1690S2336N32
private theorem r1690S2368N64 : Budget r1690Packed 1690 r1690Den 2368 64 4 := @join r1690Packed 1690 r1690Den 2368 32 32 2 2 r1690S2368N32 r1690S2400N32
private theorem r1690S2432N64 : Budget r1690Packed 1690 r1690Den 2432 64 4 := @join r1690Packed 1690 r1690Den 2432 32 32 2 2 r1690S2432N32 r1690S2464N32
private theorem r1690S2496N64 : Budget r1690Packed 1690 r1690Den 2496 64 4 := @join r1690Packed 1690 r1690Den 2496 32 32 2 2 r1690S2496N32 r1690S2528N32
private theorem r1690S2560N64 : Budget r1690Packed 1690 r1690Den 2560 64 4 := @join r1690Packed 1690 r1690Den 2560 32 32 2 2 r1690S2560N32 r1690S2592N32
private theorem r1690S2624N64 : Budget r1690Packed 1690 r1690Den 2624 64 4 := @join r1690Packed 1690 r1690Den 2624 32 32 2 2 r1690S2624N32 r1690S2656N32
private theorem r1690S2304N128 : Budget r1690Packed 1690 r1690Den 2304 128 8 := @join r1690Packed 1690 r1690Den 2304 64 64 4 4 r1690S2304N64 r1690S2368N64
private theorem r1690S2432N128 : Budget r1690Packed 1690 r1690Den 2432 128 8 := @join r1690Packed 1690 r1690Den 2432 64 64 4 4 r1690S2432N64 r1690S2496N64
private theorem r1690S2560N128 : Budget r1690Packed 1690 r1690Den 2560 128 8 := @join r1690Packed 1690 r1690Den 2560 64 64 4 4 r1690S2560N64 r1690S2624N64
private theorem r1690S2304N256 : Budget r1690Packed 1690 r1690Den 2304 256 16 := @join r1690Packed 1690 r1690Den 2304 128 128 8 8 r1690S2304N128 r1690S2432N128
private theorem r1690S2560N148 : Budget r1690Packed 1690 r1690Den 2560 148 9 := @join r1690Packed 1690 r1690Den 2560 128 20 8 1 r1690S2560N128 r1690S2688N20
private theorem r1690S2304N404 : Budget r1690Packed 1690 r1690Den 2304 404 25 := @join r1690Packed 1690 r1690Den 2304 256 148 16 9 r1690S2304N256 r1690S2560N148
theorem r1690Part3 : Budget r1690Packed 1690 r1690Den 2304 404 25 := r1690S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
