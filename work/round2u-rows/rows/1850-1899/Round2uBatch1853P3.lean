import Round2uBatch1853Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1853G144 : Budget r1853Packed 1853 r1853Den 2304 16 1 := by decide +kernel
private theorem r1853G145 : Budget r1853Packed 1853 r1853Den 2320 16 1 := by decide +kernel
private theorem r1853G146 : Budget r1853Packed 1853 r1853Den 2336 16 1 := by decide +kernel
private theorem r1853G147 : Budget r1853Packed 1853 r1853Den 2352 16 1 := by decide +kernel
private theorem r1853G148 : Budget r1853Packed 1853 r1853Den 2368 16 1 := by decide +kernel
private theorem r1853G149 : Budget r1853Packed 1853 r1853Den 2384 16 1 := by decide +kernel
private theorem r1853G150 : Budget r1853Packed 1853 r1853Den 2400 16 1 := by decide +kernel
private theorem r1853G151 : Budget r1853Packed 1853 r1853Den 2416 16 1 := by decide +kernel
private theorem r1853G152 : Budget r1853Packed 1853 r1853Den 2432 16 1 := by decide +kernel
private theorem r1853G153 : Budget r1853Packed 1853 r1853Den 2448 16 1 := by decide +kernel
private theorem r1853G154 : Budget r1853Packed 1853 r1853Den 2464 16 1 := by decide +kernel
private theorem r1853G155 : Budget r1853Packed 1853 r1853Den 2480 16 1 := by decide +kernel
private theorem r1853G156 : Budget r1853Packed 1853 r1853Den 2496 16 1 := by decide +kernel
private theorem r1853G157 : Budget r1853Packed 1853 r1853Den 2512 16 1 := by decide +kernel
private theorem r1853G158 : Budget r1853Packed 1853 r1853Den 2528 16 1 := by decide +kernel
private theorem r1853G159 : Budget r1853Packed 1853 r1853Den 2544 16 1 := by decide +kernel
private theorem r1853G160 : Budget r1853Packed 1853 r1853Den 2560 16 1 := by decide +kernel
private theorem r1853G161 : Budget r1853Packed 1853 r1853Den 2576 16 1 := by decide +kernel
private theorem r1853G162 : Budget r1853Packed 1853 r1853Den 2592 16 1 := by decide +kernel
private theorem r1853G163 : Budget r1853Packed 1853 r1853Den 2608 16 1 := by decide +kernel
private theorem r1853G164 : Budget r1853Packed 1853 r1853Den 2624 16 1 := by decide +kernel
private theorem r1853G165 : Budget r1853Packed 1853 r1853Den 2640 16 1 := by decide +kernel
private theorem r1853G166 : Budget r1853Packed 1853 r1853Den 2656 16 1 := by decide +kernel
private theorem r1853G167 : Budget r1853Packed 1853 r1853Den 2672 16 1 := by decide +kernel
private theorem r1853G168 : Budget r1853Packed 1853 r1853Den 2688 16 1 := by decide +kernel
private theorem r1853G169 : Budget r1853Packed 1853 r1853Den 2704 4 0 := by decide +kernel
private theorem r1853S2304N32 : Budget r1853Packed 1853 r1853Den 2304 32 2 := @join r1853Packed 1853 r1853Den 2304 16 16 1 1 r1853G144 r1853G145
private theorem r1853S2336N32 : Budget r1853Packed 1853 r1853Den 2336 32 2 := @join r1853Packed 1853 r1853Den 2336 16 16 1 1 r1853G146 r1853G147
private theorem r1853S2368N32 : Budget r1853Packed 1853 r1853Den 2368 32 2 := @join r1853Packed 1853 r1853Den 2368 16 16 1 1 r1853G148 r1853G149
private theorem r1853S2400N32 : Budget r1853Packed 1853 r1853Den 2400 32 2 := @join r1853Packed 1853 r1853Den 2400 16 16 1 1 r1853G150 r1853G151
private theorem r1853S2432N32 : Budget r1853Packed 1853 r1853Den 2432 32 2 := @join r1853Packed 1853 r1853Den 2432 16 16 1 1 r1853G152 r1853G153
private theorem r1853S2464N32 : Budget r1853Packed 1853 r1853Den 2464 32 2 := @join r1853Packed 1853 r1853Den 2464 16 16 1 1 r1853G154 r1853G155
private theorem r1853S2496N32 : Budget r1853Packed 1853 r1853Den 2496 32 2 := @join r1853Packed 1853 r1853Den 2496 16 16 1 1 r1853G156 r1853G157
private theorem r1853S2528N32 : Budget r1853Packed 1853 r1853Den 2528 32 2 := @join r1853Packed 1853 r1853Den 2528 16 16 1 1 r1853G158 r1853G159
private theorem r1853S2560N32 : Budget r1853Packed 1853 r1853Den 2560 32 2 := @join r1853Packed 1853 r1853Den 2560 16 16 1 1 r1853G160 r1853G161
private theorem r1853S2592N32 : Budget r1853Packed 1853 r1853Den 2592 32 2 := @join r1853Packed 1853 r1853Den 2592 16 16 1 1 r1853G162 r1853G163
private theorem r1853S2624N32 : Budget r1853Packed 1853 r1853Den 2624 32 2 := @join r1853Packed 1853 r1853Den 2624 16 16 1 1 r1853G164 r1853G165
private theorem r1853S2656N32 : Budget r1853Packed 1853 r1853Den 2656 32 2 := @join r1853Packed 1853 r1853Den 2656 16 16 1 1 r1853G166 r1853G167
private theorem r1853S2688N20 : Budget r1853Packed 1853 r1853Den 2688 20 1 := @join r1853Packed 1853 r1853Den 2688 16 4 1 0 r1853G168 r1853G169
private theorem r1853S2304N64 : Budget r1853Packed 1853 r1853Den 2304 64 4 := @join r1853Packed 1853 r1853Den 2304 32 32 2 2 r1853S2304N32 r1853S2336N32
private theorem r1853S2368N64 : Budget r1853Packed 1853 r1853Den 2368 64 4 := @join r1853Packed 1853 r1853Den 2368 32 32 2 2 r1853S2368N32 r1853S2400N32
private theorem r1853S2432N64 : Budget r1853Packed 1853 r1853Den 2432 64 4 := @join r1853Packed 1853 r1853Den 2432 32 32 2 2 r1853S2432N32 r1853S2464N32
private theorem r1853S2496N64 : Budget r1853Packed 1853 r1853Den 2496 64 4 := @join r1853Packed 1853 r1853Den 2496 32 32 2 2 r1853S2496N32 r1853S2528N32
private theorem r1853S2560N64 : Budget r1853Packed 1853 r1853Den 2560 64 4 := @join r1853Packed 1853 r1853Den 2560 32 32 2 2 r1853S2560N32 r1853S2592N32
private theorem r1853S2624N64 : Budget r1853Packed 1853 r1853Den 2624 64 4 := @join r1853Packed 1853 r1853Den 2624 32 32 2 2 r1853S2624N32 r1853S2656N32
private theorem r1853S2304N128 : Budget r1853Packed 1853 r1853Den 2304 128 8 := @join r1853Packed 1853 r1853Den 2304 64 64 4 4 r1853S2304N64 r1853S2368N64
private theorem r1853S2432N128 : Budget r1853Packed 1853 r1853Den 2432 128 8 := @join r1853Packed 1853 r1853Den 2432 64 64 4 4 r1853S2432N64 r1853S2496N64
private theorem r1853S2560N128 : Budget r1853Packed 1853 r1853Den 2560 128 8 := @join r1853Packed 1853 r1853Den 2560 64 64 4 4 r1853S2560N64 r1853S2624N64
private theorem r1853S2304N256 : Budget r1853Packed 1853 r1853Den 2304 256 16 := @join r1853Packed 1853 r1853Den 2304 128 128 8 8 r1853S2304N128 r1853S2432N128
private theorem r1853S2560N148 : Budget r1853Packed 1853 r1853Den 2560 148 9 := @join r1853Packed 1853 r1853Den 2560 128 20 8 1 r1853S2560N128 r1853S2688N20
private theorem r1853S2304N404 : Budget r1853Packed 1853 r1853Den 2304 404 25 := @join r1853Packed 1853 r1853Den 2304 256 148 16 9 r1853S2304N256 r1853S2560N148
theorem r1853Part3 : Budget r1853Packed 1853 r1853Den 2304 404 25 := r1853S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
