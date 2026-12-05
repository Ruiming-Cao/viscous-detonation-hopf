import Round2uBatch1984Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1984G144 : Budget r1984Packed 1984 r1984Den 2304 16 1 := by decide +kernel
private theorem r1984G145 : Budget r1984Packed 1984 r1984Den 2320 16 1 := by decide +kernel
private theorem r1984G146 : Budget r1984Packed 1984 r1984Den 2336 16 1 := by decide +kernel
private theorem r1984G147 : Budget r1984Packed 1984 r1984Den 2352 16 1 := by decide +kernel
private theorem r1984G148 : Budget r1984Packed 1984 r1984Den 2368 16 1 := by decide +kernel
private theorem r1984G149 : Budget r1984Packed 1984 r1984Den 2384 16 1 := by decide +kernel
private theorem r1984G150 : Budget r1984Packed 1984 r1984Den 2400 16 1 := by decide +kernel
private theorem r1984G151 : Budget r1984Packed 1984 r1984Den 2416 16 1 := by decide +kernel
private theorem r1984G152 : Budget r1984Packed 1984 r1984Den 2432 16 1 := by decide +kernel
private theorem r1984G153 : Budget r1984Packed 1984 r1984Den 2448 16 1 := by decide +kernel
private theorem r1984G154 : Budget r1984Packed 1984 r1984Den 2464 16 1 := by decide +kernel
private theorem r1984G155 : Budget r1984Packed 1984 r1984Den 2480 16 1 := by decide +kernel
private theorem r1984G156 : Budget r1984Packed 1984 r1984Den 2496 16 1 := by decide +kernel
private theorem r1984G157 : Budget r1984Packed 1984 r1984Den 2512 16 1 := by decide +kernel
private theorem r1984G158 : Budget r1984Packed 1984 r1984Den 2528 16 1 := by decide +kernel
private theorem r1984G159 : Budget r1984Packed 1984 r1984Den 2544 16 1 := by decide +kernel
private theorem r1984G160 : Budget r1984Packed 1984 r1984Den 2560 16 1 := by decide +kernel
private theorem r1984G161 : Budget r1984Packed 1984 r1984Den 2576 16 1 := by decide +kernel
private theorem r1984G162 : Budget r1984Packed 1984 r1984Den 2592 16 1 := by decide +kernel
private theorem r1984G163 : Budget r1984Packed 1984 r1984Den 2608 16 1 := by decide +kernel
private theorem r1984G164 : Budget r1984Packed 1984 r1984Den 2624 16 1 := by decide +kernel
private theorem r1984G165 : Budget r1984Packed 1984 r1984Den 2640 16 1 := by decide +kernel
private theorem r1984G166 : Budget r1984Packed 1984 r1984Den 2656 16 1 := by decide +kernel
private theorem r1984G167 : Budget r1984Packed 1984 r1984Den 2672 16 1 := by decide +kernel
private theorem r1984G168 : Budget r1984Packed 1984 r1984Den 2688 16 1 := by decide +kernel
private theorem r1984G169 : Budget r1984Packed 1984 r1984Den 2704 4 0 := by decide +kernel
private theorem r1984S2304N32 : Budget r1984Packed 1984 r1984Den 2304 32 2 := @join r1984Packed 1984 r1984Den 2304 16 16 1 1 r1984G144 r1984G145
private theorem r1984S2336N32 : Budget r1984Packed 1984 r1984Den 2336 32 2 := @join r1984Packed 1984 r1984Den 2336 16 16 1 1 r1984G146 r1984G147
private theorem r1984S2368N32 : Budget r1984Packed 1984 r1984Den 2368 32 2 := @join r1984Packed 1984 r1984Den 2368 16 16 1 1 r1984G148 r1984G149
private theorem r1984S2400N32 : Budget r1984Packed 1984 r1984Den 2400 32 2 := @join r1984Packed 1984 r1984Den 2400 16 16 1 1 r1984G150 r1984G151
private theorem r1984S2432N32 : Budget r1984Packed 1984 r1984Den 2432 32 2 := @join r1984Packed 1984 r1984Den 2432 16 16 1 1 r1984G152 r1984G153
private theorem r1984S2464N32 : Budget r1984Packed 1984 r1984Den 2464 32 2 := @join r1984Packed 1984 r1984Den 2464 16 16 1 1 r1984G154 r1984G155
private theorem r1984S2496N32 : Budget r1984Packed 1984 r1984Den 2496 32 2 := @join r1984Packed 1984 r1984Den 2496 16 16 1 1 r1984G156 r1984G157
private theorem r1984S2528N32 : Budget r1984Packed 1984 r1984Den 2528 32 2 := @join r1984Packed 1984 r1984Den 2528 16 16 1 1 r1984G158 r1984G159
private theorem r1984S2560N32 : Budget r1984Packed 1984 r1984Den 2560 32 2 := @join r1984Packed 1984 r1984Den 2560 16 16 1 1 r1984G160 r1984G161
private theorem r1984S2592N32 : Budget r1984Packed 1984 r1984Den 2592 32 2 := @join r1984Packed 1984 r1984Den 2592 16 16 1 1 r1984G162 r1984G163
private theorem r1984S2624N32 : Budget r1984Packed 1984 r1984Den 2624 32 2 := @join r1984Packed 1984 r1984Den 2624 16 16 1 1 r1984G164 r1984G165
private theorem r1984S2656N32 : Budget r1984Packed 1984 r1984Den 2656 32 2 := @join r1984Packed 1984 r1984Den 2656 16 16 1 1 r1984G166 r1984G167
private theorem r1984S2688N20 : Budget r1984Packed 1984 r1984Den 2688 20 1 := @join r1984Packed 1984 r1984Den 2688 16 4 1 0 r1984G168 r1984G169
private theorem r1984S2304N64 : Budget r1984Packed 1984 r1984Den 2304 64 4 := @join r1984Packed 1984 r1984Den 2304 32 32 2 2 r1984S2304N32 r1984S2336N32
private theorem r1984S2368N64 : Budget r1984Packed 1984 r1984Den 2368 64 4 := @join r1984Packed 1984 r1984Den 2368 32 32 2 2 r1984S2368N32 r1984S2400N32
private theorem r1984S2432N64 : Budget r1984Packed 1984 r1984Den 2432 64 4 := @join r1984Packed 1984 r1984Den 2432 32 32 2 2 r1984S2432N32 r1984S2464N32
private theorem r1984S2496N64 : Budget r1984Packed 1984 r1984Den 2496 64 4 := @join r1984Packed 1984 r1984Den 2496 32 32 2 2 r1984S2496N32 r1984S2528N32
private theorem r1984S2560N64 : Budget r1984Packed 1984 r1984Den 2560 64 4 := @join r1984Packed 1984 r1984Den 2560 32 32 2 2 r1984S2560N32 r1984S2592N32
private theorem r1984S2624N64 : Budget r1984Packed 1984 r1984Den 2624 64 4 := @join r1984Packed 1984 r1984Den 2624 32 32 2 2 r1984S2624N32 r1984S2656N32
private theorem r1984S2304N128 : Budget r1984Packed 1984 r1984Den 2304 128 8 := @join r1984Packed 1984 r1984Den 2304 64 64 4 4 r1984S2304N64 r1984S2368N64
private theorem r1984S2432N128 : Budget r1984Packed 1984 r1984Den 2432 128 8 := @join r1984Packed 1984 r1984Den 2432 64 64 4 4 r1984S2432N64 r1984S2496N64
private theorem r1984S2560N128 : Budget r1984Packed 1984 r1984Den 2560 128 8 := @join r1984Packed 1984 r1984Den 2560 64 64 4 4 r1984S2560N64 r1984S2624N64
private theorem r1984S2304N256 : Budget r1984Packed 1984 r1984Den 2304 256 16 := @join r1984Packed 1984 r1984Den 2304 128 128 8 8 r1984S2304N128 r1984S2432N128
private theorem r1984S2560N148 : Budget r1984Packed 1984 r1984Den 2560 148 9 := @join r1984Packed 1984 r1984Den 2560 128 20 8 1 r1984S2560N128 r1984S2688N20
private theorem r1984S2304N404 : Budget r1984Packed 1984 r1984Den 2304 404 25 := @join r1984Packed 1984 r1984Den 2304 256 148 16 9 r1984S2304N256 r1984S2560N148
theorem r1984Part3 : Budget r1984Packed 1984 r1984Den 2304 404 25 := r1984S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
