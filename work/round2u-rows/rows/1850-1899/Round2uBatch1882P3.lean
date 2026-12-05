import Round2uBatch1882Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1882G144 : Budget r1882Packed 1882 r1882Den 2304 16 1 := by decide +kernel
private theorem r1882G145 : Budget r1882Packed 1882 r1882Den 2320 16 1 := by decide +kernel
private theorem r1882G146 : Budget r1882Packed 1882 r1882Den 2336 16 1 := by decide +kernel
private theorem r1882G147 : Budget r1882Packed 1882 r1882Den 2352 16 1 := by decide +kernel
private theorem r1882G148 : Budget r1882Packed 1882 r1882Den 2368 16 1 := by decide +kernel
private theorem r1882G149 : Budget r1882Packed 1882 r1882Den 2384 16 1 := by decide +kernel
private theorem r1882G150 : Budget r1882Packed 1882 r1882Den 2400 16 1 := by decide +kernel
private theorem r1882G151 : Budget r1882Packed 1882 r1882Den 2416 16 1 := by decide +kernel
private theorem r1882G152 : Budget r1882Packed 1882 r1882Den 2432 16 1 := by decide +kernel
private theorem r1882G153 : Budget r1882Packed 1882 r1882Den 2448 16 1 := by decide +kernel
private theorem r1882G154 : Budget r1882Packed 1882 r1882Den 2464 16 1 := by decide +kernel
private theorem r1882G155 : Budget r1882Packed 1882 r1882Den 2480 16 1 := by decide +kernel
private theorem r1882G156 : Budget r1882Packed 1882 r1882Den 2496 16 1 := by decide +kernel
private theorem r1882G157 : Budget r1882Packed 1882 r1882Den 2512 16 1 := by decide +kernel
private theorem r1882G158 : Budget r1882Packed 1882 r1882Den 2528 16 1 := by decide +kernel
private theorem r1882G159 : Budget r1882Packed 1882 r1882Den 2544 16 1 := by decide +kernel
private theorem r1882G160 : Budget r1882Packed 1882 r1882Den 2560 16 1 := by decide +kernel
private theorem r1882G161 : Budget r1882Packed 1882 r1882Den 2576 16 1 := by decide +kernel
private theorem r1882G162 : Budget r1882Packed 1882 r1882Den 2592 16 1 := by decide +kernel
private theorem r1882G163 : Budget r1882Packed 1882 r1882Den 2608 16 1 := by decide +kernel
private theorem r1882G164 : Budget r1882Packed 1882 r1882Den 2624 16 1 := by decide +kernel
private theorem r1882G165 : Budget r1882Packed 1882 r1882Den 2640 16 1 := by decide +kernel
private theorem r1882G166 : Budget r1882Packed 1882 r1882Den 2656 16 1 := by decide +kernel
private theorem r1882G167 : Budget r1882Packed 1882 r1882Den 2672 16 1 := by decide +kernel
private theorem r1882G168 : Budget r1882Packed 1882 r1882Den 2688 16 1 := by decide +kernel
private theorem r1882G169 : Budget r1882Packed 1882 r1882Den 2704 4 0 := by decide +kernel
private theorem r1882S2304N32 : Budget r1882Packed 1882 r1882Den 2304 32 2 := @join r1882Packed 1882 r1882Den 2304 16 16 1 1 r1882G144 r1882G145
private theorem r1882S2336N32 : Budget r1882Packed 1882 r1882Den 2336 32 2 := @join r1882Packed 1882 r1882Den 2336 16 16 1 1 r1882G146 r1882G147
private theorem r1882S2368N32 : Budget r1882Packed 1882 r1882Den 2368 32 2 := @join r1882Packed 1882 r1882Den 2368 16 16 1 1 r1882G148 r1882G149
private theorem r1882S2400N32 : Budget r1882Packed 1882 r1882Den 2400 32 2 := @join r1882Packed 1882 r1882Den 2400 16 16 1 1 r1882G150 r1882G151
private theorem r1882S2432N32 : Budget r1882Packed 1882 r1882Den 2432 32 2 := @join r1882Packed 1882 r1882Den 2432 16 16 1 1 r1882G152 r1882G153
private theorem r1882S2464N32 : Budget r1882Packed 1882 r1882Den 2464 32 2 := @join r1882Packed 1882 r1882Den 2464 16 16 1 1 r1882G154 r1882G155
private theorem r1882S2496N32 : Budget r1882Packed 1882 r1882Den 2496 32 2 := @join r1882Packed 1882 r1882Den 2496 16 16 1 1 r1882G156 r1882G157
private theorem r1882S2528N32 : Budget r1882Packed 1882 r1882Den 2528 32 2 := @join r1882Packed 1882 r1882Den 2528 16 16 1 1 r1882G158 r1882G159
private theorem r1882S2560N32 : Budget r1882Packed 1882 r1882Den 2560 32 2 := @join r1882Packed 1882 r1882Den 2560 16 16 1 1 r1882G160 r1882G161
private theorem r1882S2592N32 : Budget r1882Packed 1882 r1882Den 2592 32 2 := @join r1882Packed 1882 r1882Den 2592 16 16 1 1 r1882G162 r1882G163
private theorem r1882S2624N32 : Budget r1882Packed 1882 r1882Den 2624 32 2 := @join r1882Packed 1882 r1882Den 2624 16 16 1 1 r1882G164 r1882G165
private theorem r1882S2656N32 : Budget r1882Packed 1882 r1882Den 2656 32 2 := @join r1882Packed 1882 r1882Den 2656 16 16 1 1 r1882G166 r1882G167
private theorem r1882S2688N20 : Budget r1882Packed 1882 r1882Den 2688 20 1 := @join r1882Packed 1882 r1882Den 2688 16 4 1 0 r1882G168 r1882G169
private theorem r1882S2304N64 : Budget r1882Packed 1882 r1882Den 2304 64 4 := @join r1882Packed 1882 r1882Den 2304 32 32 2 2 r1882S2304N32 r1882S2336N32
private theorem r1882S2368N64 : Budget r1882Packed 1882 r1882Den 2368 64 4 := @join r1882Packed 1882 r1882Den 2368 32 32 2 2 r1882S2368N32 r1882S2400N32
private theorem r1882S2432N64 : Budget r1882Packed 1882 r1882Den 2432 64 4 := @join r1882Packed 1882 r1882Den 2432 32 32 2 2 r1882S2432N32 r1882S2464N32
private theorem r1882S2496N64 : Budget r1882Packed 1882 r1882Den 2496 64 4 := @join r1882Packed 1882 r1882Den 2496 32 32 2 2 r1882S2496N32 r1882S2528N32
private theorem r1882S2560N64 : Budget r1882Packed 1882 r1882Den 2560 64 4 := @join r1882Packed 1882 r1882Den 2560 32 32 2 2 r1882S2560N32 r1882S2592N32
private theorem r1882S2624N64 : Budget r1882Packed 1882 r1882Den 2624 64 4 := @join r1882Packed 1882 r1882Den 2624 32 32 2 2 r1882S2624N32 r1882S2656N32
private theorem r1882S2304N128 : Budget r1882Packed 1882 r1882Den 2304 128 8 := @join r1882Packed 1882 r1882Den 2304 64 64 4 4 r1882S2304N64 r1882S2368N64
private theorem r1882S2432N128 : Budget r1882Packed 1882 r1882Den 2432 128 8 := @join r1882Packed 1882 r1882Den 2432 64 64 4 4 r1882S2432N64 r1882S2496N64
private theorem r1882S2560N128 : Budget r1882Packed 1882 r1882Den 2560 128 8 := @join r1882Packed 1882 r1882Den 2560 64 64 4 4 r1882S2560N64 r1882S2624N64
private theorem r1882S2304N256 : Budget r1882Packed 1882 r1882Den 2304 256 16 := @join r1882Packed 1882 r1882Den 2304 128 128 8 8 r1882S2304N128 r1882S2432N128
private theorem r1882S2560N148 : Budget r1882Packed 1882 r1882Den 2560 148 9 := @join r1882Packed 1882 r1882Den 2560 128 20 8 1 r1882S2560N128 r1882S2688N20
private theorem r1882S2304N404 : Budget r1882Packed 1882 r1882Den 2304 404 25 := @join r1882Packed 1882 r1882Den 2304 256 148 16 9 r1882S2304N256 r1882S2560N148
theorem r1882Part3 : Budget r1882Packed 1882 r1882Den 2304 404 25 := r1882S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
