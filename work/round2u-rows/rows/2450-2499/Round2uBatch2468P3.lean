import Round2uBatch2468Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2468G144 : Budget r2468Packed 2468 r2468Den 2304 16 1 := by decide +kernel
private theorem r2468G145 : Budget r2468Packed 2468 r2468Den 2320 16 1 := by decide +kernel
private theorem r2468G146 : Budget r2468Packed 2468 r2468Den 2336 16 1 := by decide +kernel
private theorem r2468G147 : Budget r2468Packed 2468 r2468Den 2352 16 1 := by decide +kernel
private theorem r2468G148 : Budget r2468Packed 2468 r2468Den 2368 16 1 := by decide +kernel
private theorem r2468G149 : Budget r2468Packed 2468 r2468Den 2384 16 42 := by decide +kernel
private theorem r2468G150 : Budget r2468Packed 2468 r2468Den 2400 16 32 := by decide +kernel
private theorem r2468G151 : Budget r2468Packed 2468 r2468Den 2416 16 18 := by decide +kernel
private theorem r2468G152 : Budget r2468Packed 2468 r2468Den 2432 16 18 := by decide +kernel
private theorem r2468G153 : Budget r2468Packed 2468 r2468Den 2448 16 26 := by decide +kernel
private theorem r2468G154 : Budget r2468Packed 2468 r2468Den 2464 16 21 := by decide +kernel
private theorem r2468G155 : Budget r2468Packed 2468 r2468Den 2480 16 13 := by decide +kernel
private theorem r2468G156 : Budget r2468Packed 2468 r2468Den 2496 16 11 := by decide +kernel
private theorem r2468G157 : Budget r2468Packed 2468 r2468Den 2512 16 18 := by decide +kernel
private theorem r2468G158 : Budget r2468Packed 2468 r2468Den 2528 16 32 := by decide +kernel
private theorem r2468G159 : Budget r2468Packed 2468 r2468Den 2544 16 38 := by decide +kernel
private theorem r2468G160 : Budget r2468Packed 2468 r2468Den 2560 16 51 := by decide +kernel
private theorem r2468G161 : Budget r2468Packed 2468 r2468Den 2576 16 67 := by decide +kernel
private theorem r2468G162 : Budget r2468Packed 2468 r2468Den 2592 16 65 := by decide +kernel
private theorem r2468G163 : Budget r2468Packed 2468 r2468Den 2608 16 48 := by decide +kernel
private theorem r2468G164 : Budget r2468Packed 2468 r2468Den 2624 16 138 := by decide +kernel
private theorem r2468G165 : Budget r2468Packed 2468 r2468Den 2640 16 137 := by decide +kernel
private theorem r2468G166 : Budget r2468Packed 2468 r2468Den 2656 16 191 := by decide +kernel
private theorem r2468G167 : Budget r2468Packed 2468 r2468Den 2672 16 84 := by decide +kernel
private theorem r2468G168 : Budget r2468Packed 2468 r2468Den 2688 16 3 := by decide +kernel
private theorem r2468G169 : Budget r2468Packed 2468 r2468Den 2704 4 0 := by decide +kernel
private theorem r2468S2304N32 : Budget r2468Packed 2468 r2468Den 2304 32 2 := @join r2468Packed 2468 r2468Den 2304 16 16 1 1 r2468G144 r2468G145
private theorem r2468S2336N32 : Budget r2468Packed 2468 r2468Den 2336 32 2 := @join r2468Packed 2468 r2468Den 2336 16 16 1 1 r2468G146 r2468G147
private theorem r2468S2368N32 : Budget r2468Packed 2468 r2468Den 2368 32 43 := @join r2468Packed 2468 r2468Den 2368 16 16 1 42 r2468G148 r2468G149
private theorem r2468S2400N32 : Budget r2468Packed 2468 r2468Den 2400 32 50 := @join r2468Packed 2468 r2468Den 2400 16 16 32 18 r2468G150 r2468G151
private theorem r2468S2432N32 : Budget r2468Packed 2468 r2468Den 2432 32 44 := @join r2468Packed 2468 r2468Den 2432 16 16 18 26 r2468G152 r2468G153
private theorem r2468S2464N32 : Budget r2468Packed 2468 r2468Den 2464 32 34 := @join r2468Packed 2468 r2468Den 2464 16 16 21 13 r2468G154 r2468G155
private theorem r2468S2496N32 : Budget r2468Packed 2468 r2468Den 2496 32 29 := @join r2468Packed 2468 r2468Den 2496 16 16 11 18 r2468G156 r2468G157
private theorem r2468S2528N32 : Budget r2468Packed 2468 r2468Den 2528 32 70 := @join r2468Packed 2468 r2468Den 2528 16 16 32 38 r2468G158 r2468G159
private theorem r2468S2560N32 : Budget r2468Packed 2468 r2468Den 2560 32 118 := @join r2468Packed 2468 r2468Den 2560 16 16 51 67 r2468G160 r2468G161
private theorem r2468S2592N32 : Budget r2468Packed 2468 r2468Den 2592 32 113 := @join r2468Packed 2468 r2468Den 2592 16 16 65 48 r2468G162 r2468G163
private theorem r2468S2624N32 : Budget r2468Packed 2468 r2468Den 2624 32 275 := @join r2468Packed 2468 r2468Den 2624 16 16 138 137 r2468G164 r2468G165
private theorem r2468S2656N32 : Budget r2468Packed 2468 r2468Den 2656 32 275 := @join r2468Packed 2468 r2468Den 2656 16 16 191 84 r2468G166 r2468G167
private theorem r2468S2688N20 : Budget r2468Packed 2468 r2468Den 2688 20 3 := @join r2468Packed 2468 r2468Den 2688 16 4 3 0 r2468G168 r2468G169
private theorem r2468S2304N64 : Budget r2468Packed 2468 r2468Den 2304 64 4 := @join r2468Packed 2468 r2468Den 2304 32 32 2 2 r2468S2304N32 r2468S2336N32
private theorem r2468S2368N64 : Budget r2468Packed 2468 r2468Den 2368 64 93 := @join r2468Packed 2468 r2468Den 2368 32 32 43 50 r2468S2368N32 r2468S2400N32
private theorem r2468S2432N64 : Budget r2468Packed 2468 r2468Den 2432 64 78 := @join r2468Packed 2468 r2468Den 2432 32 32 44 34 r2468S2432N32 r2468S2464N32
private theorem r2468S2496N64 : Budget r2468Packed 2468 r2468Den 2496 64 99 := @join r2468Packed 2468 r2468Den 2496 32 32 29 70 r2468S2496N32 r2468S2528N32
private theorem r2468S2560N64 : Budget r2468Packed 2468 r2468Den 2560 64 231 := @join r2468Packed 2468 r2468Den 2560 32 32 118 113 r2468S2560N32 r2468S2592N32
private theorem r2468S2624N64 : Budget r2468Packed 2468 r2468Den 2624 64 550 := @join r2468Packed 2468 r2468Den 2624 32 32 275 275 r2468S2624N32 r2468S2656N32
private theorem r2468S2304N128 : Budget r2468Packed 2468 r2468Den 2304 128 97 := @join r2468Packed 2468 r2468Den 2304 64 64 4 93 r2468S2304N64 r2468S2368N64
private theorem r2468S2432N128 : Budget r2468Packed 2468 r2468Den 2432 128 177 := @join r2468Packed 2468 r2468Den 2432 64 64 78 99 r2468S2432N64 r2468S2496N64
private theorem r2468S2560N128 : Budget r2468Packed 2468 r2468Den 2560 128 781 := @join r2468Packed 2468 r2468Den 2560 64 64 231 550 r2468S2560N64 r2468S2624N64
private theorem r2468S2304N256 : Budget r2468Packed 2468 r2468Den 2304 256 274 := @join r2468Packed 2468 r2468Den 2304 128 128 97 177 r2468S2304N128 r2468S2432N128
private theorem r2468S2560N148 : Budget r2468Packed 2468 r2468Den 2560 148 784 := @join r2468Packed 2468 r2468Den 2560 128 20 781 3 r2468S2560N128 r2468S2688N20
private theorem r2468S2304N404 : Budget r2468Packed 2468 r2468Den 2304 404 1058 := @join r2468Packed 2468 r2468Den 2304 256 148 274 784 r2468S2304N256 r2468S2560N148
theorem r2468Part3 : Budget r2468Packed 2468 r2468Den 2304 404 1058 := r2468S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
