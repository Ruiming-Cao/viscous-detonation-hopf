import Round2uBatch2649Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2649G144 : Budget r2649Packed 2649 r2649Den 2304 16 1 := by decide +kernel
private theorem r2649G145 : Budget r2649Packed 2649 r2649Den 2320 16 1 := by decide +kernel
private theorem r2649G146 : Budget r2649Packed 2649 r2649Den 2336 16 1 := by decide +kernel
private theorem r2649G147 : Budget r2649Packed 2649 r2649Den 2352 16 1 := by decide +kernel
private theorem r2649G148 : Budget r2649Packed 2649 r2649Den 2368 16 1 := by decide +kernel
private theorem r2649G149 : Budget r2649Packed 2649 r2649Den 2384 16 49 := by decide +kernel
private theorem r2649G150 : Budget r2649Packed 2649 r2649Den 2400 16 31 := by decide +kernel
private theorem r2649G151 : Budget r2649Packed 2649 r2649Den 2416 16 26 := by decide +kernel
private theorem r2649G152 : Budget r2649Packed 2649 r2649Den 2432 16 22 := by decide +kernel
private theorem r2649G153 : Budget r2649Packed 2649 r2649Den 2448 16 19 := by decide +kernel
private theorem r2649G154 : Budget r2649Packed 2649 r2649Den 2464 16 15 := by decide +kernel
private theorem r2649G155 : Budget r2649Packed 2649 r2649Den 2480 16 22 := by decide +kernel
private theorem r2649G156 : Budget r2649Packed 2649 r2649Den 2496 16 15 := by decide +kernel
private theorem r2649G157 : Budget r2649Packed 2649 r2649Den 2512 16 30 := by decide +kernel
private theorem r2649G158 : Budget r2649Packed 2649 r2649Den 2528 16 24 := by decide +kernel
private theorem r2649G159 : Budget r2649Packed 2649 r2649Den 2544 16 73 := by decide +kernel
private theorem r2649G160 : Budget r2649Packed 2649 r2649Den 2560 16 35 := by decide +kernel
private theorem r2649G161 : Budget r2649Packed 2649 r2649Den 2576 16 92 := by decide +kernel
private theorem r2649G162 : Budget r2649Packed 2649 r2649Den 2592 16 94 := by decide +kernel
private theorem r2649G163 : Budget r2649Packed 2649 r2649Den 2608 16 121 := by decide +kernel
private theorem r2649G164 : Budget r2649Packed 2649 r2649Den 2624 16 140 := by decide +kernel
private theorem r2649G165 : Budget r2649Packed 2649 r2649Den 2640 16 214 := by decide +kernel
private theorem r2649G166 : Budget r2649Packed 2649 r2649Den 2656 16 145 := by decide +kernel
private theorem r2649G167 : Budget r2649Packed 2649 r2649Den 2672 16 145 := by decide +kernel
private theorem r2649G168 : Budget r2649Packed 2649 r2649Den 2688 16 4 := by decide +kernel
private theorem r2649G169 : Budget r2649Packed 2649 r2649Den 2704 4 0 := by decide +kernel
private theorem r2649S2304N32 : Budget r2649Packed 2649 r2649Den 2304 32 2 := @join r2649Packed 2649 r2649Den 2304 16 16 1 1 r2649G144 r2649G145
private theorem r2649S2336N32 : Budget r2649Packed 2649 r2649Den 2336 32 2 := @join r2649Packed 2649 r2649Den 2336 16 16 1 1 r2649G146 r2649G147
private theorem r2649S2368N32 : Budget r2649Packed 2649 r2649Den 2368 32 50 := @join r2649Packed 2649 r2649Den 2368 16 16 1 49 r2649G148 r2649G149
private theorem r2649S2400N32 : Budget r2649Packed 2649 r2649Den 2400 32 57 := @join r2649Packed 2649 r2649Den 2400 16 16 31 26 r2649G150 r2649G151
private theorem r2649S2432N32 : Budget r2649Packed 2649 r2649Den 2432 32 41 := @join r2649Packed 2649 r2649Den 2432 16 16 22 19 r2649G152 r2649G153
private theorem r2649S2464N32 : Budget r2649Packed 2649 r2649Den 2464 32 37 := @join r2649Packed 2649 r2649Den 2464 16 16 15 22 r2649G154 r2649G155
private theorem r2649S2496N32 : Budget r2649Packed 2649 r2649Den 2496 32 45 := @join r2649Packed 2649 r2649Den 2496 16 16 15 30 r2649G156 r2649G157
private theorem r2649S2528N32 : Budget r2649Packed 2649 r2649Den 2528 32 97 := @join r2649Packed 2649 r2649Den 2528 16 16 24 73 r2649G158 r2649G159
private theorem r2649S2560N32 : Budget r2649Packed 2649 r2649Den 2560 32 127 := @join r2649Packed 2649 r2649Den 2560 16 16 35 92 r2649G160 r2649G161
private theorem r2649S2592N32 : Budget r2649Packed 2649 r2649Den 2592 32 215 := @join r2649Packed 2649 r2649Den 2592 16 16 94 121 r2649G162 r2649G163
private theorem r2649S2624N32 : Budget r2649Packed 2649 r2649Den 2624 32 354 := @join r2649Packed 2649 r2649Den 2624 16 16 140 214 r2649G164 r2649G165
private theorem r2649S2656N32 : Budget r2649Packed 2649 r2649Den 2656 32 290 := @join r2649Packed 2649 r2649Den 2656 16 16 145 145 r2649G166 r2649G167
private theorem r2649S2688N20 : Budget r2649Packed 2649 r2649Den 2688 20 4 := @join r2649Packed 2649 r2649Den 2688 16 4 4 0 r2649G168 r2649G169
private theorem r2649S2304N64 : Budget r2649Packed 2649 r2649Den 2304 64 4 := @join r2649Packed 2649 r2649Den 2304 32 32 2 2 r2649S2304N32 r2649S2336N32
private theorem r2649S2368N64 : Budget r2649Packed 2649 r2649Den 2368 64 107 := @join r2649Packed 2649 r2649Den 2368 32 32 50 57 r2649S2368N32 r2649S2400N32
private theorem r2649S2432N64 : Budget r2649Packed 2649 r2649Den 2432 64 78 := @join r2649Packed 2649 r2649Den 2432 32 32 41 37 r2649S2432N32 r2649S2464N32
private theorem r2649S2496N64 : Budget r2649Packed 2649 r2649Den 2496 64 142 := @join r2649Packed 2649 r2649Den 2496 32 32 45 97 r2649S2496N32 r2649S2528N32
private theorem r2649S2560N64 : Budget r2649Packed 2649 r2649Den 2560 64 342 := @join r2649Packed 2649 r2649Den 2560 32 32 127 215 r2649S2560N32 r2649S2592N32
private theorem r2649S2624N64 : Budget r2649Packed 2649 r2649Den 2624 64 644 := @join r2649Packed 2649 r2649Den 2624 32 32 354 290 r2649S2624N32 r2649S2656N32
private theorem r2649S2304N128 : Budget r2649Packed 2649 r2649Den 2304 128 111 := @join r2649Packed 2649 r2649Den 2304 64 64 4 107 r2649S2304N64 r2649S2368N64
private theorem r2649S2432N128 : Budget r2649Packed 2649 r2649Den 2432 128 220 := @join r2649Packed 2649 r2649Den 2432 64 64 78 142 r2649S2432N64 r2649S2496N64
private theorem r2649S2560N128 : Budget r2649Packed 2649 r2649Den 2560 128 986 := @join r2649Packed 2649 r2649Den 2560 64 64 342 644 r2649S2560N64 r2649S2624N64
private theorem r2649S2304N256 : Budget r2649Packed 2649 r2649Den 2304 256 331 := @join r2649Packed 2649 r2649Den 2304 128 128 111 220 r2649S2304N128 r2649S2432N128
private theorem r2649S2560N148 : Budget r2649Packed 2649 r2649Den 2560 148 990 := @join r2649Packed 2649 r2649Den 2560 128 20 986 4 r2649S2560N128 r2649S2688N20
private theorem r2649S2304N404 : Budget r2649Packed 2649 r2649Den 2304 404 1321 := @join r2649Packed 2649 r2649Den 2304 256 148 331 990 r2649S2304N256 r2649S2560N148
theorem r2649Part3 : Budget r2649Packed 2649 r2649Den 2304 404 1321 := r2649S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
