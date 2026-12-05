import Round2uBatch2420Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2420G144 : Budget r2420Packed 2420 r2420Den 2304 16 1 := by decide +kernel
private theorem r2420G145 : Budget r2420Packed 2420 r2420Den 2320 16 1 := by decide +kernel
private theorem r2420G146 : Budget r2420Packed 2420 r2420Den 2336 16 1 := by decide +kernel
private theorem r2420G147 : Budget r2420Packed 2420 r2420Den 2352 16 1 := by decide +kernel
private theorem r2420G148 : Budget r2420Packed 2420 r2420Den 2368 16 1 := by decide +kernel
private theorem r2420G149 : Budget r2420Packed 2420 r2420Den 2384 16 23 := by decide +kernel
private theorem r2420G150 : Budget r2420Packed 2420 r2420Den 2400 16 26 := by decide +kernel
private theorem r2420G151 : Budget r2420Packed 2420 r2420Den 2416 16 13 := by decide +kernel
private theorem r2420G152 : Budget r2420Packed 2420 r2420Den 2432 16 13 := by decide +kernel
private theorem r2420G153 : Budget r2420Packed 2420 r2420Den 2448 16 15 := by decide +kernel
private theorem r2420G154 : Budget r2420Packed 2420 r2420Den 2464 16 9 := by decide +kernel
private theorem r2420G155 : Budget r2420Packed 2420 r2420Den 2480 16 10 := by decide +kernel
private theorem r2420G156 : Budget r2420Packed 2420 r2420Den 2496 16 14 := by decide +kernel
private theorem r2420G157 : Budget r2420Packed 2420 r2420Den 2512 16 13 := by decide +kernel
private theorem r2420G158 : Budget r2420Packed 2420 r2420Den 2528 16 8 := by decide +kernel
private theorem r2420G159 : Budget r2420Packed 2420 r2420Den 2544 16 40 := by decide +kernel
private theorem r2420G160 : Budget r2420Packed 2420 r2420Den 2560 16 24 := by decide +kernel
private theorem r2420G161 : Budget r2420Packed 2420 r2420Den 2576 16 23 := by decide +kernel
private theorem r2420G162 : Budget r2420Packed 2420 r2420Den 2592 16 45 := by decide +kernel
private theorem r2420G163 : Budget r2420Packed 2420 r2420Den 2608 16 36 := by decide +kernel
private theorem r2420G164 : Budget r2420Packed 2420 r2420Den 2624 16 87 := by decide +kernel
private theorem r2420G165 : Budget r2420Packed 2420 r2420Den 2640 16 102 := by decide +kernel
private theorem r2420G166 : Budget r2420Packed 2420 r2420Den 2656 16 113 := by decide +kernel
private theorem r2420G167 : Budget r2420Packed 2420 r2420Den 2672 16 113 := by decide +kernel
private theorem r2420G168 : Budget r2420Packed 2420 r2420Den 2688 16 3 := by decide +kernel
private theorem r2420G169 : Budget r2420Packed 2420 r2420Den 2704 4 0 := by decide +kernel
private theorem r2420S2304N32 : Budget r2420Packed 2420 r2420Den 2304 32 2 := @join r2420Packed 2420 r2420Den 2304 16 16 1 1 r2420G144 r2420G145
private theorem r2420S2336N32 : Budget r2420Packed 2420 r2420Den 2336 32 2 := @join r2420Packed 2420 r2420Den 2336 16 16 1 1 r2420G146 r2420G147
private theorem r2420S2368N32 : Budget r2420Packed 2420 r2420Den 2368 32 24 := @join r2420Packed 2420 r2420Den 2368 16 16 1 23 r2420G148 r2420G149
private theorem r2420S2400N32 : Budget r2420Packed 2420 r2420Den 2400 32 39 := @join r2420Packed 2420 r2420Den 2400 16 16 26 13 r2420G150 r2420G151
private theorem r2420S2432N32 : Budget r2420Packed 2420 r2420Den 2432 32 28 := @join r2420Packed 2420 r2420Den 2432 16 16 13 15 r2420G152 r2420G153
private theorem r2420S2464N32 : Budget r2420Packed 2420 r2420Den 2464 32 19 := @join r2420Packed 2420 r2420Den 2464 16 16 9 10 r2420G154 r2420G155
private theorem r2420S2496N32 : Budget r2420Packed 2420 r2420Den 2496 32 27 := @join r2420Packed 2420 r2420Den 2496 16 16 14 13 r2420G156 r2420G157
private theorem r2420S2528N32 : Budget r2420Packed 2420 r2420Den 2528 32 48 := @join r2420Packed 2420 r2420Den 2528 16 16 8 40 r2420G158 r2420G159
private theorem r2420S2560N32 : Budget r2420Packed 2420 r2420Den 2560 32 47 := @join r2420Packed 2420 r2420Den 2560 16 16 24 23 r2420G160 r2420G161
private theorem r2420S2592N32 : Budget r2420Packed 2420 r2420Den 2592 32 81 := @join r2420Packed 2420 r2420Den 2592 16 16 45 36 r2420G162 r2420G163
private theorem r2420S2624N32 : Budget r2420Packed 2420 r2420Den 2624 32 189 := @join r2420Packed 2420 r2420Den 2624 16 16 87 102 r2420G164 r2420G165
private theorem r2420S2656N32 : Budget r2420Packed 2420 r2420Den 2656 32 226 := @join r2420Packed 2420 r2420Den 2656 16 16 113 113 r2420G166 r2420G167
private theorem r2420S2688N20 : Budget r2420Packed 2420 r2420Den 2688 20 3 := @join r2420Packed 2420 r2420Den 2688 16 4 3 0 r2420G168 r2420G169
private theorem r2420S2304N64 : Budget r2420Packed 2420 r2420Den 2304 64 4 := @join r2420Packed 2420 r2420Den 2304 32 32 2 2 r2420S2304N32 r2420S2336N32
private theorem r2420S2368N64 : Budget r2420Packed 2420 r2420Den 2368 64 63 := @join r2420Packed 2420 r2420Den 2368 32 32 24 39 r2420S2368N32 r2420S2400N32
private theorem r2420S2432N64 : Budget r2420Packed 2420 r2420Den 2432 64 47 := @join r2420Packed 2420 r2420Den 2432 32 32 28 19 r2420S2432N32 r2420S2464N32
private theorem r2420S2496N64 : Budget r2420Packed 2420 r2420Den 2496 64 75 := @join r2420Packed 2420 r2420Den 2496 32 32 27 48 r2420S2496N32 r2420S2528N32
private theorem r2420S2560N64 : Budget r2420Packed 2420 r2420Den 2560 64 128 := @join r2420Packed 2420 r2420Den 2560 32 32 47 81 r2420S2560N32 r2420S2592N32
private theorem r2420S2624N64 : Budget r2420Packed 2420 r2420Den 2624 64 415 := @join r2420Packed 2420 r2420Den 2624 32 32 189 226 r2420S2624N32 r2420S2656N32
private theorem r2420S2304N128 : Budget r2420Packed 2420 r2420Den 2304 128 67 := @join r2420Packed 2420 r2420Den 2304 64 64 4 63 r2420S2304N64 r2420S2368N64
private theorem r2420S2432N128 : Budget r2420Packed 2420 r2420Den 2432 128 122 := @join r2420Packed 2420 r2420Den 2432 64 64 47 75 r2420S2432N64 r2420S2496N64
private theorem r2420S2560N128 : Budget r2420Packed 2420 r2420Den 2560 128 543 := @join r2420Packed 2420 r2420Den 2560 64 64 128 415 r2420S2560N64 r2420S2624N64
private theorem r2420S2304N256 : Budget r2420Packed 2420 r2420Den 2304 256 189 := @join r2420Packed 2420 r2420Den 2304 128 128 67 122 r2420S2304N128 r2420S2432N128
private theorem r2420S2560N148 : Budget r2420Packed 2420 r2420Den 2560 148 546 := @join r2420Packed 2420 r2420Den 2560 128 20 543 3 r2420S2560N128 r2420S2688N20
private theorem r2420S2304N404 : Budget r2420Packed 2420 r2420Den 2304 404 735 := @join r2420Packed 2420 r2420Den 2304 256 148 189 546 r2420S2304N256 r2420S2560N148
theorem r2420Part3 : Budget r2420Packed 2420 r2420Den 2304 404 735 := r2420S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
