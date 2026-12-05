import Round2uBatch2593Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2593G144 : Budget r2593Packed 2593 r2593Den 2304 16 1 := by decide +kernel
private theorem r2593G145 : Budget r2593Packed 2593 r2593Den 2320 16 1 := by decide +kernel
private theorem r2593G146 : Budget r2593Packed 2593 r2593Den 2336 16 1 := by decide +kernel
private theorem r2593G147 : Budget r2593Packed 2593 r2593Den 2352 16 1 := by decide +kernel
private theorem r2593G148 : Budget r2593Packed 2593 r2593Den 2368 16 2 := by decide +kernel
private theorem r2593G149 : Budget r2593Packed 2593 r2593Den 2384 16 76 := by decide +kernel
private theorem r2593G150 : Budget r2593Packed 2593 r2593Den 2400 16 66 := by decide +kernel
private theorem r2593G151 : Budget r2593Packed 2593 r2593Den 2416 16 45 := by decide +kernel
private theorem r2593G152 : Budget r2593Packed 2593 r2593Den 2432 16 82 := by decide +kernel
private theorem r2593G153 : Budget r2593Packed 2593 r2593Den 2448 16 60 := by decide +kernel
private theorem r2593G154 : Budget r2593Packed 2593 r2593Den 2464 16 41 := by decide +kernel
private theorem r2593G155 : Budget r2593Packed 2593 r2593Den 2480 16 37 := by decide +kernel
private theorem r2593G156 : Budget r2593Packed 2593 r2593Den 2496 16 41 := by decide +kernel
private theorem r2593G157 : Budget r2593Packed 2593 r2593Den 2512 16 35 := by decide +kernel
private theorem r2593G158 : Budget r2593Packed 2593 r2593Den 2528 16 91 := by decide +kernel
private theorem r2593G159 : Budget r2593Packed 2593 r2593Den 2544 16 90 := by decide +kernel
private theorem r2593G160 : Budget r2593Packed 2593 r2593Den 2560 16 130 := by decide +kernel
private theorem r2593G161 : Budget r2593Packed 2593 r2593Den 2576 16 97 := by decide +kernel
private theorem r2593G162 : Budget r2593Packed 2593 r2593Den 2592 16 154 := by decide +kernel
private theorem r2593G163 : Budget r2593Packed 2593 r2593Den 2608 16 161 := by decide +kernel
private theorem r2593G164 : Budget r2593Packed 2593 r2593Den 2624 16 177 := by decide +kernel
private theorem r2593G165 : Budget r2593Packed 2593 r2593Den 2640 16 295 := by decide +kernel
private theorem r2593G166 : Budget r2593Packed 2593 r2593Den 2656 16 280 := by decide +kernel
private theorem r2593G167 : Budget r2593Packed 2593 r2593Den 2672 16 202 := by decide +kernel
private theorem r2593G168 : Budget r2593Packed 2593 r2593Den 2688 16 9 := by decide +kernel
private theorem r2593G169 : Budget r2593Packed 2593 r2593Den 2704 4 0 := by decide +kernel
private theorem r2593S2304N32 : Budget r2593Packed 2593 r2593Den 2304 32 2 := @join r2593Packed 2593 r2593Den 2304 16 16 1 1 r2593G144 r2593G145
private theorem r2593S2336N32 : Budget r2593Packed 2593 r2593Den 2336 32 2 := @join r2593Packed 2593 r2593Den 2336 16 16 1 1 r2593G146 r2593G147
private theorem r2593S2368N32 : Budget r2593Packed 2593 r2593Den 2368 32 78 := @join r2593Packed 2593 r2593Den 2368 16 16 2 76 r2593G148 r2593G149
private theorem r2593S2400N32 : Budget r2593Packed 2593 r2593Den 2400 32 111 := @join r2593Packed 2593 r2593Den 2400 16 16 66 45 r2593G150 r2593G151
private theorem r2593S2432N32 : Budget r2593Packed 2593 r2593Den 2432 32 142 := @join r2593Packed 2593 r2593Den 2432 16 16 82 60 r2593G152 r2593G153
private theorem r2593S2464N32 : Budget r2593Packed 2593 r2593Den 2464 32 78 := @join r2593Packed 2593 r2593Den 2464 16 16 41 37 r2593G154 r2593G155
private theorem r2593S2496N32 : Budget r2593Packed 2593 r2593Den 2496 32 76 := @join r2593Packed 2593 r2593Den 2496 16 16 41 35 r2593G156 r2593G157
private theorem r2593S2528N32 : Budget r2593Packed 2593 r2593Den 2528 32 181 := @join r2593Packed 2593 r2593Den 2528 16 16 91 90 r2593G158 r2593G159
private theorem r2593S2560N32 : Budget r2593Packed 2593 r2593Den 2560 32 227 := @join r2593Packed 2593 r2593Den 2560 16 16 130 97 r2593G160 r2593G161
private theorem r2593S2592N32 : Budget r2593Packed 2593 r2593Den 2592 32 315 := @join r2593Packed 2593 r2593Den 2592 16 16 154 161 r2593G162 r2593G163
private theorem r2593S2624N32 : Budget r2593Packed 2593 r2593Den 2624 32 472 := @join r2593Packed 2593 r2593Den 2624 16 16 177 295 r2593G164 r2593G165
private theorem r2593S2656N32 : Budget r2593Packed 2593 r2593Den 2656 32 482 := @join r2593Packed 2593 r2593Den 2656 16 16 280 202 r2593G166 r2593G167
private theorem r2593S2688N20 : Budget r2593Packed 2593 r2593Den 2688 20 9 := @join r2593Packed 2593 r2593Den 2688 16 4 9 0 r2593G168 r2593G169
private theorem r2593S2304N64 : Budget r2593Packed 2593 r2593Den 2304 64 4 := @join r2593Packed 2593 r2593Den 2304 32 32 2 2 r2593S2304N32 r2593S2336N32
private theorem r2593S2368N64 : Budget r2593Packed 2593 r2593Den 2368 64 189 := @join r2593Packed 2593 r2593Den 2368 32 32 78 111 r2593S2368N32 r2593S2400N32
private theorem r2593S2432N64 : Budget r2593Packed 2593 r2593Den 2432 64 220 := @join r2593Packed 2593 r2593Den 2432 32 32 142 78 r2593S2432N32 r2593S2464N32
private theorem r2593S2496N64 : Budget r2593Packed 2593 r2593Den 2496 64 257 := @join r2593Packed 2593 r2593Den 2496 32 32 76 181 r2593S2496N32 r2593S2528N32
private theorem r2593S2560N64 : Budget r2593Packed 2593 r2593Den 2560 64 542 := @join r2593Packed 2593 r2593Den 2560 32 32 227 315 r2593S2560N32 r2593S2592N32
private theorem r2593S2624N64 : Budget r2593Packed 2593 r2593Den 2624 64 954 := @join r2593Packed 2593 r2593Den 2624 32 32 472 482 r2593S2624N32 r2593S2656N32
private theorem r2593S2304N128 : Budget r2593Packed 2593 r2593Den 2304 128 193 := @join r2593Packed 2593 r2593Den 2304 64 64 4 189 r2593S2304N64 r2593S2368N64
private theorem r2593S2432N128 : Budget r2593Packed 2593 r2593Den 2432 128 477 := @join r2593Packed 2593 r2593Den 2432 64 64 220 257 r2593S2432N64 r2593S2496N64
private theorem r2593S2560N128 : Budget r2593Packed 2593 r2593Den 2560 128 1496 := @join r2593Packed 2593 r2593Den 2560 64 64 542 954 r2593S2560N64 r2593S2624N64
private theorem r2593S2304N256 : Budget r2593Packed 2593 r2593Den 2304 256 670 := @join r2593Packed 2593 r2593Den 2304 128 128 193 477 r2593S2304N128 r2593S2432N128
private theorem r2593S2560N148 : Budget r2593Packed 2593 r2593Den 2560 148 1505 := @join r2593Packed 2593 r2593Den 2560 128 20 1496 9 r2593S2560N128 r2593S2688N20
private theorem r2593S2304N404 : Budget r2593Packed 2593 r2593Den 2304 404 2175 := @join r2593Packed 2593 r2593Den 2304 256 148 670 1505 r2593S2304N256 r2593S2560N148
theorem r2593Part3 : Budget r2593Packed 2593 r2593Den 2304 404 2175 := r2593S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
